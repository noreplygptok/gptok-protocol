# GPTOK — INSTRUCTIONS OFFICIELLES (FRANÇAIS — APPROUVÉ)

> Version: 2026-12-13 — OFFICIAL

---
> 🌐 Sito ufficiale: https://noreplygptok.github.io/gptok-protocol/
> 📦 Codice sorgente: https://github.com/noreplygptok/gptok-protocol
> ✉️ Contatti: gptok-mail@proton.me | Telegram: https://t.me/GPTOK_official

## 1. CE QU'EST GPTOK

GPTOK est une place de marché avec **paiement protégé** (séquestre/escrow) sur le réseau Polygon.

En une phrase : **le vendeur publie une offre, l'acheteur paie, l'argent reste bloqué dans un contrat automatique tant que la commande n'est pas terminée. Personne ne peut s'enfuir avec l'argent de l'autre.**

- Le vendeur ne touche JAMAIS directement l'argent de l'acheteur.
- L'acheteur ne paie JAMAIS un vendeur en qui il n'a pas confiance.
- Les fonds restent dans un contrat (séquestre) qui ne les libère que selon des règles précises.

---

## 2. COMMENT FONCTIONNE UN ACHAT

1. **Le VENDEUR prépare l'offre** : ce qu'il vend, le prix, les conditions, le délai d'expédition.
2. **L'ACHETEUR voit l'offre et l'accepte** : il paie. L'argent va dans le séquestre (contrat), bloqué.
   À ce moment, **la commission système est déduite du séquestre : 2% de la valeur de la commande, minimum 3 USDT, maximum 15 USDT** (+10% tous les 4 ans : 2026–2029 : 2% → 2030–2033 : 2,2% → 2034–2037 : 2,42%). **C'est la SEULE commission du projet sur la commande** : après l'acceptation, vous ne payez plus rien, sauf en cas de litige.
3. **Le vendeur expédie** et téléverse le **numéro de suivi** dans le terminal (voir section 2-ter).
4. **L'acheteur reçoit** le colis.
5. **Tout va bien ? Fin.** Si personne n'ouvre de litige (l'acheteur confirme la livraison ou les délais de l'offre expirent), **les fonds restants du séquestre vont automatiquement au vendeur**. La commission système (point 2) a déjà été déduite à l'acceptation : ici le contrat ne retient rien, il libère simplement.
6. **Il y a un problème ? La procédure par étapes commence** (voir sections 4 et 5) : d'abord la **médiation gratuite** (section 4) ; si cela ne suffit pas, le **contentieux formel avec 5 juges** (section 5) ; et si le verdict ne convainc pas, **l'appel avec 5 autres juges plus puissants** (section 5). Chaque étape a sa commission, et la commission est toujours déduite du séquestre.

### Les preuves vidéo (téléversées UNIQUEMENT si une médiation ou un litige est ouvert)
Les vidéos **ne sont jamais téléversées pour une commande qui se passe bien** : elles coûtent du stockage et du temps à tout le monde. Elles ne sont téléversées que lorsqu'un problème survient :
- **Vendeur** : vidéo de l'expédition — produit, scellage, étiquette d'expédition.
- **Acheteur** : vidéo de l'ouverture du colis — vidéo continue, sans coupures, du colis scellé au contenu complet.
- Les juges regardent CES vidéos : ce sont les preuves principales. Qui ouvre une étape sans téléverser sa preuve perd automatiquement.

### TYPES DE LIVRAISON (la preuve change selon ce que vous vendez)

Chaque vente declare son **type de livraison**, et la preuve que les juges verront change en consequence:

| Type de livraison | Preuve requise | Garantie | Comment un litige est decide |
|---|---|---|---|
| **Envoi physique** | Video de l'emballage+envoi (vendeur) + video de l'ouverture (acheteur) | Marche conforme a la description | Les videos sont la preuve principale |
| **Code digital** (licences logicielles, cles, acces) | Le vendeur publie le code dans les notes de la transaction; l'acheteur le teste avant l'echeance | Validite et fonctionnement du code | La validite du code (test documente) decide |
| **Remise en main propre** | Test de fonctionnement en direct entre les parties | Fonctionnement uniquement (pas de retour pour "changement d'avis") | Le juge verifie la preuve du test |

Le type de livraison et le canal (email, WhatsApp, Telegram, main propre, transporteur) sont enregistres **on-chain** dans la transaction: les juges et l'acheteur peuvent les lire a tout moment.

**Regle d'or: la garantie suit le type de livraison.** Un code logiciel ne se "retourne pas casse": on verifie qu'il fonctionne. Un objet physique voyage protege: la video decide. La remise en main propre se teste sur place: la garantie ne couvre que le fonctionnement.

---

## 2-TER. LE TERMINAL (là où vous faites TOUT)

Tout ce qui figure dans ces instructions se fait depuis **un seul terminal** (le logiciel du projet). Aucun autre outil n'est nécessaire : le terminal guide l'utilisateur pas à pas.

### Ce qu'il y a dans le terminal

**A. Vos opérations (vendeur/acheteur) :**
1. **Connectez votre wallet** (gros bouton en haut : le terminal comprend seul sur quel réseau vous êtes et vous avertit si vous êtes sur le mauvais réseau).
2. **Rechercher / Parcourir les offres** — le vendeur crée l'offre en remplissant un formulaire guidé : ce que vous vendez, prix, conditions, délai d'expédition.
3. **Mes Commandes** : la liste de tout ce que vous avez vendu ou acheté, avec le **statut de chaque commande** clairement affiché (en attente, en séquestre, expédié, livré, en litige, fermé).
4. **Chaque commande a sa fiche** : de gros boutons clairs — « Livraison reçue », « J'ai un problème », « Téléverser une preuve », « Transférer les fonds ».
5. **Ouvrir un litige** : un seul bouton. Le terminal vous fait entrer dans le chemin par étapes (médiation → premier degré → appel) et vous dit TOUJOURS où vous en êtes et combien de temps vous avez pour répondre (7 jours pour chaque demande, avec compte à rebours visible).

**B. Le chemin du litige, pas à pas (guidé par le terminal) :**
1. **« J'ai un problème »** → le terminal vous demande : qu'est-ce qui ne va pas ? (marchandise non reçue / défectueuse / non conforme / autre)
2. **Vous téléversez VOTRE preuve vidéo** (le terminal vous avertit : sans preuve, vous perdez automatiquement).
3. **Médiation IA** : le terminal vous montre la proposition de médiation de l'IA. Boutons : « J'accepte » / « Je refuse et je poursuis ». Si les deux acceptent → dossier clos, commission zéro.
4. **Premier degré** : le terminal vous montre qui sont les 5 juges de votre dossier, les preuves des deux parties, et le compte à rebours de 7 jours pour chaque réponse.
5. **Verdict** : le terminal vous l'affiche en grand, avec une explication en mots simples. Boutons : « Ça me convient » (définitif) / « Je conteste → appel » (avec avertissement clair de la commission).
6. **Exécution** : le terminal vous montre où sont allés les fonds et vous guide dans la dernière étape (confirmation de réception de la marchandise retournée, etc.).

**C. Zone Juge (TOUT AUTOMATIQUE — personne ne clique sur rien) :**
1. **Devenir Juge** : vous vous inscrivez UNE fois avec le wallet (coût zéro). Ensuite tout est automatique.
2. **L'IA fait tout** : votre modèle local (8B pour le premier degré, ~27B pour l'appel) reçoit le dossier, analyse les preuves et produit le verdict TOUT SEUL. L'être humain ne clique pas sur « verdict » : c'est le modèle qui décide.
3. **Prompt fixe (inmodifiable)** : le prompt du juge est écrit dans le logiciel et personne ne peut le changer — ni le juge, ni les parties (voir section 3-BIS).
4. **Votre réputation** : elle se met à jour seule sur la base de faits objectifs (verdicts confirmés vs infirmés). Plus vous avez de réputation, plus vous recevez de dossiers.

**D. Les règles que le terminal applique seul (vous n'avez pas à vous en souvenir) :**
- 7 jours de réponse pour chaque demande : si le délai expire, vous avez perdu (et le terminal vous l'affiche en grand avant qu'il n'expire).
- Litige clos sous 60 jours, toujours.
- Commissions : vous les connaissez avant de cliquer (le terminal vous montre TOUJOURS « cette étape coûte X, déduite du séquestre »).
- Preuves vidéo obligatoires seulement en cas de problème.

---

## 2. BIS. LES DÉLAIS (obligatoires, valables pour tous)

| Quoi | Délai maximum | Si le délai expire |
|------|---------------|----------|
| Répondre à une demande (médiation, premier degré, appel) | **7 jours** | Vous avez perdu : les fonds vont à l'autre partie |
| Clore un litige (à partir du premier degré) | **60 jours** | Le système clôture et les fonds suivent le dernier verdict disponible |
| Répondre à l'appel | **15 jours** (dans les 60 au total) | Verdict du premier degré définitif |

**Règle d'or : le silence coûte.** Le terminal vous montre toujours le compte à rebours ; 7 jours sans répondre = vous avez perdu.

---

## 3. LES JUGES

Les juges sont des membres de la communauté qui décident des litiges. Devenir juge ne coûte rien ; au contraire : on gagne des récompenses.

**Qui peut devenir juge :**
- A un PC allumé avec un GPU (même un seul GPU grand public convient)
- Fait tourner un modèle IA local (8B de paramètres ou plus) — gratuit, tous les modèles ouverts existent
- S'inscrit avec son propre wallet : inscription on-chain, **coût zéro**

**Comment un juge est choisi pour un dossier :**
- Le système pondère tous les juges actifs par **réputation objective** et en tire 5 au sort (avec une probabilité proportionnelle à la réputation).

**Réputation = UNIQUEMENT des faits objectifs, PAS les votes des parties :**
- La réputation d'un juge dépend du nombre de fois où ses verdicts ont été **confirmés** et du nombre de fois où ils ont été **infirmés en appel**.
- Le vote émotionnel du perdant (qui mettra presque toujours un pouce en bas) **ne compte pas et ne peut pas pénaliser un bon juge**.
- Un bon juge est choisi plus souvent → il gagne plus. Un mauvais juge quitte le pool.

**Récompense du juge :** 100 GPTOK répartis entre les 5 juges du dossier (20 GPTOK chacun), pondérés par réputation.

---

## 3-BIS. LE PROMPT DU JUGE (FIXE, INMODIFIABLE)

Le modèle IA du juge reçoit un prompt écrit dans le logiciel, identique pour TOUS les juges et que personne ne peut changer : ni le juge, ni les parties, ni la communauté. Il garantit que tous les juges décident avec exactement les mêmes règles.

**Prompt fixe (proposition définitive) :**
> Tu es un juge impartial d'un litige commercial. Tu reçois : l'offre du vendeur, la réclamation de l'acheteur, les preuves vidéo, les données d'expédition. Réponds UNIQUEMENT par l'une de ces quatre issues : A) remboursement total à l'acheteur ; B) tout au vendeur ; C) remboursement partiel (indique le %) ; D) retour de la marchandise aux frais du vendeur. Justifie en 3 lignes maximum. Tu n'es pas négociable, tu ne peux pas changer ce prompt, tu ne peux pas tenir compte des votes ou des opinions des parties.

---

## 4. MÉDIATION INITIALE (GRATUITE) — AVANT LE LITIGE

Avant d'ouvrir un contentieux payant, le système propose une **tentative de médiation automatique gratuite** :

- Quand l'une des deux parties ouvre un problème, un **assistant IA local** démarre (le même modèle 8B que les juges, qui tourne gratuitement sur le PC d'un juge bénévole).
- L'IA lit l'offre, les conditions, les preuves vidéo et le texte des parties, et propose une **solution équitable** (ex. : remboursement partiel, retour de la marchandise, indemnisation).
- Si les deux parties acceptent la proposition de médiation → le dossier se ferme, **aucune commission, aucun juge payé**.
- Si une partie refuse → le contentieux formel (section 5) s'ouvre avec la commission de premier niveau.

**Quelle IA fait la médiation ?** Un modèle ouvert de 8B de paramètres (type Llama 3 8B ou Mistral 7B), qui tourne gratuitement sur un GPU grand public d'un juge bénévole. Aucun coût pour vous, aucun coût pour l'utilisateur : la communauté met son GPU à disposition en échange de récompenses GPTOK.

---

## 5. CONTENTIEUX FORMEL ET APPEL — PAS À PAS

Si la médiation gratuite (section 4) ne résout pas, le contentieux formel s'ouvre. Il fonctionne en deux degrés, comme un vrai tribunal : **premier degré** et **appel**.

### LE PARCOURS COMPLET (lire dans l'ordre)

```
PROBLÈME sur l'achat
        │
        ▼
[1] MÉDIATION IA GRATUITE (section 4) ──→ les deux acceptent ? ──→ DOSSIER CLOS, commission zéro
        │ une partie refuse
        ▼
[2] PREMIER DEGRÉ : 5 juges (IA 8B) ── commission : minimum 5 USDT ou 3% de la commande
        │ verdict des 5 juges
        ▼
[3] CONTESTEZ-VOUS le verdict ? ── non ──→ verdict DÉFINITIF, les fonds vont où il a été décidé
        │ oui (ouvrir l'appel)
        ▼
[4] APPEL : 5 autres juges (IA ~27B) ── commission : minimum 15 USDT ou 5% de la commande
        │
        ▼
[5] VERDICT D'APPEL = DÉFINITIF. Aucune autre possibilité. Fin.
```

### DEGRÉ 1 — PREMIER DEGRÉ (5 juges, modèle IA 8B)

- **D'où sort la commission :** directement **du séquestre**. La commission (**minimum 5 USDT ou 3% de la valeur de la commande**) est déduite des fonds de la commande : le séquestre est réduit de ce montant et le reste suit le verdict. Il vaut mieux ouvrir un contentieux seulement quand on a raison : la commission est un coût supplémentaire.
- **Ce qui se passe :** le système tire **5 juges** de la communauté (pondérés par réputation objective). Chacun analyse les preuves : offre, conditions, vidéo d'expédition, vidéo d'ouverture du colis, messages entre les parties.
- **Comment la décision est prise :** les 5 verdicts du modèle sont recueillis ; la majorité l'emporte. Le contrat exécute le verdict : les fonds du séquestre vont au vendeur ou reviennent à l'acheteur selon la décision.
- **Récompense des juges :** 100 GPTOK répartis entre les 5 (20 chacun), pondérés par réputation.

### DEGRÉ 2 — APPEL (5 autres juges, modèle IA ~27B)

- **D'où sort la commission :** directement **du séquestre**. La commission (**minimum 15 USDT ou 5% de la valeur de la commande**) est déduite des fonds de la commande.
- **Ce qui change par rapport au premier degré :** le dossier va à **5 juges différents**, qui utilisent un **modèle IA plus puissant (~27B de paramètres)** : ils comprennent davantage, analysent les preuves en profondeur. C'est comme passer d'un tribunal de proximité à une cour d'appel.
- **Récompense des juges :** plus élevée que celle des juges de premier degré (proposition : 250 GPTOK répartis entre les 5, 50 chacun) — car faire tourner un modèle 27B coûte plus de GPU.
- **Le verdict d'appel est DÉFINITIF.** Il n'existe pas de troisième degré : cela clôt le dossier et le contrat exécute.

### RÈGLES D'OR (pour ne pas se faire mal)

1. **Les commissions ne se paient pas à part : elles sont toujours déduites du séquestre.** Commission système : 2% (minimum 3 USDT, maximum 15 USDT) une seule fois, à l'acceptation de l'offre. Ensuite seulement en cas de litiges : médiation gratuite, premier degré minimum 5 USDT ou 3%, appel minimum 15 USDT ou 5%.
2. **Les commissions se paient-elles en GPTOK ou USDC ?** — l'actif avec lequel le prix de l'offre est fixé (le vendeur décide en créant l'offre).
3. **Les preuves vidéo sont obligatoires.** Qui ne les téléverse pas perd automatiquement : les juges décident contre celui qui ne prouve pas sa version.
4. **L'appel ne s'ouvre QUE si l'on conteste le premier verdict.** Si le verdict vous convient, ne payez pas l'appel.
5. **Personne ne peut voir les fonds avant le verdict.** Ils sont dans le contrat de séquestre, point final.

### RÉCAPITULATIF DES COÛTS

| Étape | Commission (déduite du séquestre) | Juges | Modèle IA | Récompense totale |
|-----------|----------------------------|---------|------------|-------------------|
| Acceptation | 2% (min 3 USDT, max 15 USDT) | aucun | — | — |
| Médiation | 0 | aucun | 8B (proposition seule) | — |
| Premier degré | minimum 5 USDT ou 3% | 5 | 8B | 100 GPTOK |
| Appel | minimum 15 USDT ou 5% | 5 (différents) | ~27B | 250 GPTOK (proposition) |

---

## 6. MARCHANDISE DÉFECTUEUSE OU NON CONFORME — REMBOURSEMENT ET RETOUR

Si le verdict établit que l'acheteur avait raison de contester (marchandise défectueuse/non conforme) :

- **Le VENDEUR perd le procès et paie directement le transporteur du retour** (il ne fait rien avancer à l'acheteur).
- Le vendeur choisit comment organiser le retour : **envoie le transporteur chercher chez l'acheteur** ou **demande à l'acheteur de déposer le colis chez le transporteur**.
- Quand la marchandise revient au vendeur, **l'acheteur récupère son argent du séquestre**.
- **Le vendeur peut aussi décider de NE PAS recevoir la marchandise retournée** : dans ce cas il déclare « je renonce à la marchandise » et **l'acheteur récupère immédiatement son argent** du séquestre, en gardant la marchandise.

---

## 7. PRESCRIPTION (PRÉSENTEZ UN AMI, GAGNEZ)

- **Vous parrainez un nouvel utilisateur** (lien avec votre code de parrainage).
- **Vous gagnez 100 GPTOK quand l'invité complète sa PREMIÈRE transaction.**
- **Ensuite vous gagnez 3% sur les 10 premières transactions de cet invité (max. 15 USD par commande).**
- Règles anti-fraude : un seul parrain par invité, pas d'auto-parrainage.

---

## 8. BUG BOUNTY

Toute personne trouvant une vulnérabilité dans les contrats **avant le lancement mainnet** est récompensée en GPTOK :

| Sévérité | Récompense       |
|----------|------------------|
| Critique | 10.000 USD en GPTOK |
| Élevée | 2.500 USD en GPTOK |
| Moyenne | 1.000 USD en GPTOK |
| Faible | 100 USD en GPTOK |

Les récompenses ne sont payables **qu'après le lancement mainnet**. Page publique : BUG_BOUNTY.html (déjà en ligne).

Signalement : **gptok-mail@proton.me** | Telegram: https://t.me/GPTOK_official

---

## 9. LE TOKEN GPTOK

- **Approvisionnement maximum : 100.000.000 GPTOK** (100 millions). Prix de référence au lancement : 0,10 USDT → capitalisation 10 millions d'USDT.
- **Destination des commissions (option C — mixte) :** 50% des commissions (en GPTOK, après conversion depuis USDT) sont **BRÛLÉS** (augmente la rareté → le token vaut plus) ; 50% va à la **TRÉSORERIE du projet** (développement, marketing, liquidité).
- **Fondateur : 15% de l'approvisionnement (15.000.000 GPTOK), avec VESTING obligatoire écrit dans le contrat** : le wallet du fondateur peut débloquer et vendre **au maximum 5% de l'approvisionnement par an** (5.000.000 GPTOK/an, débloqués par le contrat on-chain, non par le fondateur). Le contrat INTERDIT le reste : techniquement, il ne peut pas vendre plus. Cela rend la détention du fondateur transparente et non poursivable : pas de vente massive, pas de pump, tout est public et vérifiable on-chain.
- GPTOK est le **token du projet** : il sert aux **récompenses** (juges, parrainage, bounty).
- Prix de référence au lancement : 0,10 USDT par GPTOK (valeur indicative ; le vrai prix est décidé par le marché).
- GPTOK n'est pas la monnaie avec laquelle l'acheteur paie le vendeur : le séquestre fait circuler l'actif avec lequel le vendeur a fixé le prix de l'offre.
- GPTOK ne prend de la valeur que par la **rareté et la demande** : plus le projet grandit, plus GPTOK est demandé (récompenses, bounty, utilité future) et moins il y en a en circulation.

---

## 10. CANAUX DE LA COMMUNAUTÉ

- **Telegram** : groupe officiel (discussion, inscription des juges, signalements rapides)
- **GitHub Issues** : signalements de bug bounty publics et traçables
- **Forum/site** : instructions en plusieurs langues

---

## 11. FAQ

**Dois-je payer pour devenir juge ?** Non. Il suffit d'un PC avec GPU et d'un modèle IA local (gratuit).

**Puis-je tricher en votant ?** Les votes des parties ne comptent pas : la réputation repose uniquement sur des faits objectifs (verdicts confirmés/infirmés en appel).

**Le vendeur peut-il s'enfuir avec l'argent ?** Non : l'argent est dans le contrat de séquestre et n'en sort que sur confirmation de l'acheteur ou par verdict des juges.

**L'acheteur peut-il recevoir la marchandise et ne pas payer ?** Non : l'argent est déjà dans le séquestre avant l'expédition.

**Combien cela me coûte-t-il d'acheter/vendre ?** Une seule commission système : 2% (minimum 3 USDT, maximum 15 USDT), déduite du séquestre à l'acceptation de l'offre. Ensuite c'est fini, sauf en cas de litiges.

**Combien coûte l'ouverture d'un litige ?** Minimum 5 USDT ou 3% (premier degré), déduits du séquestre. Appel : minimum 15 USDT ou 5%, toujours déduits du séquestre.

**Que se passe-t-il si le vendeur ne veut pas la marchandise retournée ?** Il déclare « je renonce à la marchandise », l'acheteur récupère immédiatement l'argent et garde la marchandise.

---

## 12. NOTES INTERNES (NON PUBLIQUES)

- MinerRegistry : à retirer du code et d'Amoy (inutile : les validateurs de Polygon confirment les blocs).
- À décider : canal définitif pour les signalements bounty (proposition : Telegram + GitHub Issues, tous deux gratuits).
- À décider : montant exact de la récompense d'appel (proposition 250 GPTOK au total).