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

/**
 * @title WarrantyPolicy
 * @notice Sistema completo di garanzia per Guaranteed Purchase.
 *
 * Le parti, in createTransaction, scelgono UN tipo di garanzia.
 * Il tipo determina:
 *   - quali prove sono OBBLIGATORIE per aprire una disputa (mime type)
 *   - se la disputa "danneggiato/non funziona" richiede video (anti-frode)
 *   - la finestra di contestazione post-consegna
 *
 * Tipi di garanzia:
 *   DELIVERY_ONLY  → solo consegna: il pacco arriva integro e conforme
 *   FUNCTIONING    → funzionamento: l'oggetto funziona per N giorni
 *   CONFORMITY     → conformità: il bene corrisponde alla descrizione
 *   SERVICE         → servizio: il lavoro è fatto a regola d'arte
 *
 * L'AI dei miner riceve il warrantyType nel prompt di arbitraggio:
 * il prompt pubblico contiene le regole di prova per ogni tipo,
 * quindi i 5 giudici applicano sempre le stesse regole.
 */
// ─── Tipi di garanzia (livello file, visibili a tutti i contratti) ───
enum WarrantyType {
    DELIVERY_ONLY,  // 0: solo consegna
    FUNCTIONING,     // 1: funzionamento
    CONFORMITY,      // 2: conformità
    SERVICE          // 3: servizio/lavoro
}

contract WarrantyPolicy {

    // ─── Motivi di disputa (usati nel prompt AI) ────────────────────
    bytes32 public constant REASON_NOT_DELIVERED = keccak256("NOT_DELIVERED");
    bytes32 public constant REASON_DAMAGED       = keccak256("DAMAGED");
    bytes32 public constant REASON_NOT_WORKING   = keccak256("NOT_WORKING");
    bytes32 public constant REASON_NOT_CONFORM   = keccak256("NOT_CONFORM");
    bytes32 public constant REASON_SERVICE_FAILED = keccak256("SERVICE_FAILED");

    // ─── Parametri ──────────────────────────────────────────────────
    uint256 public immutable minWarrantyDays;   // finestra minima
    uint256 public immutable maxWarrantyDays;   // finestra massima (365)

    constructor(uint256 _minDays, uint256 _maxDays) {
        require(_minDays >= 1, "Warranty: min >= 1");
        require(_maxDays >= _minDays, "Warranty: max < min");
        minWarrantyDays = _minDays;
        maxWarrantyDays = _maxDays;
    }

    // ─── Validazione del tipo di garanzia ────────────────────────────
    /**
     * @notice Verifica che la durata della garanzia sia valida per il tipo scelto.
     * Regole:
     *  - DELIVERY_ONLY: la finestra è la durata della transazione (3-365 gg standard)
     *  - gli altri tipi: la finestra minima è 7 giorni (il funzionamento
     *    non si valuta in 3 giorni: serve tempo per usare l'oggetto)
     */
    function validateWarranty(WarrantyType wType, uint256 durationDays) external view {
        require(durationDays >= minWarrantyDays, "Warranty: below min");
        require(durationDays <= maxWarrantyDays, "Warranty: above max");
        if (wType != WarrantyType.DELIVERY_ONLY) {
            require(durationDays >= 7, "Warranty: min 7 days for non-delivery");
        }
    }

    // ─── Regole di prova per motivo di disputa ──────────────────────
    /**
     * @notice Dati i mimeTypes delle prove fornite, verifica se il motivo
     * di disputa è "ammissibile" secondo le regole del tipo di garanzia.
     *
     * Regole anti-frode (a prova di errore, deterministiche):
     *  - DAMAGED / NOT_WORKING: OBBLIGATORIO almeno un video (image/jpeg
     *    non basta: una foto si scatta quando si vuole, un video unboxing
     *    con sigillo integro→tagliato è la prova regina).
     *  - NOT_DELIVERED: nessuna prova video richiesta (la prova è il tracking).
     *  - NOT_CONFORM: foto o video, a scelta.
     *  - SERVICE_FAILED: a scelta.
     *
     * @return true se il motivo è ammissibile con queste prove
     */
    function isDisputeAdmissible(
        WarrantyType wType,
        bytes32 reason,
        string[] calldata mimeTypes
    ) external pure returns (bool) {
        if (reason == REASON_DAMAGED || reason == REASON_NOT_WORKING) {
            // Whitepaper v1.1: prova VIDEO (fisico) OPPURE screenshot+log (digitale)
            return _hasVideo(mimeTypes) || _hasDigitalProof(mimeTypes);
        }
        // NOT_DELIVERED, NOT_CONFORM, SERVICE_FAILED: ammissibili sempre
        // (le prove richieste le chiede l'AI fino a 5, come da whitepaper)
        return true;
    }

    // ─── Finestra di contestazione per tipo ─────────────────────────
    /**
     * @notice Moltiplicatore della finestra di contestazione.
     *  - DELIVERY_ONLY: 1x (la durata concordata È la garanzia)
     *  - FUNCTIONING: 1x (la durata concordata copre il funzionamento)
     *  - CONFORMITY: 1x
     *  - SERVICE: 1x
     * La finestra è sempre durationDays della transazione: le parti
     * decidono insieme (principio centrale del protocollo).
     */
    function contestWindow(WarrantyType /* wType */, uint256 durationDays) external pure returns (uint256) {
        return durationDays;
    }

    // ─── Descrizione testuale per il prompt AI ──────────────────────
    /**
     * @notice Restituisce la regola di arbitraggio in testo per il tipo di
     * garanzia. Il prompt di arbitraggio pubblico include questa stringa:
     * i 5 giudici applicano la stessa regola.
     */
    function arbitrationRule(WarrantyType wType) external pure returns (string memory) {
        if (wType == WarrantyType.DELIVERY_ONLY) {
            return "WARRANTY: DELIVERY_ONLY. Buyer wins if the goods arrived damaged or not as described at delivery. Seller wins if delivery is proven (tracking, unboxing video shows intact seal).";
        } else if (wType == WarrantyType.FUNCTIONING) {
            return "WARRANTY: FUNCTIONING. Buyer wins if the item demonstrably does not work (video of the defect required). Seller wins if buyer cannot show a reproducible defect video or the defect is buyer misuse.";
        } else if (wType == WarrantyType.CONFORMITY) {
            return "WARRANTY: CONFORMITY. Buyer wins if the delivered goods do not match the on-chain description hash. Compare buyer evidence against the agreed description.";
        } else {
            return "WARRANTY: SERVICE. Buyer wins if the service was not performed to standard. Evaluate milestones and acceptance evidence.";
        }
    }

    // ─── Internal ────────────────────────────────────────────────────
    /// @notice Prova digitale: image/* (screenshot datato) + text/plain|application/json (log)
    function _hasDigitalProof(string[] calldata mimeTypes) private pure returns (bool) {
        bool hasImage;
        bool hasLog;
        for (uint256 i = 0; i < mimeTypes.length; i++) {
            bytes memory m = bytes(mimeTypes[i]);
            if (_startsWith(m, "image/")) {
                hasImage = true;
            }
            if (_startsWith(m, "text/plain") || _startsWith(m, "application/json")) {
                hasLog = true;
            }
        }
        return hasImage && hasLog;
    }

    function _startsWith(bytes memory data, string memory prefix) private pure returns (bool) {
        bytes memory p = bytes(prefix);
        if (data.length < p.length) return false;
        for (uint256 i = 0; i < p.length; i++) {
            if (data[i] != p[i]) return false;
        }
        return true;
    }

    function _hasVideo(string[] calldata mimeTypes) private pure returns (bool) {
        for (uint256 i = 0; i < mimeTypes.length; i++) {
            bytes memory m = bytes(mimeTypes[i]);
            // cerca prefisso "video/"
            if (m.length >= 6 &&
                m[0] == "v" && m[1] == "i" && m[2] == "d" &&
                m[3] == "e" && m[4] == "o" && m[5] == "/") {
                return true;
            }
        }
        return false;
    }
}