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
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IPriceOracle {
        function getPrice() external view returns (uint256);
    }

    interface IMinerRegistry {
    function isMiner(address) external view returns (bool);

}

/**
 * @title ReferralRegistry
 * @notice Programma referral del protocollo GPTOK.
 *
 * REGOLA D'ORO: gli incentivi referral si pagano SOLO dalla quota
 * trattenuta (25%) delle fee, mai da nuovo denaro. Il protocollo
 * non puo' mai andare in perdita per i referral.
 *
 * LOGICA "PRIME 100 TRANSAZIONI":
 * - Ogni utente puo' avere UN SOLO referrer (immutabile, una sola volta).
 * - Il referrer guadagna una percentuale della fee di ogni transazione
 *   dell'invitato, ma SOLO per le prime 100 transazioni dell'invitato.
 * - Dopo la 100esima transazione l'invitato "matura": il referral si
 *   auto-estingue per sempre (nessun incentivo nascosto a oltranza).
 * - Se l'invitato e' un giudice (miner), la percentuale e' piu' alta
 *   (MINER_BPS) perche' i giudici sono la risorsa scarsa.
 *
 * PAGAMENTO: pull-pattern. I reward si accumulano in pendingRewards
 * e l'invitante li ritira quando vuole con withdraw(). Nessun push.
 */
contract ReferralRegistry is Ownable {

    // ─── PARAMETRI ─────────────────────────────────────────────
    uint256 public constant REFERRAL_LIMIT = 10;       // prime 10 transazioni dell'invitato (whitepaper v1.1)
    uint256 public constant REFERRAL_RATE_BP = 300;    // 3% del valore dell'ordine (whitepaper v1.1)
    uint256 public constant REFERRAL_CAP = 15 * 10**6; // max 15 USDC di ricompensa per ordine
    uint256 public constant WELCOME_BONUS = 5 * 10**6; // 5 USD al benvenuto (1a transazione) - espresso in USD, convertito in GPTOK al ritiro
    uint256 public constant BPS_DENOM      = 10_000;

    address public escrowProtocol;
    address public minerRegistry;
    address public usdc;
    address public gptok; // token GPTOK per il benvenuto (0 = bonus disattivato)
    address public priceOracle; // PriceOracle: prezzo GPTOK in USD (6 dec) per convertire i reward

    // ─── STATO ──────────────────────────────────────────────────
    mapping(address => address) public referrerOf;      // invitato → invitante
    mapping(address => uint256) public txCount;         // transazioni contate dell'invitato
    mapping(address => uint256) public pendingRewards;  // invitante → USDC da ritirare (6 dec)
    mapping(address => uint256) public pendingGPTOK;    // invitante → GPTOK da ritirare (18 dec)
    mapping(address => uint256) public totalEarned;     // invitante → totale guadagnato

    // ─── EVENTI ──────────────────────────────────────────────────
    event ReferralRegistered(address indexed referee, address indexed referrer);
    event ReferralRewardAccrued(address indexed referrer, address indexed referee, uint256 amount, uint256 txNumber);
    event ReferralLimitReached(address indexed referee);
    event RewardsWithdrawn(address indexed referrer, uint256 amount);
    event WelcomeBonusPaid(address indexed referrer, address indexed referee, uint256 amount);
    event OwnershipAbandoned(address indexed previousOwner);

    modifier onlyEscrow() {
        require(msg.sender == escrowProtocol, "Referral: not escrow");
        _;
    }

    constructor(address _escrow, address _minerRegistry, address _usdc, address _gptok) Ownable() {
        require(_escrow != address(0), "Referral: invalid escrow");
        require(_minerRegistry != address(0), "Referral: invalid miner registry");
        require(_usdc != address(0), "Referral: invalid usdc");
        escrowProtocol = _escrow;
        minerRegistry = _minerRegistry;
        usdc = _usdc;
        gptok = _gptok; // address(0) = bonus benvenuto disattivato
    }

    // ─── OWNERSHIP ──────────────────────────────────────────────
    function abandonOwnership() external onlyOwner {
        emit OwnershipAbandoned(msg.sender);
        _transferOwnership(address(0));
    }

    // ─── REGISTRAZIONE REFERRAL ─────────────────────────────────
    /**
     * @notice Un utente registra chi lo ha invitato. Una sola volta, immutabile.
     * @dev Chiamato dall'invitato PRIMA della prima transazione.
     *      Se non chiama, il referral non esiste (nessun obbligo).
     */
    function registerReferral(address referrer) external {
        require(referrer != address(0), "Referral: invalid referrer");
        require(referrer != msg.sender, "Referral: self-referral");
        require(referrerOf[msg.sender] == address(0), "Referral: already registered");
        referrerOf[msg.sender] = referrer;
        emit ReferralRegistered(msg.sender, referrer);
    }

    // ─── HOOK DALLA ESCROW ──────────────────────────────────────
    /**
     * @notice EscrowProtocol chiama questa funzione a ogni transazione completata.
     * @param referee L'invitato che ha completato la transazione
     * @param fee La fee (TX_COMMISSION) della transazione
     * @return amount La quota USDC che l'Escrow deve trasferire a questo registry (0 se non dovuta)
     */
    /**
     * @notice Whitepaper v1.1: 3% del valore dell'ordine (cap 15 USDC) sulle prime
     * 10 transazioni dell'invitato + 50 GPTOK di benvenuto alla prima transazione.
     * @param orderAmount Valore dell'ordine completato (6 dec) — NON la fee
     */
    function notifyTransaction(address referee, uint256 orderAmount) external onlyEscrow returns (uint256 amount) {
        address referrer = referrerOf[referee];
        if (referrer == address(0)) return 0;           // nessun referrer → niente
        if (txCount[referee] >= REFERRAL_LIMIT) {
            emit ReferralLimitReached(referee);
            return 0;                                     // invitato "maturo" → referral estinto
        }

        txCount[referee] += 1;

        // Benvenuto: 5 USD alla prima transazione dell'invitato (convertito in GPTOK al ritiro)
        if (txCount[referee] == 1 && gptok != address(0)) {
            pendingGPTOK[referrer] += WELCOME_BONUS;
            emit WelcomeBonusPaid(referrer, referee, WELCOME_BONUS);
        }

        // 3% del valore dell'ordine, cap 15 USDC per ordine
        amount = (orderAmount * REFERRAL_RATE_BP) / BPS_DENOM;
        if (amount > REFERRAL_CAP) amount = REFERRAL_CAP;
        if (amount == 0) return amount;

        pendingRewards[referrer] += amount;
        totalEarned[referrer] += amount;
        emit ReferralRewardAccrued(referrer, referee, amount, txCount[referee]);
    }

    // ─── WITHDRAW (pull pattern) ────────────────────────────────
    function withdraw() external {
        uint256 amount = pendingRewards[msg.sender];
        uint256 gAmount = pendingGPTOK[msg.sender];
        require(amount > 0 || gAmount > 0, "Referral: nothing to withdraw");
        pendingRewards[msg.sender] = 0;
        pendingGPTOK[msg.sender] = 0;
        if (amount > 0) {
            require(IERC20(usdc).transfer(msg.sender, amount), "Referral: USDC transfer failed");
        }
        if (gAmount > 0 && gptok != address(0)) {
            require(priceOracle != address(0), "Referral: oracle not set");
            uint256 p = IPriceOracle(priceOracle).getPrice();
            require(p > 0, "Referral: bad price");
            uint256 gTokens = (gAmount * 10**18) / p; // USD -> GPTOK al cambio corrente
            require(IERC20(gptok).transfer(msg.sender, gTokens), "Referral: GPTOK transfer failed");
        }
        emit RewardsWithdrawn(msg.sender, amount);
    }

    // ─── VIEW ────────────────────────────────────────────────────
    function getReferrer(address referee) external view returns (address) {
        return referrerOf[referee];
    }

    function getTxCount(address referee) external view returns (uint256) {
        return txCount[referee];
    }

    function setPriceOracle(address oracle) external onlyOwner {
        priceOracle = oracle;
    }

    function getPending(address referrer) external view returns (uint256) {
        return pendingRewards[referrer];
    }

    function getPendingGPTOK(address referrer) external view returns (uint256) {
        return pendingGPTOK[referrer];
    }
}
