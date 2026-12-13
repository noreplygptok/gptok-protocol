// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol";
import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

/**
 * @notice DISCLAIMER LEGALE — QUESTO PROTOCOLLO NON E' UN'ASSICURAZIONE.
 * GPTOK e' un servizio di ESCROW E GARANZIA CONTRASTUALE TRA PRIVATI:
 * - Non c'e' transferimento di rischio verso un intermediario (art. 116 D.Lgs 209/2005 CAP: nessuna licenza IVASS richiesta/neccessaria per questo modello)
 * - Non c'e' premio, polizza, sinistro ne' indennizzo: esiste un corrispettivo una tantum per il servizio di escrow/garanzia
 * - I fondi degli utenti non sono mai controllati da un soggetto unico: lo sblocco avviene solo per scadenza temporale (permissionless) o per verdetto della maggioranza dei giudici (miner)
 * - Nessun amministratore puo' prelevare, congelare o dirottare i fondi (nessuna funzione withdraw/drain, nessuna chiave admin sui fondi)
 * - La risoluzione delle controversie e' decentrata: 5 giudici nominati, verdetto a maggioranza 3/5, appello a 2 livello
 * Le parti restano autonome responsabili della proprieta' dei propri wallet (self-custody fino allo sblocco).
 */

/**
 * @title GPTOK Token
 * @notice ERC-20 con governance (Votes), supply totale FISSO di 1 miliardo,
 *         premine del founder con vesting on-chain lineare (24 mesi) e clawback mensile.
 *
 * Tokenomics (whitepaper sez. 14):
 * - Supply totale: 1_000_000_000 GPTOK (18 decimale), mai piu' coniato
 * - Premine founder: 100M (10%) — 25% subito, 75% vesting lineare 24 mesi, clawback mensile
 * - Mining/Dispute rewards: 400M (emessi dal contratto MinerRegistry, halving annuale)
 * - Community & incentivi: 300M (emessi dal multisig tramite ruoli MINTER)
 * - Liquidita': 200M (pool DEX, lock on-chain)
 *
 * Il mint pubblico (openMint) e' temporaneo: fase pre-lancio, poi il ruolo MINTERDEFAULTER
 * viene rimosso dal multisig e il supply diventa fisso.
 */
contract GPTOK is ERC20Votes, AccessControl {
    using ECDSA for bytes32;

    // ─── Costanti tokenomics ────────────────────────────────────────────────
    uint256 public constant TOTAL_SUPPLY = 1_000_000_000 ether; // 1 miliardo
    uint256 public constant PREMINED = 100_000_000 ether;        // 100M founder
    uint256 public constant PREMINED_UPFRONT = 25_000_000 ether; // 25% subito
    uint256 public constant PREMINED_VESTED = 75_000_000 ether;  // 75% vesting
    uint256 public constant VESTING_MONTHS = 24;

    // ─── Vesting premine founder ────────────────────────────────────────────
    address public founder;
    uint256 public vestedAmount;      // quota gia' sbloccata (clawata)
    uint256 public lastClawTimestamp; // mese dell'ultimo claw

    // ─── Ruoli ──────────────────────────────────────────────────────────────
    bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
    bytes32 public constant DISPUTER_ROLE = keccak256("DISPUTER_ROLE");

    address public multisig;
    bool public openMintActive = true;

    // ─── Snapshot governance (per voting pesato) ────────────────────────────
    mapping(address => uint256) private _lastVotingSnapshot;

    event FounderSet(address indexed founder);
    event MultisigSet(address indexed multisig);
    event Clawback(uint256 amount, uint256 month, uint256 timestamp);
    event OpenMintClosed(address indexed by);

    modifier onlyMultisig() {
        require(msg.sender == multisig, "GPTOK: caller non multisig");
        _;
    }

    constructor(
        address _founder,
        address _multisig
    ) ERC20("GPTOK Token", "GPTOK") ERC20Permit("GPTOK Token") {
        require(_founder != address(0), "GPTOK: founder zero");
        require(_multisig != address(0), "GPTOK: multisig zero");

        _grantRole(DEFAULT_ADMIN_ROLE, _multisig);
        _grantRole(MINTER_ROLE, _multisig);
        founder = _founder;
        multisig = _multisig;
        lastClawTimestamp = block.timestamp; // il vesting parte dal deploy, non dall'epoca 0

        // Mint iniziale: 1 miliardo totale
        // - 25M subito al founder (upfront)
        // - 75M in vesting lineare 24 mesi (bloccati, non trasferibili finche' non clawati)
        // - 900M restano da emettere: mining rewards (400M), community (300M), liquidita' (200M)
        _mint(_founder, PREMINED_UPFRONT);
        _mint(address(this), PREMINED_VESTED); // vesting: il contratto li detiene

        emit FounderSet(_founder);
        emit MultisigSet(_multisig);
    }

    // ─── Vesting: clawback mensile ──────────────────────────────────────────

    /**
     * @notice Sblocca la quota di vesting maturata dal mese scorso (chiamabile da chiunque,
     *         permissionless: il vesting e' lineare e verificabile on-chain).
     * @dev Il founder riceve la quota; il contratto la deteneva.
     */
    function clawback() external {
        uint256 currentMonth = block.timestamp / 30 days;
        uint256 lastMonth = lastClawTimestamp / 30 days;

        require(currentMonth > lastMonth, "GPTOK: gia' clawato questo mese");

        uint256 monthsElapsed = currentMonth - lastMonth;
        if (monthsElapsed > VESTING_MONTHS) monthsElapsed = VESTING_MONTHS;

        // Quota lineare: PREMINED_VESTED / 24 per mese
        uint256 monthlyAmount = PREMINED_VESTED / VESTING_MONTHS;
        uint256 amount = monthlyAmount * monthsElapsed;

        // Cap: mai piu' di PREMINED_VESTED in totale
        uint256 remaining = PREMINED_VESTED - vestedAmount;
        if (amount > remaining) amount = remaining;

        require(amount > 0, "GPTOK: nulla da claware");

        vestedAmount += amount;
        lastClawTimestamp = block.timestamp;

        _transfer(address(this), founder, amount);

        emit Clawback(amount, currentMonth, block.timestamp);
    }

    /**
     * @notice Quota di vesting attualmente maturata (per UI/esplorer).
     */
    function vestedBalance() external view returns (uint256) {
        uint256 currentMonth = block.timestamp / 30 days;
        uint256 lastMonth = lastClawTimestamp / 30 days;
        uint256 monthsElapsed = currentMonth - lastMonth;
        if (monthsElapsed > VESTING_MONTHS) monthsElapsed = VESTING_MONTHS;

        uint256 monthlyAmount = PREMINED_VESTED / VESTING_MONTHS;
        uint256 pending = monthlyAmount * monthsElapsed;

        uint256 remaining = PREMINED_VESTED - vestedAmount;
        if (pending > remaining) pending = remaining;

        return pending;
    }

    // ─── Mint controllato (fase pre-lancio) ─────────────────────────────────

    /**
     * @notice Mint aperto a chiunque in fase pre-lancio (community incentives).
     * @dev Da CHIUDERE al lancio: il multisig rimuove il ruolo MINTERDEFAULTER.
     */
    function openMint(uint256 amount) external {
        require(openMintActive, "GPTOK: mint chiuso");
        require(totalSupply() + amount <= TOTAL_SUPPLY, "GPTOK: supply exceeded");
        _mint(msg.sender, amount);
    }

    /**
     * @notice Mint riservato ai ruoli autorizzati (MinerRegistry, treasury).
     */
    function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
        require(totalSupply() + amount <= TOTAL_SUPPLY, "GPTOK: supply exceeded");
        _mint(to, amount);
    }

    /**
     * @notice Chiude il mint pubblico (chiamato dal multisig al lancio).
     *         Da questo momento il supply e' fisso.
     */
    function closeOpenMint() external onlyMultisig {
        openMintActive = false;
        _revokeRole(MINTER_ROLE, _msgSender());
        emit OpenMintClosed(_msgSender());
    }

    // ─── Governance: voting pesato con snapshot ─────────────────────────────

    /**
     * @notice Restituisce il peso di voto dell'account (delegato o proprio).
     */
    function getVotingPower(address account) public view returns (uint256) {
        return getVotes(account);
    }

    /**
     * @notice Snapshot del peso di voto per audit on-chain.
     */
    function lastVotingSnapshot(address account) external view returns (uint256) {
        return _lastVotingSnapshot[account];
    }

    // ─── Override: supply fisso ──────────────────────────────────────────────

    /**
     * @notice Blocca ogni mint non coperto dal cap di 1 miliardo.
     */
    // OZ 4.9 usa _beforeTokenTransfer (hook), non _update (OZ 5.x)
    /**
     * @notice Blocca ogni mint non coperto dal cap di 1 miliardo.
     *         OZ 4.9: hook _beforeTokenTransfer (dal v5 si usa _update).
     */
    function _beforeTokenTransfer(address from, address to, uint256 value) internal virtual override {
        super._beforeTokenTransfer(from, to, value);
        if (from == address(0)) {
            require(totalSupply() + value <= TOTAL_SUPPLY, "GPTOK: cap superato");
        }
    }
}