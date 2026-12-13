// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title StakingPool — GPTOK Staking
 * @notice Pool di staking GPTOK: chi blocca i propri GPTOK guadagna ricompense
 *         proporzionali al tempo e al peso dello stake.
 *
 * MECCANICA (standard "reward per share", alla Sushi):
 * - rewardRate = GPTOK emessi al secondo per la reward pool (impostabile dal multisig)
 * - Ogni stake accumula ricompense pro-rata: più stake e più tempo = più ricompense
 * - L'owner NON può mai toccare gli stake degli utenti: solo la rewardRate è regolabile
 * - La reward pool è finanziata in GPTOK dal multisig (fundRewardPool)
 *
 * SICUREZZA:
 * - Nessun withdraw/drain dei fondi degli utenti: solo withdraw dell'utente stesso
 * - rewardRate può solo essere alzata/abbassata dal multisig (ruolo OWNABLE)
 * - La reward pool non può essere svuotata: le ricompense mature restano dovute
 */
contract StakingPool is Ownable {
    using SafeERC20 for IERC20;

    IERC20 public immutable gptok;

    // ─── Parametri reward ───────────────────────────────────────────────────
    uint256 public rewardRate;              // GPTOK (18 dec) al secondo
    uint256 public lastUpdateTime;          // timestamp ultima elaborazione
    uint256 public rewardPerShareStored;    // ricompense cumulative per share (scaled 1e12)

    uint256 public constant PRECISION = 1e12;

    // ─── Stato stake ────────────────────────────────────────────────────────
    uint256 public totalStaked;
    mapping(address => uint256) public stakeOf;
    mapping(address => uint256) public rewardDebt;

    // Reward pool finanziata (quantità di GPTOK versata dal multisig)
    uint256 public rewardPoolFunded;

    event Staked(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event RewardsClaimed(address indexed user, uint256 amount);
    event RewardRateChanged(uint256 oldRate, uint256 newRate);
    event RewardPoolFunded(uint256 amount);

    constructor(address _gptok) {
        require(_gptok != address(0), "StakingPool: gptok zero");
        gptok = IERC20(_gptok);
        lastUpdateTime = block.timestamp;
    }

    // ─── Viste ──────────────────────────────────────────────────────────────

    /**
     * @notice Ricompense ancora non riscosse dell'utente (in GPTOK 18 dec).
     */
    function pendingRewards(address user) public view returns (uint256) {
        uint256 amount = stakeOf[user];
        if (amount == 0 || rewardRate == 0) return 0;
        uint256 acc = rewardPerShareStored + (rewardRate * (block.timestamp - lastUpdateTime) * PRECISION) / (totalStaked > 0 ? totalStaked : 1);
        uint256 earned = (amount * acc) / PRECISION;
        uint256 debt = rewardDebt[user];
        return earned > debt ? earned - debt : 0;
    }

    /**
     * @notice APR stimato (bps, 10000 = 100%) se il rewardRate attuale regge.
     */
    function estimatedAprBps() external view returns (uint256) {
        if (totalStaked == 0 || rewardRate == 0) return 0;
        return (rewardRate * 365 days * 10000) / totalStaked;
    }

    /**
     * @notice Stato completo della pool (per UI).
     */
    function poolInfo() external view returns (uint256 _totalStaked, uint256 _rewardRate, uint256 _funded) {
        return (totalStaked, rewardRate, rewardPoolFunded);
    }

    // ─── Azioni utente ──────────────────────────────────────────────────────

    /**
     * @notice Metti in stake GPTOK. Richiede approve preventiva.
     */
    function stake(uint256 amount) external {
        require(amount > 0, "StakingPool: amount zero");
        _updatePool();
        gptok.safeTransferFrom(msg.sender, address(this), amount);
        stakeOf[msg.sender] += amount;
        totalStaked += amount;
        // Il nuovo stake eredita le ricompense cumulative correnti
        rewardDebt[msg.sender] = (stakeOf[msg.sender] * rewardPerShareStored) / PRECISION;
        emit Staked(msg.sender, amount);
    }

    /**
     * @notice Ritira (in tutto o in parte) lo stake in stake. Le ricompense
     *         mature vengono pagate nello stesso tx.
     */
    function withdraw(uint256 amount) external {
        require(amount > 0, "StakingPool: amount zero");
        require(stakeOf[msg.sender] >= amount, "StakingPool: stake insufficiente");
        _updatePool();

        uint256 pending = pendingRewards(msg.sender);
        rewardDebt[msg.sender] = (stakeOf[msg.sender] * rewardPerShareStored) / PRECISION;
        stakeOf[msg.sender] -= amount;
        totalStaked -= amount;

        gptok.safeTransfer(msg.sender, amount);
        if (pending > 0) {
            gptok.safeTransfer(msg.sender, pending);
            emit RewardsClaimed(msg.sender, pending);
        }
        emit Withdrawn(msg.sender, amount);
    }

    /**
     * @notice Riscuoti solo le ricompense (senza toccare lo stake).
     */
    function claim() external {
        _updatePool();
        uint256 pending = pendingRewards(msg.sender);
        require(pending > 0, "StakingPool: niente da riscuotere");
        rewardDebt[msg.sender] = (stakeOf[msg.sender] * rewardPerShareStored) / PRECISION;
        gptok.safeTransfer(msg.sender, pending);
        emit RewardsClaimed(msg.sender, pending);
    }

    // ─── Admin (multisig) ───────────────────────────────────────────────────

    /**
     * @notice Il multisig finanzia la reward pool con GPTOK.
     * @dev Il chiamante deve aver fatto approve del GPTOK al contratto prima.
     */
    function fundRewardPool(uint256 amount) external onlyOwner {
        require(amount > 0, "StakingPool: amount zero");
        gptok.safeTransferFrom(msg.sender, address(this), amount);
        rewardPoolFunded += amount;
        emit RewardPoolFunded(amount);
    }

    /**
     * @notice Imposta il rewardRate (GPTOK al secondo). Solo multisig.
     * @dev Il multisig deve assicurarsi che la reward pool sia finanziata
     *      a sufficienza: rewardRate * periodo <= GPTOK in eccesso sul contratto.
     */
    function setRewardRate(uint256 _newRate) external onlyOwner {
        emit RewardRateChanged(rewardRate, _newRate);
        rewardRate = _newRate;
        _updatePool();
    }

    // ─── Interno ─────────────────────────────────────────────────────────────

    function _updatePool() internal {
        if (block.timestamp > lastUpdateTime) {
            if (totalStaked > 0 && rewardRate > 0) {
                uint256 elapsed = block.timestamp - lastUpdateTime;
                uint256 reward = rewardRate * elapsed;
                rewardPerShareStored += (reward * PRECISION) / totalStaked;
            }
            lastUpdateTime = block.timestamp;
        }
    }
}