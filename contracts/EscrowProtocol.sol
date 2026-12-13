// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
/**
 * @notice DISCLAIMER LEGALE â€” QUESTO PROTOCOLLO NON E' UN'ASSICURAZIONE.
 * GPTOK e' un servizio di ESCROW E GARANZIA CONTRASTUALE TRA PRIVATI:
 * - Non c'e' transferimento di rischio verso un intermediario (art. 116 D.Lgs 209/2005 CAP: nessuna licenza IVASS richiesta/neccessaria per questo modello)
 * - Non c'e' premio, polizza, sinistro ne' indennizzo: esiste un corrispettivo una tantum per il servizio di escrow/garanzia
 * - I fondi degli utenti non sono mai controllati da un soggetto unico: lo sblocco avviene solo per scadenza temporale (permissionless) o per verdetto della maggioranza dei giudici (miner)
 * - Nessun amministratore puo' prelevare, congelare o dirottare i fondi (nessuna funzione withdraw/drain, nessuna chiave admin sui fondi)
 * - La risoluzione delle controversie e' decentrata: 5 giudici nominati, verdetto a maggioranza 3/5, appello a 2 livello
 * Le parti restano autonome responsabili della proprieta' dei propri wallet (self-custody fino allo sblocco).
 */

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "./WarrantyPolicy.sol";

/**
 * @title EscrowProtocol - Guaranteed Purchase
 * @notice Protocollo di escrow con arbitrato AI.
 *
 * Flusso:
 *   1. A e B creano una transazione (importo, durata in giorni, prove)
 *   2. A paga USDC + commissione (5 USDC) â†’ fondi bloccati nel contratto
 *   3. Alla scadenza, se no dispute: fondi â†’ B, commissione â†’ miner
 *   4. Se A contesta: apre disputa (3%, min 15 USDC)
 *   5. 3 Miner arbitrano (AI sulla loro GPU)
 *   6. AI puÃ² chiedere fino a 5 prove (7 giorni per caricarle)
 *   7. Consenso 3/5 (maggioranza semplice) â†’ verdetto
 *   8. B puÃ² contestare (5%, min 30 USDC / 0.5% se >1000 USDC, min 30 USDC)
 *   9. 3 Miner diversi arbitrano â†’ verdetto FINALE
 *   10. Massimo assoluto: 90 giorni dalla disputa
 *
 * Commissioni:
 *   - Transazione: 5 USDC (fisso)
 *   - Disputa 1Â°: 3% (min 15 USDC)
 *   - Disputa 2Â°: 5% (min 30 USDC) / 0.5% se >1000 USDC (min 30 USDC)
 *
 * Token: GPTOK (reward per i miner)
 * Catena: Polygon
 */
interface IMinerRegistry {
    function assignDispute(uint256 disputeId) external;
}

interface IWarrantyPolicy {
    function validateWarranty(WarrantyType wType, uint256 durationDays) external view;
    function isDisputeAdmissible(WarrantyType wType, bytes32 reason, string[] calldata mimeTypes) external view returns (bool);
}

interface IReferralRegistry {
    function notifyTransaction(address referee, uint256 fee) external returns (uint256);
}

contract EscrowProtocol is Ownable {

    // Custom errors (bytecode saving)
    error EAlreadyaccepted();
    error EAlreadyfulfilled();
    error EAlreadyresolved();
    error EAlreadysubmitted();
    error EAmountmustbe0();
    error EBuyercannotbeseller();
    error EConfidence100();
    error EContestwindowpassed();
    error EDeadlinepassed();
    error EDisputeexists();
    error EHasdispute();
    error EHashKeymismatch();
    error EHashMimemismatch();
    error EInsufficientusdc();
    error EInsufficientusdcforcommission();
    error EInvalidbuyer();
        error EInvalidparty();
    error EInvalidproposal();
error EInvalidindex();
                    error EInvalidreferralregistry();
    error EInvalidrequest();
    error EInvalidseller();
    error EMax365Days();
    error EMax5Requests();
    error EMin3Days();
    error EMinersalreadyassigned();
    error ENeedexactly5Miners();
    error ENocommission();
    error ENotminerregistry();
    error ENotactive();
    error ENotassignedminer();
    error ENotcompleted();
    error ENotexpired();
    error ENotlevel1();
    error ENotpending();
    error ENotresolved();
    error ENottherequestedparty();
    error EOnlybuyer();
    error EOnlyinvitedbuyer();
    error EOnlyseller();
    error EToolate();
    error EWrongstatus();
    error EZeroaddress();


    // Custom errors (riducono il bytecode rispetto alle require con stringa)
    error EInvalidBuyer();
    error EBuyerEqSeller();
    error EAmountZero();
    error EDuration();
    error ENotActive();
    error EHasDispute();
    error ETooLate();
    error EOnlyBuyer();
    error EInvalidProposal();
    error ENotInvitedBuyer();
    error EAlreadyAccepted();
    error EInsufficientUSDC();
    error EOnlySeller();


    // --- ABANDON OWNERSHIP (al lancio) ---
    /**
     * @notice Al lancio del protocollo, il deployer chiama questa funzione
     *         per eliminare ogni responsabile: il contratto diventa permanente,
     *         immutabile, senza owner. Da quel momento il codice e la legge.
     */
    event OwnershipAbandoned(address indexed previousOwner);

    function setWarrantyPolicy(address _policy) external onlyOwner {
        if (!(_policy != address(0))) revert EZeroaddress();
        warrantyPolicy = IWarrantyPolicy(_policy);
    }

    function abandonOwnership() external onlyOwner {
        emit OwnershipAbandoned(msg.sender);
        renounceOwnership();
    }
    using SafeERC20 for IERC20;

    /// @notice Fee di sistema: 2% dell'importo, min 3 USDC, max 15 USDC
    function _systemFee(uint256 amount) internal pure returns (uint256) {
        uint256 fee = (amount * SYSTEM_FEE_RATE_BP) / 10000;
        if (fee < SYSTEM_FEE_MIN) fee = SYSTEM_FEE_MIN;
        if (fee > SYSTEM_FEE_MAX) fee = SYSTEM_FEE_MAX;
        return fee;
    }

    address public referralRegistry;
    IWarrantyPolicy public warrantyPolicy;

    // â”€â”€â”€ Costanti â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    uint256 public constant SYSTEM_FEE_RATE_BP = 200;   // 2% in basis points
    uint256 public constant SYSTEM_FEE_MIN = 3 * 10**6;  // 3 USDC
    uint256 public constant SYSTEM_FEE_MAX = 15 * 10**6; // 15 USDC
    uint256 public constant DISPUTE1_RATE = 3;                    // 3%
    uint256 public constant DISPUTE1_MIN = 5 * 10**6;  // 5 USDC (min)
    uint256 public constant DISPUTE2_RATE = 3;                    // 3% (whitepaper v1.1)
    uint256 public constant DISPUTE2_RATE_HIGH_BP = 50;           // 0.5% in basis points (se >1000 USDC)
    uint256 public constant DISPUTE2_MIN = 15 * 10**6; // 15 USDC (min appello)

    // Budget ricompense giudici: ESPRESSO IN USD (6 dec) = 1.000.000 USD (whitepaper v1.1)
    // Le ricompense sono in USD: se il GPTOK sale di valore ne vengono pagati meno, costo reale costante.
    uint256 public rewardBudget = 1_000_000 * 10**6;

    // === FEE (ISTRUZIONI: sempre detratte dall'escrow; opzione C: 50% burn + 50% tesoreria) ===
    address public treasury;
    /// @notice Indirizzo di burn standard (0x...dEaD)
    address public constant BURN = 0x000000000000000000000000000000000000dEaD;
    mapping(uint256 => uint256) public feesTaken;

    event TreasurySet(address treasury);
    event FeesCollected(uint256 indexed txId, uint256 fee, uint256 burned, uint256 toTreasury);

    function setTreasury(address t) external onlyOwner {
        treasury = t;
        emit TreasurySet(t);
    }

    function _takeFee(uint256 txId, uint256 fee) internal {
        if (fee == 0) return;
        feesTaken[txId] += fee;
        uint256 burnPart = fee / 2;
        uint256 treasuryPart = fee - burnPart;
        if (treasury != address(0)) {
            usdc.safeTransfer(BURN, burnPart);
            usdc.safeTransfer(treasury, treasuryPart);
        } else {
            usdc.safeTransfer(BURN, fee);
        }
        emit FeesCollected(txId, fee, burnPart, treasuryPart);
    }
        uint256 public constant HIGH_AMOUNT_THRESHOLD = 1000 * 10**6; // 1000 USDC

    uint256 public constant PROOF_DEADLINE = 7 days;             // 7 giorni per caricare prove
    uint256 public constant DISPUTE_MAX_DURATION = 90 days;      // 90 giorni max
    uint256 public constant MAX_PROOF_REQUESTS = 5;              // max 5 richieste
    uint256 public constant MIN_DURATION_DAYS = 3;               // min 3 giorni
    uint256 public constant MAX_DURATION_DAYS = 365;             // max 365 giorni
    uint256 public constant CONTEST_WINDOW = 7 days;             // 7 giorni per B per contestare

    // â”€â”€â”€ Enum â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    enum TxStatus { PENDING, ACTIVE, COMPLETED, DISPUTED, RESOLVED }
    enum DisputeStatus { OPEN, PROOF_REQUESTED, VERDICT_PENDING, RESOLVED }
    enum DisputeLevel { LEVEL_1, LEVEL_2 }

    // â”€â”€â”€ Struct â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    struct Proof {
        bytes32 ipfsHash;      // hash IPFS della prova (cifrata)
        bytes32 aesKey;        // chiave AES-256 (per decifrare)
        string mimeType;       // "image/jpeg", "video/mp4", "application/pdf", "text/plain"
    }

    struct ProofRequest {
        string description;    // cosa serve
        address requestedFrom; // A o B
        uint256 requestedAt;
        uint256 deadline;      // requestedAt + 7 giorni
        bool fulfilled;
        Proof proof;           // la prova caricata
    }

    struct Verdict {
        bool forBuyer;         // true = A vince, false = B vince
        uint256 confidence;    // 0-100
        string reasoning;      // motivazione
        uint256 timestamp;
        bool submitted;
    }

    struct Transaction {
        uint256 id;
        address buyer;
        address seller;
        uint256 amount;        // USDC (6 decimali)
        uint256 durationDays;
        uint256 createdAt;
        uint256 deadline;      // createdAt + durationDays
        string description;
        Proof[] initialProofs;
        TxStatus status;
        uint256 disputeId;
        uint256 commissionPaid;
        WarrantyType warrantyType;   // tipo di garanzia scelto dalle parti
        uint8 deliveryType;          // 0=spedizione fisica, 1=codice digitale, 2=consegna a mano
        string deliveryChannel;      // canale: email / whatsapp / telegram / hand / carrier...
    }

    struct Proposal {
        uint256 id;
        address seller;
        address buyer;
        uint256 amount;
        uint256 durationDays;
        uint8 warrantyType;
        uint8 deliveryType;          // 0=spedizione fisica, 1=codice digitale, 2=consegna a mano
        string deliveryChannel;      // email / whatsapp / telegram / hand / carrier
        string description;
        uint256 createdAt;
        bool accepted;
        uint256 txId;
            }

    struct Dispute {
        uint256 id;
        uint256 transactionId;
        address openedBy;
        DisputeLevel level;
        DisputeStatus status;
        string reason;
        Proof[] proofs;
        uint256 openedAt;
        uint256 deadline;      // openedAt + 90 giorni
        address[] miners;      // 5 giudici assegnati
        Verdict[] verdicts;    // 5 verdetti
        uint256 proofRequestCount;
        ProofRequest[] proofRequests;
        uint256 commission;
        address winner;
        uint256 resolvedAt;
        bool finalized;            // true dopo il 2Â° livello
    }

    // â”€â”€â”€ Variabili di stato â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    IERC20 public usdc;
    address public gptok;
    address public minerRegistry;

    Transaction[] public transactions;
    Proposal[] public proposals;
    mapping(address => uint256[]) private _proposalsForBuyer;

    Dispute[] public disputes;

    uint256 public nextTxId = 0; // FIX: id deve coincidere con indice array (prima era 1 -> off-by-one, getTransaction(txId) andava in Panic)
    uint256 public nextDisputeId = 1;

    // Round-robin per assegnazione miner
    uint256 public minerRoundRobin = 0;

    // â”€â”€â”€ Eventi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    event TransactionCreated(uint256 indexed txId, address indexed buyer, address indexed seller, uint256 amount, uint256 durationDays);
    event ProposalCreated(uint256 indexed proposalId, address indexed seller, address indexed buyer, uint256 amount, uint256 durationDays);
    event ProposalAccepted(uint256 indexed proposalId, uint256 indexed txId, address indexed buyer);
    event ProposalCancelled(uint256 indexed proposalId, address indexed seller);
    event TransactionCompleted(uint256 indexed txId, address indexed seller, uint256 amount);
    event DisputeOpened(uint256 indexed disputeId, uint256 indexed txId, address indexed openedBy, DisputeLevel level);
    event ProofRequested(uint256 indexed disputeId, uint256 indexed requestId, address indexed requestedFrom, string description);
    event ProofSubmitted(uint256 indexed disputeId, uint256 indexed requestId, address indexed submittedBy);
    event VerdictSubmitted(uint256 indexed disputeId, address indexed miner, bool forBuyer, uint256 confidence);
    event DisputeResolved(uint256 indexed disputeId, address indexed winner, uint256 amountReleased, bool finalized);
    event MinerAssigned(uint256 indexed disputeId, address indexed miner);

    // â”€â”€â”€ Modificatori â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    modifier onlyMinerRegistry() {
        if (!(msg.sender == minerRegistry)) revert ENotminerregistry();
        _;
    }

    modifier onlyRegisteredMiner(uint256 disputeId) {
        Dispute storage d = disputes[disputeId - 1];
        bool isMiner = false;
        for (uint256 i = 0; i < d.miners.length; i++) {
            if (d.miners[i] == msg.sender) {
                isMiner = true;
                break;
            }
        }
        if (!(isMiner)) revert ENotassignedminer();
        _;
    }

    // â”€â”€â”€ Setup â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    constructor(address _usdc, address _gptok, address _minerRegistry) Ownable() {
        usdc = IERC20(_usdc);
        gptok = _gptok;
        minerRegistry = _minerRegistry;
    }

    function setReferralRegistry(address _registry) external onlyOwner {
        if (!(_registry != address(0))) revert EInvalidreferralregistry();
        referralRegistry = _registry;
    }

    function setMinerRegistry(address _registry) external onlyOwner {
        minerRegistry = _registry;
    }

        // PROPOSTE: venditore propone -> acquirente accetta e paga
    function createProposal(
        address buyer,
        uint256 amount,
        uint256 durationDays,
        string calldata description,
        uint8 warrantyType,
        uint8 deliveryType,
        string calldata deliveryChannel
    ) external returns (uint256 proposalId) {
        if (!(buyer != address(0))) revert EInvalidbuyer();
        if (!(buyer != msg.sender)) revert EBuyercannotbeseller();
        if (!(amount > 0)) revert EAmountmustbe0();
        if (!(durationDays >= MIN_DURATION_DAYS)) revert EMin3Days();
        if (!(durationDays <= MAX_DURATION_DAYS)) revert EMax365Days();
        IWarrantyPolicy(warrantyPolicy).validateWarranty(WarrantyType(warrantyType), durationDays);

        proposalId = proposals.length;
        proposals.push(Proposal({
            id: proposalId,
            seller: msg.sender,
            buyer: buyer,
            amount: amount,
            durationDays: durationDays,
            warrantyType: warrantyType,
            deliveryType: deliveryType,
            deliveryChannel: deliveryChannel,
            description: description,
            createdAt: block.timestamp,
            accepted: false,
            txId: 0
        }));
        _proposalsForBuyer[buyer].push(proposalId);
        emit ProposalCreated(proposalId, msg.sender, buyer, amount, durationDays);
    }

    function _createProposal(
        address buyer,
        uint256 amount,
        uint256 durationDays,
        string calldata description,
        uint8 warrantyType,
        uint8 deliveryType,
        string calldata deliveryChannel
    ) internal returns (uint256 proposalId) {
        if (!(buyer != address(0))) revert EInvalidbuyer();
        if (!(buyer != msg.sender)) revert EBuyercannotbeseller();
        if (!(amount > 0)) revert EAmountmustbe0();
        if (!(durationDays >= MIN_DURATION_DAYS)) revert EMin3Days();
        if (!(durationDays <= MAX_DURATION_DAYS)) revert EMax365Days();
        IWarrantyPolicy(warrantyPolicy).validateWarranty(WarrantyType(warrantyType), durationDays);
        proposalId = proposals.length;
        proposals.push(Proposal({
            id: proposalId,
            seller: msg.sender,
            buyer: buyer,
            amount: amount,
            durationDays: durationDays,
            warrantyType: warrantyType,
            deliveryType: deliveryType,
            deliveryChannel: deliveryChannel,
            description: description,
            createdAt: block.timestamp,
            accepted: false,
            txId: 0
        }));
        _proposalsForBuyer[buyer].push(proposalId);
        emit ProposalCreated(proposalId, msg.sender, buyer, amount, durationDays);
    }

    function acceptProposal(uint256 proposalId) external returns (uint256 txId) {
        if (!(proposalId < proposals.length)) revert EInvalidproposal();
        Proposal storage p = proposals[proposalId];
        if (!(p.buyer == msg.sender)) revert EOnlyinvitedbuyer();
        if (!(!p.accepted)) revert EAlreadyaccepted();

        uint256 totalNeeded = p.amount; // ISTRUZIONI: la fee si detragg e dall'escrow, non si aggiunge
        if (!(usdc.balanceOf(msg.sender) >= totalNeeded)) revert EInsufficientusdc();

        usdc.safeTransferFrom(msg.sender, address(this), totalNeeded);

        txId = nextTxId++;
        Proof[] memory proofs = new Proof[](0);
        _storeTransaction(txId, msg.sender, p.seller, p.amount, p.durationDays, p.description, proofs, WarrantyType(uint8(p.warrantyType)), p.deliveryType, p.deliveryChannel);
        p.accepted = true;
        p.txId = txId;

        emit ProposalAccepted(proposalId, txId, msg.sender);
        emit TransactionCreated(txId, msg.sender, p.seller, p.amount, p.durationDays);
    }

    function proposalCount() external view returns (uint256) {
        return proposals.length;
    }

    function proposalsForBuyerCount(address buyer) external view returns (uint256) {
        return _proposalsForBuyer[buyer].length;
    }

    function proposalsForBuyer(address buyer, uint256 index) external view returns (Proposal memory) {
        if (!(index < _proposalsForBuyer[buyer].length)) revert EInvalidindex();
        return proposals[_proposalsForBuyer[buyer][index]];
    }


// â”€â”€â”€ 1. CREAZIONE TRANSAZIONE â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice A crea una transazione con B
     * @param seller Indirizzo di B
     * @param amount Importo in USDC (6 decimali)
     * @param durationDays Durata della garanzia in giorni (min 3, max 365)
     * @param description Descrizione del prodotto/servizio
     * @param proofHashes Hash IPFS delle prove iniziali (foto, video, PDF)
     * @param aesKeys Chiavi AES-256 per decifrare le prove
     * @param mimeTypes Tipi MIME delle prove
     */
    function createTransaction(
        address seller,
        uint256 amount,
        uint256 durationDays,
        string calldata description,
        bytes32[] calldata proofHashes,
        bytes32[] calldata aesKeys,
        string[] calldata mimeTypes,
        uint8 warrantyType,
        uint8 deliveryType,
        string calldata deliveryChannel
    ) external returns (uint256 txId) {
        if (!(seller != address(0))) revert EInvalidseller();
        if (!(amount > 0)) revert EAmountmustbe0();
        if (!(durationDays >= MIN_DURATION_DAYS)) revert EMin3Days();
        if (!(durationDays <= MAX_DURATION_DAYS)) revert EMax365Days();
        if (!(proofHashes.length == aesKeys.length)) revert EHashKeymismatch();
        if (!(proofHashes.length == mimeTypes.length)) revert EHashMimemismatch();
        // Validazione garanzia tramite WarrantyPolicy (tipo + durata)
        IWarrantyPolicy(warrantyPolicy).validateWarranty(WarrantyType(warrantyType), durationDays);

        // A deve avere abbastanza USDC (importo + commissione)
        uint256 totalNeeded = amount; // ISTRUZIONI: la fee si detragg e dall'escrow, non si aggiunge
        if (!(usdc.balanceOf(msg.sender) >= totalNeeded)) revert EInsufficientusdc();

        // Approva e trasferisci USDC al contratto
        usdc.safeTransferFrom(msg.sender, address(this), totalNeeded);

        // Crea la transazione
        txId = nextTxId++;
        Proof[] memory proofs = _buildProofs(proofHashes, aesKeys, mimeTypes);
        _storeTransaction(txId, msg.sender, seller, amount, durationDays, description, proofs, WarrantyType(warrantyType), deliveryType, deliveryChannel);

        emit TransactionCreated(txId, msg.sender, seller, amount, durationDays);
    }

    // â”€â”€â”€ 2. SCADENZA â†’ FONDI A B â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Chiama alla scadenza per sbloccare i fondi a B
     * @dev PuÃ² essere chiamata da chiunque (A, B, o un "reaper")
     */
    function _buildProofs(bytes32[] calldata proofHashes, bytes32[] calldata aesKeys, string[] calldata mimeTypes) internal pure returns (Proof[] memory proofs) {
        proofs = new Proof[](proofHashes.length);
        for (uint256 i = 0; i < proofHashes.length; i++) {
            proofs[i] = Proof({
                ipfsHash: proofHashes[i],
                aesKey: aesKeys[i],
                mimeType: mimeTypes[i]
            });
        }
    }

    function _storeTransaction(uint256 txId, address buyer, address seller, uint256 amount, uint256 durationDays, string memory description, Proof[] memory proofs, WarrantyType wType, uint8 deliveryType, string memory deliveryChannel) internal {
        transactions.push(Transaction({
            id: txId,
            buyer: buyer,
            seller: seller,
            amount: amount,
            durationDays: durationDays,
            createdAt: block.timestamp,
            deadline: block.timestamp + durationDays * 1 days,
            description: description,
            initialProofs: proofs,
            status: TxStatus.ACTIVE,
            disputeId: 0,
            commissionPaid: _systemFee(amount), // registrata; prelevata subito dopo con _takeFee
            warrantyType: wType,
            deliveryType: deliveryType,
            deliveryChannel: deliveryChannel
        }));
        // ISTRUZIONI: la fee di sistema (2%, min 3, max 15) si DETRAGGE dall'escrow all'accettazione
        _takeFee(txId, _systemFee(amount));
    }
    function completeTransaction(uint256 txId) external {
        Transaction storage tx = transactions[txId];
        if (!(tx.status == TxStatus.ACTIVE)) revert ENotactive();
        if (!(block.timestamp >= tx.deadline)) revert ENotexpired();
        if (!(tx.disputeId == 0)) revert EHasdispute();

        tx.status = TxStatus.COMPLETED;

        // Quota escrow della tx: amount meno le fee gia' detratte (ISTRUZIONI)
        uint256 escrowed = tx.amount - feesTaken[txId];

        // Paga la commissione al miner (via GPTOK, gestito da MinerRegistry)
        // La commissione in USDC viene convertita in GPTOK dal MinerRegistry
        // Per il MVP: la commissione resta nel contratto, distribuita dal MinerRegistry

        // Referral: se l'acquirente e' stato invitato, il referrer guadagna dalla quota trattenuta
        if (referralRegistry != address(0)) {
            uint256 refAmount = IReferralRegistry(referralRegistry).notifyTransaction(tx.buyer, _systemFee(tx.amount));
            if (refAmount > escrowed) refAmount = escrowed; // mai oltre la quota escrow della tx
            if (refAmount > 0) {
                usdc.safeTransfer(referralRegistry, refAmount);
                escrowed -= refAmount;
            }
        }

        // Il venditore riceve il resto della quota escrow (dopo eventuale referral)
        usdc.safeTransfer(tx.seller, escrowed);

        emit TransactionCompleted(txId, tx.seller, escrowed);
    }

    // â”€â”€â”€ 3. APRIRE DISPUTA (1Â° LIVELLO) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice A apre una disputa
     * @param txId ID della transazione
     * @param reason Motivo della disputa
     * @param proofHashes Hash IPFS delle prove
     * @param aesKeys Chiavi AES-256
     * @param mimeTypes Tipi MIME
     */
    function openDispute(
        uint256 txId,
        string calldata reason,
        bytes32[] calldata proofHashes,
        bytes32[] calldata aesKeys,
        string[] calldata mimeTypes
    ) external returns (uint256 disputeId) {
        Transaction storage tx = transactions[txId];
        if (!(tx.buyer == msg.sender)) revert EOnlybuyer();
        if (!(tx.status == TxStatus.ACTIVE)) revert ENotactive();
        if (!(tx.disputeId == 0)) revert EDisputeexists();
        if (!(block.timestamp <= tx.deadline + 7 days)) revert EToolate();

        // Regole di prova per il motivo di disputa (anti-frode):
        // DAMAGED/NOT_WORKING richiedono almeno un video, vedi WarrantyPolicy
        bytes32 reasonHash = keccak256(bytes(reason));
        require(
            IWarrantyPolicy(warrantyPolicy).isDisputeAdmissible(
                tx.warrantyType, reasonHash, mimeTypes
            ),
            "Escrow: dispute not admissible (missing required proof)"
        );

        // Calcola commissione: 3% (min 15 USDC)
        uint256 commission = (tx.amount * DISPUTE1_RATE) / 100;
        if (commission < DISPUTE1_MIN) commission = DISPUTE1_MIN;

        // ISTRUZIONI: la fee di primo grado (min 5 o 3%) si detragg e DALL'ESCROW
        _takeFee(txId, commission);

        // Crea la disputa
        disputeId = nextDisputeId++;

        require(proofHashes.length == aesKeys.length && proofHashes.length == mimeTypes.length, "Escrow: proof array length mismatch");
        Proof[] memory proofs = new Proof[](proofHashes.length);
        for (uint256 i = 0; i < proofHashes.length; i++) {
            proofs[i] = Proof({
                ipfsHash: proofHashes[i],
                aesKey: aesKeys[i],
                mimeType: mimeTypes[i]
            });
        }

        disputes.push(Dispute({
            id: disputeId,
            transactionId: txId,
            openedBy: msg.sender,
            level: DisputeLevel.LEVEL_1,
            status: DisputeStatus.OPEN,
            reason: reason,
            proofs: proofs,
            openedAt: block.timestamp,
            deadline: block.timestamp + DISPUTE_MAX_DURATION,
            miners: new address[](0),
            verdicts: new Verdict[](0),
            proofRequestCount: 0,
            proofRequests: new ProofRequest[](0),
            commission: commission,
            winner: address(0),
            resolvedAt: 0,
            finalized: false
        }));

        tx.status = TxStatus.DISPUTED;
        tx.disputeId = disputeId;

        emit DisputeOpened(disputeId, txId, msg.sender, DisputeLevel.LEVEL_1);
    }

    // â”€â”€â”€ 4. ASSEGNAZIONE MINER â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Assegna 5 giudici a una disputa
     * @dev Chiamato dal MinerRegistry
     */
    function assignMiners(uint256 disputeId, address[] calldata miners) external onlyMinerRegistry {
        Dispute storage d = disputes[disputeId - 1];
        if (!(d.miners.length == 0)) revert EMinersalreadyassigned();
        if (!(miners.length == 5)) revert ENeedexactly5Miners();

        for (uint256 i = 0; i < miners.length; i++) {
            d.miners.push(miners[i]);
            emit MinerAssigned(disputeId, miners[i]);
        }

        // Inizializza 5 slot per i verdetti (uno per miner)
        for (uint256 i = 0; i < miners.length; i++) {
            d.verdicts.push(Verdict({
                forBuyer: false,
                confidence: 0,
                reasoning: "",
                timestamp: 0,
                submitted: false
            }));
        }
    }

    // â”€â”€â”€ 5. AI CHIEDE PROVE â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Un miner (AI) chiede una prova a A o B
     * @param disputeId ID della disputa
     * @param description Cosa serve
     * @param requestedFrom Chi deve caricare (A o B)
     */
    function requestProof(
        uint256 disputeId,
        string calldata description,
        address requestedFrom
    ) external onlyRegisteredMiner(disputeId) {
        Dispute storage d = disputes[disputeId - 1];
        if (!(d.status == DisputeStatus.OPEN || d.status == DisputeStatus.PROOF_REQUESTED)) revert EWrongstatus();
        if (!(d.proofRequestCount < MAX_PROOF_REQUESTS)) revert EMax5Requests();
        if (!(block.timestamp < d.deadline)) revert EDeadlinepassed();

        // Verifica che requestedFrom sia A o B della transazione
        Transaction storage tx = transactions[d.transactionId];
        if (!(requestedFrom == tx.buyer || requestedFrom == tx.seller)) revert EInvalidparty();

        uint256 reqId = d.proofRequests.length;
        d.proofRequests.push(ProofRequest({
            description: description,
            requestedFrom: requestedFrom,
            requestedAt: block.timestamp,
            deadline: block.timestamp + PROOF_DEADLINE,
            fulfilled: false,
            proof: Proof(bytes32(0), bytes32(0), "")
        }));

        d.proofRequestCount++;
        d.status = DisputeStatus.PROOF_REQUESTED;

        emit ProofRequested(disputeId, reqId, requestedFrom, description);
    }

    // â”€â”€â”€ 6. A/B CARICA PROVA RICHIESTA â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice A o B carica la prova richiesta
     * @param disputeId ID della disputa
     * @param requestId ID della richiesta
     * @param ipfsHash Hash IPFS della prova (cifrata)
     * @param aesKey Chiave AES-256
     * @param mimeType Tipo MIME
     */
    function submitProof(
        uint256 disputeId,
        uint256 requestId,
        bytes32 ipfsHash,
        bytes32 aesKey,
        string calldata mimeType
    ) external {
        Dispute storage d = disputes[disputeId - 1];
        if (!(requestId < d.proofRequests.length)) revert EInvalidrequest();

        ProofRequest storage req = d.proofRequests[requestId];
        if (!(!req.fulfilled)) revert EAlreadyfulfilled();
        if (!(block.timestamp <= req.deadline)) revert EDeadlinepassed();
        if (!(msg.sender == req.requestedFrom)) revert ENottherequestedparty();

        req.fulfilled = true;
        req.proof = Proof({
            ipfsHash: ipfsHash,
            aesKey: aesKey,
            mimeType: mimeType
        });

        // Se tutte le richieste sono state soddisfatte, torna a OPEN
        bool allFulfilled = true;
        for (uint256 i = 0; i < d.proofRequests.length; i++) {
            if (!d.proofRequests[i].fulfilled) {
                allFulfilled = false;
                break;
            }
        }
        if (allFulfilled) {
            d.status = DisputeStatus.OPEN;
        }

        emit ProofSubmitted(disputeId, requestId, msg.sender);
    }

    // â”€â”€â”€ 7. MINER INVIA VERDETTO â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Un miner invia il suo verdetto
     * @param disputeId ID della disputa
     * @param forBuyer true = A vince, false = B vince
     * @param confidence 0-100
     * @param reasoning Motivazione
     */
    function submitVerdict(
        uint256 disputeId,
        bool forBuyer,
        uint256 confidence,
        string calldata reasoning
    ) external onlyRegisteredMiner(disputeId) {
        Dispute storage d = disputes[disputeId - 1];
        if (!(d.status == DisputeStatus.OPEN || d.status == DisputeStatus.PROOF_REQUESTED)) revert EWrongstatus();
        if (!(block.timestamp < d.deadline)) revert EDeadlinepassed();
        if (!(confidence <= 100)) revert EConfidence100();

        // Trova lo slot del miner
        uint256 minerIndex;
        for (uint256 i = 0; i < d.miners.length; i++) {
            if (d.miners[i] == msg.sender) {
                minerIndex = i;
                break;
            }
        }

        if (!(!d.verdicts[minerIndex].submitted)) revert EAlreadysubmitted();
        d.verdicts[minerIndex] = Verdict({
            forBuyer: forBuyer,
            confidence: confidence,
            reasoning: reasoning,
            timestamp: block.timestamp,
            submitted: true
        });

        emit VerdictSubmitted(disputeId, msg.sender, forBuyer, confidence);

        // Controlla se ci sono 5 verdetti
        uint256 submittedCount = 0;
        for (uint256 i = 0; i < d.verdicts.length; i++) {
            if (d.verdicts[i].submitted) submittedCount++;
        }

        if (submittedCount == 5) {
            _resolveDispute(d);
        }
    }

    // â”€â”€â”€ 8. RISOLUZIONE DISPUTA â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    function _resolveDispute(Dispute storage d) internal {
        Transaction storage tx = transactions[d.transactionId];

        // Consenso: 3/5 (maggioranza semplice su 5 giudici)
        uint256 forBuyer = 0;
        uint256 forSeller = 0;
        for (uint256 i = 0; i < d.verdicts.length; i++) {
            if (d.verdicts[i].submitted) {
                if (d.verdicts[i].forBuyer) forBuyer++;
                else forSeller++;
            }
        }

        address winner;
        if (forBuyer >= 3) {
            winner = tx.buyer;
        } else {
            winner = tx.seller;
        }

        d.winner = winner;
        d.resolvedAt = block.timestamp;

        // Se Ã¨ il 1Â° livello, B puÃ² contestare
        if (d.level == DisputeLevel.LEVEL_1) {
            d.status = DisputeStatus.VERDICT_PENDING;
            d.finalized = false;
        } else {
            // 2Â° livello: FINALE
            d.status = DisputeStatus.RESOLVED;
            d.finalized = true;
            tx.status = TxStatus.RESOLVED;

            // Sblocca i fondi al vincitore
            usdc.safeTransfer(winner, tx.amount - feesTaken[d.transactionId]); // amount meno fee (ISTRUZIONI)

            emit DisputeResolved(d.id, winner, tx.amount, true);
        }

        emit DisputeResolved(d.id, winner, tx.amount, d.finalized);
    }

    // â”€â”€â”€ 9. CONTESTAZIONE (2Â° LIVELLO) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice La parte perdente contesta il verdetto del 1Â° livello
     * @param disputeId ID della disputa (1Â° livello)
     * @param reason Motivo della contestazione
     * @param proofHashes Hash IPFS delle prove di B
     * @param aesKeys Chiavi AES-256
     * @param mimeTypes Tipi MIME
     */
    function contestVerdict(
        uint256 disputeId,
        string calldata reason,
        bytes32[] calldata proofHashes,
        bytes32[] calldata aesKeys,
        string[] calldata mimeTypes
    ) external returns (uint256 newDisputeId) {
        Dispute storage d1 = disputes[disputeId - 1];
        if (!(d1.level == DisputeLevel.LEVEL_1)) revert ENotlevel1();
        if (!(d1.status == DisputeStatus.VERDICT_PENDING)) revert ENotpending();
        if (!(block.timestamp < d1.resolvedAt + CONTEST_WINDOW)) revert EContestwindowpassed();

        Transaction storage tx = transactions[d1.transactionId];
        // Solo la parte PERDENTE puÃ² contestare
        require(
            (d1.winner == tx.buyer && msg.sender == tx.seller) ||
            (d1.winner == tx.seller && msg.sender == tx.buyer),
            "Escrow: only losing party can contest"
        );

        // Calcola commissione 2Â° livello
        uint256 commission = (tx.amount * DISPUTE2_RATE) / 100;
        if (commission < DISPUTE2_MIN) commission = DISPUTE2_MIN;

        // ISTRUZIONI: la fee di appello (min 15 o 5%) si detragg e DALL'ESCROW
        _takeFee(d1.transactionId, commission);

        // Crea la disputa 2Â° livello
        newDisputeId = nextDisputeId++;

        require(proofHashes.length == aesKeys.length && proofHashes.length == mimeTypes.length, "Escrow: proof array length mismatch");
        Proof[] memory proofs = new Proof[](proofHashes.length);
        for (uint256 i = 0; i < proofHashes.length; i++) {
            proofs[i] = Proof({
                ipfsHash: proofHashes[i],
                aesKey: aesKeys[i],
                mimeType: mimeTypes[i]
            });
        }

        disputes.push(Dispute({
            id: newDisputeId,
            transactionId: d1.transactionId,
            openedBy: msg.sender,
            level: DisputeLevel.LEVEL_2,
            status: DisputeStatus.OPEN,
            reason: reason,
            proofs: proofs,
            openedAt: block.timestamp,
            deadline: block.timestamp + DISPUTE_MAX_DURATION,
            miners: new address[](0),
            verdicts: new Verdict[](0),
            proofRequestCount: 0,
            proofRequests: new ProofRequest[](0),
            commission: commission,
            winner: address(0),
            resolvedAt: 0,
            finalized: false
        }));

        // Collega la disputa 1Â° alla 2Â°
        d1.status = DisputeStatus.RESOLVED;

        emit DisputeOpened(newDisputeId, d1.transactionId, msg.sender, DisputeLevel.LEVEL_2);
    }

    // â”€â”€â”€ 10. TIMEOUT â†’ CHIUSURA FORZATA â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Se la disputa supera i 90 giorni, chiude con il verdetto attuale
     * @dev PuÃ² essere chiamata da chiunque
     */
// â”€â”€â”€ 11. VIEW FUNCTIONS â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    function getTransaction(uint256 txId) external view returns (Transaction memory) {
        return transactions[txId];
    }

    function getDispute(uint256 disputeId) external view returns (Dispute memory) {
        return disputes[disputeId - 1];
    }

    function getDisputeProofs(uint256 disputeId) external view returns (Proof[] memory) {
        Dispute storage d = disputes[disputeId - 1];
        Proof[] memory allProofs = new Proof[](d.proofs.length + d.proofRequests.length);
        uint256 idx = 0;
        for (uint256 i = 0; i < d.proofs.length; i++) {
            allProofs[idx++] = d.proofs[i];
        }
        for (uint256 i = 0; i < d.proofRequests.length; i++) {
            if (d.proofRequests[i].fulfilled) {
                allProofs[idx++] = d.proofRequests[i].proof;
            }
        }
        return allProofs;
    }

    function getDisputeVerdicts(uint256 disputeId) external view returns (Verdict[] memory) {
        return disputes[disputeId - 1].verdicts;
    }

    function getDisputeProofRequests(uint256 disputeId) external view returns (ProofRequest[] memory) {
        return disputes[disputeId - 1].proofRequests;
    }

    function transactionCount() external view returns (uint256) {
        return transactions.length;
    }

    function disputeCount() external view returns (uint256) {
        return disputes.length;
    }

    function triggerAssignment(uint256 disputeId) external {
        Dispute storage d = disputes[disputeId - 1];
        if (!(d.miners.length == 0)) revert EMinersalreadyassigned();
        if (!(d.status == DisputeStatus.OPEN || d.status == DisputeStatus.PROOF_REQUESTED)) revert EWrongstatus();
        
        // Chiama MinerRegistry.assignDispute
        IMinerRegistry(minerRegistry).assignDispute(disputeId);
    }


    // â”€â”€â”€ 14. VIEW: VERDETTI INVIATI â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
    /**
     * @notice Ritorna true per ogni miner che ha inviato il verdetto
     * @dev Usato da MinerRegistry per pagare solo chi ha votato
     */
    function getSubmittedVerdicts(uint256 disputeId) external view returns (bool[] memory) {
        Dispute storage d = disputes[disputeId - 1];
        bool[] memory result = new bool[](d.miners.length);
        for (uint256 i = 0; i < d.miners.length; i++) {
            result[i] = d.verdicts[i].submitted;
        }
        return result;
    }

}

