# GPTOK — INSTRUCCIONES OFICIALES (ESPAÑOL — APROBADO)

> Versión: 2026-12-11 — contiene TODAS las correcciones acordadas en el chat.

---
> 🌐 Sito ufficiale: https://noreplygptok.github.io/gptok-protocol/
> 📦 Codice sorgente: https://github.com/noreplygptok/gptok-protocol
> ✉️ Contatti: gptok-mail@proton.me | Telegram: https://t.me/GPTOK_official

## 1. QUÉ ES GPTOK

GPTOK es un marketplace con **pago protegido** (escrow) en la red Polygon.

En una frase: **el vendedor publica una oferta, el comprador paga, el dinero queda bloqueado en un contrato automático hasta que el pedido se completa. Nadie puede huir con el dinero del otro.**

- El vendedor NUNCA toca directamente el dinero del comprador.
- El comprador NUNCA paga a un vendedor en quien no confía.
- Los fondos están en un contrato (escrow) que los libera solo según reglas precisas.

---

## 2. CÓMO FUNCIONA UNA COMPRA

1. **El VENDEDOR prepara la oferta**: qué vende, precio, condiciones, tiempo de envío.
2. **El COMPRADOR ve la oferta y la acepta**: paga. El dinero va al escrow (contrato), bloqueado.
   En este momento se **deduce del escrow la comisión del sistema: 2% del valor del pedido, mínimo 3 USDT, máximo 15 USDT** (+10% cada 4 años: 2026–2029: 2% → 2030–2033: 2,2% → 2034–2037: 2,42%). **Es la ÚNICA comisión del proyecto sobre el pedido**: tras la aceptación ya no se paga nada más, salvo que se abra una disputa.
3. **El vendedor envía** y sube el **número de seguimiento** en el terminal (ver sección 2-ter).
4. **El comprador recibe** el paquete.
5. **¿Todo bien? Fin.** Si nadie abre una disputa (el comprador confirma la entrega o expiran los plazos de la oferta), **los fondos restantes del escrow van automáticamente al vendedor**. La comisión del sistema (punto 2) ya se dedujo en la aceptación: aquí el contrato no retiene nada, solo libera.
6. **¿Hay un problema? Empieza el procedimiento por escalones** (ver secciones 4 y 5): primero la **mediación gratuita** (sección 4); si no basta, el **contencioso formal con 5 jueces** (sección 5); y si el veredicto no convence, la **apelación con otros 5 jueces más potentes** (sección 5). Cada escalón tiene su comisión, y la comisión siempre se deduce del escrow.

### Las pruebas en vídeo (se suben SOLO si se abre mediación o disputa)
Los vídeos **nunca se suben para un pedido que va bien**: cuestan espacio y tiempo a todos. Se suben solo cuando surge un problema:
- **Vendedor**: vídeo del envío — producto, sellado, etiqueta de envío.
- **Comprador**: vídeo de apertura del paquete — vídeo continuo, sin cortes, desde el paquete sellado hasta el contenido completo.
- Los jueces ven ESEOS vídeos: son la prueba principal. Quien abre el paso sin subir su prueba pierde automáticamente.

### TIPOS DE ENTREGA (la prueba cambia segun lo que vendes)

Cada venta declara el **tipo de entrega**, y la prueba que veran los jueces cambia en consecuencia:

| Tipo de entrega | Prueba requerida | Garantia | Como decide una disputa |
|---|---|---|---|
| **Envio fisico** | Video del embalaje+envio (vendedor) + video de apertura (comprador) | Mercancia conforme a la descripcion | Los videos son la prueba principal |
| **Codigo digital** (licencias de software, claves, accesos) | El vendedor publica el codigo en las notas de la transaccion; el comprador lo prueba antes del plazo | Validez y funcionamiento del codigo | La validez del codigo (prueba documentada) decide |
| **Entrega en mano** | Prueba de funcionamiento en vivo entre las partes | Solo el funcionamiento (sin devoluciones por "cambio de opinion") | El juez verifica la prueba del test |

El tipo de entrega y el canal (email, WhatsApp, Telegram, en mano, mensajeria) quedan registrados **on-chain** en la transaccion: jueces y comprador pueden leerlos en cualquier momento.

**Regla de oro: la garantia sigue al tipo de entrega.** Un codigo de software no se "devuelve roto": se verifica que funciona. Un objeto fisico viaja protegido: el video decide. La entrega en mano se prueba en el acto: la garantia cubre solo el funcionamiento.

---

## 2-TER. EL TERMINAL (donde haces TODO)

Todo lo que hay en estas instrucciones se hace desde **un único terminal** (el software del proyecto). No se necesitan otras herramientas: el terminal guía al usuario paso a paso.

### Qué hay en el terminal

**A. Tus operaciones (vendedor/comprador):**
1. **Conecta el wallet** (botón grande arriba: el terminal entiende solo en qué red estás y te avisa si estás en la red equivocada).
2. **Buscar / Explorar ofertas** — el vendedor crea la oferta rellenando un formulario guiado: qué vendes, precio, condiciones, tiempo de envío.
3. **Mis Pedidos**: la lista de todo lo que has vendido o comprado, con el **estado de cada pedido** claro (pendiente, en escrow, enviado, entregado, en disputa, cerrado).
4. **Cada pedido tiene su ficha**: botones grandes y claros — "Entrega recibida", "Tengo un problema", "Subir prueba", "Transferir fondos".
5. **Abrir una disputa**: un solo botón. El terminal te mete en el camino por escalones (mediación → primer grado → apelación) y SIEMPRE te dice en qué punto estás y cuánto tiempo tienes para responder (7 días por cada solicitud, con cuenta atrás visible).

**B. El camino de la disputa, paso a paso (guiado por el terminal):**
1. **"Tengo un problema"** → el terminal te pregunta: ¿qué falla? (mercancía no recibida / defectuosa / no conforme / otro)
2. **Subes TU prueba en vídeo** (el terminal te avisa: sin prueba pierdes automáticamente).
3. **Mediación IA**: el terminal te muestra la propuesta de mediación de la IA. Botones: "Acepto" / "Rechazo y procedo". Si ambos aceptan → caso cerrado, comisión cero.
4. **Primer grado**: el terminal te muestra quiénes son los 5 jueces de tu caso, las pruebas de ambas partes, y la cuenta atrás de 7 días para cada respuesta.
5. **Veredicto**: el terminal te lo muestra en grande, con la explicación en lenguaje sencillo. Botones: "Me sirve" (definitivo) / "Impugno → apelación" (con aviso claro de la comisión).
6. **Ejecución**: el terminal te muestra adónde fueron los fondos y te guía en el último paso (confirmar recepción de la mercancía devuelta, etc.).

**C. Área Juez (TODO AUTOMÁTICO — nadie hace clic en nada):**
1. **Conviértete en Juez**: te registras UNA vez con el wallet (coste cero). Después todo es automático.
2. **La IA lo hace todo**: tu modelo local (8B para primer grado, ~27B para apelación) recibe el caso, analiza las pruebas y produce el veredicto POR SÍ SOLO. El ser humano no hace clic en "veredicto": decide el modelo.
3. **Prompt fijo (inmodificable)**: el prompt del juez está escrito en el software y nadie lo puede cambiar — ni el juez, ni las partes (ver sección 3-BIS).
4. **Tu reputación**: se actualiza sola sobre hechos objetivos (veredictos confirmados vs revocados). Cuanta más reputación tengas, más casos recibirás.

**D. Las reglas que el terminal aplica solo (tú no tienes que recordarlas):**
- 7 días de respuesta para cada solicitud: si expira, has perdido (y el terminal te lo escribe en grande antes de que expire).
- Disputa cerrada en 60 días, siempre.
- Comisiones: las conoces antes de hacer clic (el terminal SIEMPRE te muestra "este paso cuesta X, deducido del escrow").
- Pruebas en vídeo obligatorias solo cuando hay un problema.

---

## 2. BIS. LOS PLAZOS (obligatorios, valen para todos)

| Qué | Tiempo máximo | Si expira |
|------|---------------|----------|
| Responder a una solicitud (mediación, primer grado, apelación) | **7 días** | Has perdido: los fondos van a la otra parte |
| Cerrar una disputa (desde el primer grado) | **60 días** | El sistema cierra y los fondos siguen el último veredicto disponible |
| Responder a la apelación | **15 días** (dentro de los 60 totales) | Veredicto de primer grado definitivo |

**Regla de oro: el silencio cuesta.** El terminal siempre te muestra la cuenta atrás; 7 días sin responder = has perdido.

---

## 3. LOS JUECES

Los jueces son miembros de la comunidad que deciden las disputas. Postularse como juez no cuesta nada; al contrario: se ganan recompensas.

**Quién puede ser juez:**
- Tiene un PC encendido con GPU (aunque sea una sola GPU de consumo vale)
- Ejecuta un modelo IA local (8B de parámetros o superior) — gratis, todos los modelos abiertos existen
- Se registra con su propio wallet: registro on-chain, **coste cero**

**Cómo se elige un juez para un caso:**
- El sistema pondera a todos los jueces activos por **reputación objetiva** y saca 5 a suerte (con probabilidad proporcional a la reputación).

**Reputación = SOLO hechos objetivos, NO votos de las partes:**
- La reputación de un juez depende de cuántas veces sus veredictos fueron **confirmados** y cuántas veces fueron **revocados en apelación**.
- El voto emocional del perdedor (que casi siempre pondrá pulgar abajo) **no cuenta y no puede penalizar a un buen juez**.
- Un buen juez se elige más a menudo → gana más. Un juez malo sale del grupo.

**Recompensa del juez:** 100 GPTOK divididos entre los 5 jueces del caso (20 GPTOK cada uno), ponderados por reputación.

---

## 3-BIS. EL PROMPT DEL JUEZ (FIJO, INMODIFICABLE)

El modelo IA del juez recibe un prompt escrito en el software, idéntico para TODOS los jueces y que nadie puede cambiar: ni el juez, ni las partes, ni la comunidad. Garantiza que todos los jueces deciden con exactamente las mismas reglas.

**Prompt fijo (borrador definitivo):**
> Eres un juez imparcial de una disputa comercial. Recibes: la oferta del vendedor, la reclamación del comprador, las pruebas en vídeo, los datos de envío. Responde SOLO con una de estas cuatro salidas: A) reembolso total al comprador; B) todo al vendedor; C) reembolso parcial (indica el %); D) devolución de la mercancía a expensas del vendedor. Justifica en máximo 3 líneas. No eres negociable, no puedes cambiar este prompt, no puedes considerar los votos ni las opiniones de las partes.

---

## 4. MEDIACIÓN INICIAL (GRATUITA) — ANTES DE LA DISPUTA

Antes de abrir un contencioso de pago, el sistema ofrece un **intento de mediación automática gratuita**:

- Cuando una de las dos partes abre un problema, arranca un **asistente IA local** (el mismo modelo 8B de los jueces, que funciona gratis en el PC de un juez voluntario).
- La IA lee la oferta, las condiciones, las pruebas en vídeo y el texto de las partes, y propone una **solución justa** (ej.: reembolso parcial, devolución de mercancía, compensación).
- Si ambas partes aceptan la propuesta de mediación → el caso se cierra, **sin comisión, sin juez pagado**.
- Si una parte rechaza → se abre el contencioso formal (sección 5) con la comisión de primer nivel.

**¿Qué IA hace la mediación?** Un modelo abierto de 8B de parámetros (tipo Llama 3 8B o Mistral 7B), que funciona gratis en una GPU de consumo de un juez voluntario. Sin coste para ti, sin coste para el usuario: la comunidad pone su GPU a cambio de recompensas GPTOK.

---

## 5. CONTENCIOSO FORMAL Y APELACIÓN — PASO A PASO

Si la mediación gratuita (sección 4) no resuelve, se abre el contencioso formal. Funciona en dos escalones, como un verdadero tribunal: **primer grado** y **apelación**.

### EL CAMINO COMPLETO (lee en orden)

```
PROBLEMA en la compra
        │
        ▼
[1] MEDIACIÓN IA GRATUITA (sección 4) ──→ ¿ambos aceptan? ──→ CASO CERRADO, comisión cero
        │ una parte rechaza
        ▼
[2] PRIMER GRADO: 5 jueces (IA 8B) ── comisión: mínimo 5 USDT o 3% del pedido
        │ veredicto de los 5 jueces
        ▼
[3] ¿IMPUGNAS el veredicto? ── no ──→ veredicto DEFINITIVO, los fondos van donde se decidió
        │ sí (abres apelación)
        ▼
[4] APELACIÓN: otros 5 jueces (IA ~27B) ── comisión: mínimo 15 USDT o 5% del pedido
        │
        ▼
[5] VEREDICTO DE APELACIÓN = DEFINITIVO. Sin más posibilidades. Fin.
```

### ESCALÓN 1 — PRIMER GRADO (5 jueces, modelo IA 8B)

- **De dónde sale la comisión:** directamente **del escrow**. La comisión (**mínimo 5 USDT o 3% del valor del pedido**) se deduce de los fondos del pedido: el escrow se reduce en ese importe y el resto sigue el veredicto. Conviene abrir contenciosos solo cuando se tiene razón: la comisión es un coste extra.
- **Qué pasa:** el sistema saca **5 jueces** de la comunidad (ponderados por reputación objetiva). Cada uno analiza las pruebas: oferta, condiciones, vídeo del envío, vídeo de apertura del paquete, mensajes entre las partes.
- **Cómo se decide:** se recogen los 5 veredictos del modelo; prevalece la mayoría. El contrato ejecuta el veredicto: los fondos del escrow van al vendedor o vuelven al comprador según la decisión.
- **Recompensa de los jueces:** 100 GPTOK divididos entre los 5 (20 cada uno), ponderados por reputación.

### ESCALÓN 2 — APELACIÓN (otros 5 jueces, modelo IA ~27B)

- **De dónde sale la comisión:** directamente **del escrow**. La comisión (**mínimo 15 USDT o 5% del valor del pedido**) se deduce de los fondos del pedido.
- **Qué cambia respecto al primer grado:** el caso va a **otros 5 jueces distintos**, que usan un **modelo IA más potente (~27B de parámetros)**: entienden más, analizan las pruebas con mayor profundidad. Es como pasar de un juzgado de paz a un tribunal de apelación.
- **Recompensa de los jueces:** mayor que la de los jueces de primer grado (propuesta: 250 GPTOK divididos entre los 5, 50 cada uno) — porque ejecutar un modelo 27B cuesta más GPU.
- **El veredicto de apelación es DEFINITIVO.** No existe un tercer escalón: esto cierra el caso y el contrato ejecuta.

### REGLAS DE ORO (para no hacerse daño)

1. **Las comisiones no se pagan aparte: siempre se deducen del escrow.** Comisión del sistema: 2% (mínimo 3 USDT, máximo 15 USDT) una sola vez, en la aceptación de la oferta. Luego solo si se abren disputas: mediación gratis, primer grado mínimo 5 USDT o 3%, apelación mínimo 15 USDT o 5%.
2. **¿Se pagan las comisiones en GPTOK o USDC?** — el activo con el que se fija el precio de la oferta (lo decide el vendedor al crear la oferta).
3. **Las pruebas en vídeo son obligatorias.** Quien no las sube pierde automáticamente: los jueces deciden contra quien no prueba su versión.
4. **La apelación se abre SOLO si se impugna el primer veredicto.** Si el veredicto te sirve, no pagues la apelación.
5. **Nadie puede ver los fondos antes del veredicto.** Están en el contrato escrow, punto.

### RESUMEN DE COSTES

| Paso | Comisión (deducida del escrow) | Jueces | Modelo IA | Recompensa total |
|-----------|----------------------------|---------|------------|-------------------|
| Aceptación | 2% (mín 3 USDT, máx 15 USDT) | ninguno | — | — |
| Mediación | 0 | ninguno | 8B (solo propuesta) | — |
| Primer grado | mínimo 5 USDT o 3% | 5 | 8B | 100 GPTOK |
| Apelación | mínimo 15 USDT o 5% | 5 (distintos) | ~27B | 250 GPTOK (propuesta) |

---

## 6. MERCANCÍA DEFECTUOSA O NO CONFORME — REEMBOLSO Y ENVÍO DE DEVOLUCIÓN

Si el veredicto establece que el comprador tenía razón al impugnar (mercancía defectuosa/no conforme):

- **El VENDEDOR pierde el caso y paga directamente el mensajero de devolución** (no hace adelantar nada al comprador).
- El vendedor elige cómo organizar la devolución: **manda al mensajero a recoger al comprador** o **pide al comprador que entregue el paquete en la oficina del mensajero**.
- Cuando la mercancía vuelve al vendedor, **el comprador recupera su dinero del escrow**.
- **El vendedor también puede decidir NO recibir la mercancía devuelta**: en ese caso declara "renuncio a la mercancía" y **el comprador recupera inmediatamente su dinero** del escrow, quedándose la mercancía.

---

## 7. REFERIDOS (PRESENTA UN AMIGO, GANA)

- **Presentas a un nuevo usuario** (enlace con tu código de referido).
- **Ganas 100 GPTOK cuando el invitado completa su PRIMERA transacción.**
- **Luego ganas el 5% en las siguientes 25 transacciones de ese invitado.**
- Reglas anti-fraude: un solo referente por invitado, sin autorreferidos.

---

## 8. BUG BOUNTY

Quien encuentre una vulnerabilidad en los contratos **antes del lanzamiento mainnet** recibe una recompensa en GPTOK:

| Severidad | Recompensa       |
|----------|------------------|
| Crítica  | 100.000 GPTOK |
| Alta     | 25.000 GPTOK   |
| Media    | 10.000 GPTOK    |
| Baja     | 1.000 GPTOK     |

Segnalazioni / Reports: **gptok-mail@proton.me** | Telegram: https://t.me/GPTOK_official

Las recompensas se pagan **solo después del lanzamiento mainnet**. Página pública: BUG_BOUNTY.html (ya en línea).

---

## 9. EL TOKEN GPTOK

- **Suministro máximo: 100.000.000 GPTOK** (100 millones). Precio de referencia en el lanzamiento: 0,10 USDT → capitalización 10 millones de USDT.
- **Destino de las comisiones (opción C — mixta):** el 50% de las comisiones (en GPTOK, tras conversión desde USDT) se **QUEMA** (aumenta la escasez → el token vale más); el 50% va a la **TESORERÍA del proyecto** (desarrollo, marketing, liquidez).
- **Fundador: 15% del suministro (15.000.000 GPTOK), con VESTING obligatorio escrito en el contrato**: el wallet del fundador puede desbloquear y vender **como máximo el 5% del suministro al año** (5.000.000 GPTOK/año, desbloqueados por el contrato on-chain, no por el fundador). El contrato PROHÍBE el resto: técnicamente no puede vender más. Esto hace que la tenencia del fundador sea transparente y no perseguible: sin ventas masivas, sin pump, todo público y verificable on-chain.
- GPTOK es el **token del proyecto**: sirve para **recompensas** (jueces, referidos, bounty).
- Precio de referencia en el lanzamiento: 0,10 USDT por GPTOK (valor indicativo; el precio real lo decide el mercado).
- GPTOK no es la moneda con la que el comprador paga al vendedor: en el escrow circula el activo con el que el vendedor fijó el precio de la oferta.
- GPTOK gana valor solo por **escasez y demanda**: cuanto más crece el proyecto, más GPTOK se requiere (recompensas, bounty, futura utilidad) y menos hay en circulación.

---

## 10. CANALES DE LA COMUNIDAD

- **Telegram**: grupo oficial (discusión, registro de jueces, avisos rápidos)
- **GitHub Issues**: avisos de bug bounty públicos y trazables
- **Foro/sitio**: instrucciones en varios idiomas

---

## 11. FAQ

**¿Tengo que pagar para ser juez?** No. Solo hace falta un PC con GPU y un modelo IA local (gratis).

**¿Puedo trucar el sistema votando?** Los votos de las partes no cuentan: la reputación se basa solo en hechos objetivos (veredictos confirmados/revocados en apelación).

**¿Puede el vendedor huir con el dinero?** No: el dinero está en el contrato escrow y solo sale con confirmación del comprador o por veredicto de los jueces.

**¿Puede el comprador recibir la mercancía y no pagar?** No: el dinero ya está en el escrow antes del envío.

**¿Cuánto me cuesta comprar/vender?** Una sola comisión del sistema: 2% (mínimo 3 USDT, máximo 15 USDT), deducida del escrow al aceptar la oferta. Luego ya está, salvo que se abran disputas.

**¿Cuánto me cuesta abrir una disputa?** Mínimo 5 USDT o 3% (primer grado), deducidos del escrow. Apelación: mínimo 15 USDT o 5%, siempre deducidos del escrow.

**¿Qué pasa si el vendedor no quiere la mercancía devuelta?** Declara "renuncio a la mercancía", el comprador recupera inmediatamente el dinero y se queda la mercancía.

---

## 12. NOTAS INTERNAS (NO PÚBLICAS)

- MinerRegistry: quitar de código y de Amoy (no hace falta: los validores de Polygon confirman los bloques).
- Por decidir: canal definitivo para avisos bounty (propuesta: Telegram + GitHub Issues, ambos gratis).
- Por decidir: importe exacto de la recompensa de apelación (propuesta 250 GPTOK totales).