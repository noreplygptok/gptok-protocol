// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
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

import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MinerRegistry
 * @notice Registra i miner, assegna le dispute, distribuisce i reward GPTOK.
 *
 * Flusso:
 *   1. Miner si registra (wallet + info GPU)
 *   2. Quando una disputa è aperta, il MinerRegistry assegna 5 miner (round-robin)
 *   3. I miner arbitrano e inviano i verdetti
 *   4. Quando la disputa è risolta, il MinerRegistry riscuote le commissioni
 *   5. Il MinerRegistry distribuisce GPTOK ai miner che hanno arbitrato
 *
 * Reward:
 *   - 100 GPTOK per disputa arbitrata (halving ogni 4 anni)
 *   - Distribuiti equamente ai 5 miner che hanno votato (20% ciascuno)
 *   - Se un miner non invia il verdetto entro il deadline, non riceve nulla
 *   - Bonus pionieri: i primi 30 miner registrati ricevono 3.000 GPTOK ciascuno
 */
contract MinerRegistry is Ownable {

    // --- ABANDON OWNERSHIP (al lancio) ---
    /**
     * @notice Al lancio del protocollo, il deployer chiama questa funzione
     *         per eliminare ogni responsabile: il contratto diventa permanente,
     *         immutabile, senza owner. Da quel momento il codice e la legge.
     */
    event OwnershipAbandoned(address indexed previousOwner);

    function abandonOwnership() external onlyOwner {
        emit OwnershipAbandoned(msg.sender);
        renounceOwnership();
    }
    struct Miner {
        address wallet;
        string gpuInfo;       // es. "NVIDIA RTX 4090, 24GB VRAM"
        uint256 registeredAt;
        uint256 disputesArbitrated;
        uint256 totalReward;
        bool active;
    }

    struct DisputeAssignment {
        uint256 disputeId;
        address[] miners;     // 5 giudici
        uint256 assignedAt;
        bool rewardDistributed;
    }

    // ─── Variabili di stato ─────────────────────────────────────
    address public escrowProtocol;
    address public gptok;

    Miner[] public miners;
    mapping(address => uint256) public minerIndex;  // wallet → index
    mapping(address => bool) public isMiner;

    DisputeAssignment[] public assignments;
    mapping(uint256 => uint256) public disputeAssignmentIndex; // disputeId → index

    uint256 public totalMiners;
    uint256 public totalDisputesAssigned;
    uint256 public roundRobinCounter;

    // Bonus pionieri: i primi 30 miner registrati ricevono 3.000 GPTOK
            
    // Timeout giudice: se non risponde in 3 giorni viene sostituito
    uint256 public constant JUDGE_TIMEOUT = 3 days;
    uint256 public constant MAX_REPLACEMENTS = 3;

    // ─── Eventi ─────────────────────────────────────────────────
    event MinerRegistered(address indexed miner, string gpuInfo);
    event PioneerBonusPaid(address indexed miner, uint256 amount);
    event MinerDeactivated(address indexed miner);
    event DisputeAssigned(uint256 indexed disputeId, address[] miners);
    event RewardDistributed(uint256 indexed disputeId, address indexed miner, uint256 amount);
    event JudgeReplaced(uint256 indexed disputeId, address indexed oldJudge, address indexed newJudge);

    // ─── Modificatori ───────────────────────────────────────────
    modifier onlyEscrow() {
        require(msg.sender == escrowProtocol, "MinerReg: not EscrowProtocol");
        _;
    }

    // ─── Setup ──────────────────────────────────────────────────
    constructor(address _escrowProtocol, address _gptok) Ownable() {
        escrowProtocol = _escrowProtocol;
        gptok = _gptok;
    }

    function setEscrowProtocol(address _protocol) external onlyOwner {
        escrowProtocol = _protocol;
    }

    // ─── 1. REGISTRAZIONE MINER ─────────────────────────────────
    /**
     * @notice Un miner si registra
     * @param gpuInfo Descrizione della GPU (es. "NVIDIA RTX 4090, 24GB VRAM")
     */
    function registerMiner(string calldata gpuInfo) external {
        require(!isMiner[msg.sender], "MinerReg: already registered");

        uint256 idx = miners.length;
        miners.push(Miner({
            wallet: msg.sender,
            gpuInfo: gpuInfo,
            registeredAt: block.timestamp,
            disputesArbitrated: 0,
            totalReward: 0,
            active: true
        }));

        minerIndex[msg.sender] = idx;
        isMiner[msg.sender] = true;
        totalMiners++;

        emit MinerRegistered(msg.sender, gpuInfo);

    }

    /**
     * @notice Un miner si disattiva (smette di minare)
     */
    function deactivateMiner() external {
        require(isMiner[msg.sender], "MinerReg: not a miner");
        uint256 idx = minerIndex[msg.sender];
        miners[idx].active = false;
        emit MinerDeactivated(msg.sender);
    }

    /**
     * @notice Un miner si riattiva
     */
    function activateMiner() external {
        require(isMiner[msg.sender], "MinerReg: not a miner");
        uint256 idx = minerIndex[msg.sender];
        miners[idx].active = true;
    }

    // ─── 2. ASSEGNAZIONE DISPUTE ────────────────────────────────
    /**
     * @notice Assegna 5 giudici a una disputa (round-robin)
     * @dev Chiamato dal MinerRegistry stesso (triggerato da un "dispatcher" o da un miner)
     * @param disputeId ID della disputa
     */
    function assignDispute(uint256 disputeId) external {
        require(disputeAssignmentIndex[disputeId] == 0, "MinerReg: already assigned");

        // Conta i miner attivi
        uint256 activeCount = 0;
        for (uint256 i = 0; i < miners.length; i++) {
            if (miners[i].active) activeCount++;
        }
        require(activeCount >= 5, "MinerReg: need at least 5 active miners");

        // Round-robin: scegli 5 giudici attivi
        address[] memory selected = new address[](5);
        uint256 selectedCount = 0;
        uint256 startIdx = roundRobinCounter % miners.length;

        for (uint256 i = 0; i < miners.length && selectedCount < 5; i++) {
            uint256 idx = (startIdx + i) % miners.length;
            if (miners[idx].active) {
                selected[selectedCount++] = miners[idx].wallet;
            }
        }

        require(selectedCount == 5, "MinerReg: could not select 5 miners");

        roundRobinCounter += 5;

        // Salva l'assegnazione
        uint256 assignIdx = assignments.length;
        assignments.push(DisputeAssignment({
            disputeId: disputeId,
            miners: selected,
            assignedAt: block.timestamp,
            rewardDistributed: false
        }));
        disputeAssignmentIndex[disputeId] = assignIdx + 1; // +1 per distinguere da 0 (non assegnata)
        totalDisputesAssigned++;

        // Chiama l'EscrowProtocol per registrare i miner
        IEscrowProtocol(escrowProtocol).assignMiners(disputeId, selected);

        emit DisputeAssigned(disputeId, selected);
    }

    // ─── 3. DISTRIBUZIONE REWARD ────────────────────────────────
    /**
     * @notice Distribuisce i reward GPTOK ai miner che hanno arbitrato
     * @dev Chiamato dopo la risoluzione della disputa
     * @param disputeId ID della disputa
     */
    function distributeReward(uint256 disputeId) external {
        uint256 assignIdx = disputeAssignmentIndex[disputeId];
        require(assignIdx > 0, "MinerReg: not assigned");
        assignIdx -= 1;

        DisputeAssignment storage assignment = assignments[assignIdx];
        require(!assignment.rewardDistributed, "MinerReg: already distributed");

        // Riscuoti le commissioni in USDC dall'EscrowProtocol
        // (le commissioni sono già nel contratto Escrow)
        // Per il MVP: distribuiamo solo GPTOK, le USDC restano nel protocollo

        // Paga SOLO i miner che hanno inviato il verdetto
        bool[] memory submitted = IEscrowProtocol(escrowProtocol).getSubmittedVerdicts(disputeId);
        uint256 votersCount = 0;
        for (uint256 i = 0; i < submitted.length; i++) {
            if (submitted[i]) votersCount++;
        }
        require(votersCount > 0, "MinerReg: no verdicts submitted");

        // Distribuisce GPTOK solo ai miner che hanno votato
        for (uint256 i = 0; i < assignment.miners.length; i++) {
            if (submitted[i]) {
                IGPTOK(gptok).distributeReward(assignment.miners[i], address(this));
                uint256 mIdx = minerIndex[assignment.miners[i]];
                miners[mIdx].disputesArbitrated++;
                emit RewardDistributed(disputeId, assignment.miners[i], 0);
            }
        }

        assignment.rewardDistributed = true;
    }


    // ─── SOSTITUZIONE GIUDICE (timeout 3 giorni) ─────────────────────
    /**
     * @notice Sostituisce un giudice che non ha risposto in 3 giorni.
     *         Chiama la funzione un miner onesto (o chi gestisce il miner).
     * @param disputeId La disputa in causa
     * @param oldJudge Il giudice inerte da sostituire
     */
    function replaceJudge(uint256 disputeId, address oldJudge) external {
        DisputeAssignment storage a = assignments[disputeAssignmentIndex[disputeId]];
        require(a.disputeId == disputeId, "MinerReg: no assignment");
        require(!a.rewardDistributed, "MinerReg: already resolved");
        require(block.timestamp > a.assignedAt + JUDGE_TIMEOUT, "MinerReg: timeout not reached");

        // Trova il vecchio giudice nell'assignment
        uint256 slot;
        bool found;
        for (uint256 i = 0; i < a.miners.length; i++) {
            if (a.miners[i] == oldJudge) { slot = i; found = true; break; }
        }
        require(found, "MinerReg: judge not in assignment");

        // Il nuovo giudice: primo miner attivo non ancora nell'assignment
        address newJudge;
        bool picked;
        for (uint256 i = 0; i < miners.length; i++) {
            if (!miners[i].active) continue;
            bool already;
            for (uint256 j = 0; j < a.miners.length; j++) {
                if (a.miners[j] == miners[i].wallet) { already = true; break; }
            }
            if (!already) { newJudge = miners[i].wallet; picked = true; break; }
        }
        require(picked, "MinerReg: no replacement available");

        a.miners[slot] = newJudge;
        emit JudgeReplaced(disputeId, oldJudge, newJudge);
    }
    // ─── 4. VIEW FUNCTIONS ──────────────────────────────────────
    function getMiner(address wallet) external view returns (Miner memory) {
        require(isMiner[wallet], "MinerReg: not found");
        return miners[minerIndex[wallet]];
    }

    function getMinerCount() external view returns (uint256) {
        return totalMiners;
    }

    function getActiveMinerCount() external view returns (uint256) {
        uint256 count = 0;
        for (uint256 i = 0; i < miners.length; i++) {
            if (miners[i].active) count++;
        }
        return count;
    }

    function getAssignment(uint256 disputeId) external view returns (DisputeAssignment memory) {
        uint256 idx = disputeAssignmentIndex[disputeId];
        require(idx > 0, "MinerReg: not found");
        return assignments[idx - 1];
    }

    function isMinerActive(address wallet) external view returns (bool) {
        if (!isMiner[wallet]) return false;
        return miners[minerIndex[wallet]].active;
    }

    // ─── Interfacce ─────────────────────────────────────────────
}

interface IEscrowProtocol {
    function assignMiners(uint256 disputeId, address[] calldata miners) external;
    function getSubmittedVerdicts(uint256 disputeId) external view returns (bool[] memory);
}

interface IGPTOK {
    function distributeReward(address miner, address caller) external;
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
}
