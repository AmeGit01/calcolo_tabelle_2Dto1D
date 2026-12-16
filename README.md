# calcolo_tabelle_2Dto1D

Script in Julia che trasforma i risultati di una simulazione **BASEMENT 2D** in **tabelle
geometrico-idrauliche per sezione**, da usare come input di un modello 1D (moto vario, sezioni
tabellate).

L'idea è semplice. Nel modello 2D si fa crescere la portata a **scalini**, raggiungendo il
moto permanente a ogni scalino, e lungo l'asta si registrano le grandezze integrali su una
serie di **nodestring** (le sezioni). Ogni scalino dà, per ogni sezione, un punto
"livello → area, larghezza, …". Mettendo in fila gli scalini si ottiene, per ogni sezione, una
tabella in funzione del livello idrometrico (WSE) che il modello 1D può interpolare.

Gli script sono di due famiglie, riconoscibili dal suffisso:

- **`_BM` (BASEMENT)**: le tabelle vengono dalle grandezze integrali che BASEMENT registra sulle
  nodestring a ogni scalino. È l'approccio descritto nella maggior parte di questo README.
- **`_EN` (ENGELUND)**: le tabelle si calcolano con un metodo di Engelund modificato, partendo
  dalla geometria delle nodestring presa direttamente dalla mesh di calcolo. Due fasi: la
  ricostruzione della geometria delle sezioni (fase 1,
  [Geometria delle nodestring dalla mesh](#geometria-delle-nodestring-dalla-mesh-nodestring_mapperjl))
  e il calcolo delle tabelle con Engelund (fase 2,
  [Tabelle con Engelund](#tabelle-con-engelund-main_engelundjl)).
  La cartella [ENGELUND/](ENGELUND/) contiene lo script di Engelund originale (sezioni da punti
  `Station`/`Elevation`), usato come riferimento.

## Gli script

Gli script sono in [src/](src/) e sono indipendenti: ognuno si lancia da terminale con
`julia --project=. src/<script>.jl [<cartella>]` e scrive solo nella cartella `output/<cartella>`.
Fanno eccezione gli script della geometria delle nodestring, che non dipendono dal caso: leggono
la mesh da `input/mesh/` e scrivono in `output/nodestrings/`.

| Script | Legge | Scrive | Scopo |
|---|---|---|---|
| [main_sezioni_BM.jl](src/main_sezioni_BM.jl) | `input/<caso>` | `tabella_sezioni.csv`, `localslope_xcoord.csv`, `topologia_sezioni.csv` | calcola le tabelle delle sezioni per il modello 1D |
| [main_diversione.jl](src/main_diversione.jl) | `input/<caso>` | `output/<caso>/scala_diversione.csv`, `scala_diversione.png` e `scala_diversione_vecchio.png`, o nella cartella data come 2° argomento | scala di deflusso portata-portata della diversione Brenta nuovo / Brenta vecchio |
| [grafici.jl](src/grafici.jl) | `output/<caso>` | `grafici/` | grafici di controllo delle tabelle già calcolate |
| [W_check_BM.jl](src/W_check_BM.jl) | `output/<caso>` | `W_check/` | cerca i picchi della larghezza W che creano problemi nel modello 1D |
| [W_check_sezioni_BM.jl](src/W_check_sezioni_BM.jl) | `output/<caso>` | `W_check_sezioni/` | stesso controllo, solo sulle sezioni indicate come argomenti |
| [nodestring_mapper.jl](src/nodestring_mapper.jl) | `input/mesh/*computational-mesh.2dm` | `output/nodestrings/nodestring_piatte_<mesh>.jld2`, `nodestring_inclinate_<mesh>.jld2` | geometria delle sezioni dalla mesh scelta come argomento, per gli script `_EN` |
| [main_engelund.jl](src/main_engelund.jl) | `input/<caso>`, `output/nodestrings/nodestring_inclinate_<mesh>.jld2` (2° argomento) | `output/<caso>_EN/`: `tabella_sezioni.csv`, `localslope_xcoord.csv`, `topologia_sezioni.csv`, `avvisi.txt`, `report.md`, `grafici/` | tabelle delle sezioni con Engelund, sulla geometria inclinata; γ_den = Ks²·RH^(4/3)/g con Ks costante (30) |
| [main_engelund_Fr.jl](src/main_engelund_Fr.jl) | `input/<caso>` (con `beta` come 3° argomento anche il suo `.h5`), `output/nodestrings/nodestring_inclinate_<mesh>.jld2` (2° argomento) | `output/<caso>_EN_Fr/` (`_EN_Fr_beta/` con `beta`): `tabella_sezioni_lenta.csv`, `tabella_sezioni_veloce.csv`, `localslope_xcoord.csv`, `topologia_sezioni.csv`, `avvisi.txt`, `report.md`, `grafici/` (più `contropendenze.md` e `righe_asciutte.md` se si ferma) | come `main_engelund.jl`, ma due tabelle per sezione (corrente lenta Fr ≤ 1 / veloce Fr > 1) e pendenza del fondo iF5 su 5 sezioni |
| [test_mapper.jl](src/test_mapper.jl) | `output/nodestrings/*_<mesh>.jld2` | `output/nodestrings/test_mapper_<mesh>.svg` | controllo visivo di 10 sezioni a caso della geometria, più le sezioni divise da muri |

I primi due lavorano sui risultati 2D, gli altri due **solo sugli output già salvati**, quindi si
possono rilanciare in ogni momento senza rifare il calcolo. Comandi pronti da copiare, dalla
cartella del progetto, nell'ordine in cui vanno lanciati per il caso `Brenta_caldonazzo_borgo`:

```bash
julia --project=. src/main_sezioni_BM.jl Brenta_caldonazzo_borgo
julia --project=. src/main_diversione.jl Brenta_caldonazzo_borgo
julia --project=. src/grafici.jl Brenta_caldonazzo_borgo
julia --project=. src/W_check_BM.jl Brenta_caldonazzo_borgo
```

Tutti e quattro insieme:

```bash
for s in main_sezioni_BM main_diversione grafici W_check_BM; do julia --project=. src/$s.jl Brenta_caldonazzo_borgo || break; done
```

Per ricontrollare solo alcune sezioni, per esempio dopo averle corrette a mano:

```bash
julia --project=. src/W_check_sezioni_BM.jl Brenta_caldonazzo_borgo B13100 B32300
```

`main_diversione.jl`, `grafici.jl` e `W_check_BM.jl` hanno `Brenta_caldonazzo_borgo` come cartella predefinita e si possono lanciare
anche senza argomento; `main_sezioni_BM.jl` no (il suo caso predefinito è `S_0050_6000_q2`). Il
calcolo delle tabelle richiede alcuni minuti, gli altri script pochi secondi più la compilazione
di Julia.

Geometria delle nodestring per gli script `_EN`, una volta per ogni mesh di `input/mesh/`:

```bash
julia --project=. src/nodestring_mapper.jl 10_computational-mesh.2dm   # -> nodestring_*_10.jld2
julia --project=. src/test_mapper.jl 10                                 # -> test_mapper_10.svg
```

Tabelle con Engelund per un caso (predefinito `Brenta_completo_40`, circa un minuto con i grafici):

```bash
julia --project=. src/main_engelund.jl Brenta_completo_40 10      # 2° argomento: mesh delle nodestring
julia --project=. src/main_engelund_Fr.jl Brenta_completo_40     # due tabelle lenta / veloce
julia --project=. src/main_engelund_Fr.jl Brenta_completo_40_20h 10_20h beta   # idem, con β dal file .h5 del caso
```

---

## Indice

1. [Calcolo delle tabelle (`main_sezioni_BM.jl`)](#calcolo-delle-tabelle-main_sezioni_bmjl)
2. [Grandezze tabellate](#grandezze-tabellate)
3. [Input](#input)
4. [Output](#output)
5. [Come lanciarlo](#come-lanciarlo)
6. [Parametri di configurazione](#parametri-di-configurazione)
7. [Controlli e avvisi](#controlli-e-avvisi)
8. [Diversione Brenta nuovo / Brenta vecchio (`main_diversione.jl`)](#diversione-brenta-nuovo--brenta-vecchio-main_diversionejl)
9. [Grafici di controllo (`grafici.jl`)](#grafici-di-controllo-graficijl)
10. [Controllo della larghezza W (`W_check_BM.jl`)](#controllo-della-larghezza-w-w_check_bmjl)
11. [Controllo di W su sezioni scelte (`W_check_sezioni_BM.jl`)](#controllo-di-w-su-sezioni-scelte-w_check_sezioni_bmjl)
12. [Geometria delle nodestring dalla mesh (`nodestring_mapper.jl`)](#geometria-delle-nodestring-dalla-mesh-nodestring_mapperjl)
13. [Controllo della geometria (`test_mapper.jl`)](#controllo-della-geometria-test_mapperjl)
14. [Tabelle con Engelund (`main_engelund.jl`)](#tabelle-con-engelund-main_engelundjl)
15. [Tabelle lenta / veloce con Engelund (`main_engelund_Fr.jl`)](#tabelle-lenta--veloce-con-engelund-main_engelund_frjl)
16. [Struttura della cartella](#struttura-della-cartella)
17. [Note e limitazioni](#note-e-limitazioni)

---

## Calcolo delle tabelle (`main_sezioni_BM.jl`)

Il calcolo delle tabelle è in [src/main_sezioni_BM.jl](src/main_sezioni_BM.jl). In ordine:

1. **Controllo dei file di input.** Verifica che esistano `centerpoints.csv`, `bankpoints.csv`
   e un file per ogni sezione elencata in `centerpoints.csv` (più mesh e risultati 2D se β è
   calcolato dal 2D). Se manca qualcosa elenca tutti i file mancanti e si ferma. Fanno eccezione i
   file delle sezioni con `SaltaSezioniSenzaFile = true`: le sezioni senza file sono escluse con un
   avviso giallo che le elenca (in `Brenta_caldonazzo_borgo`, per esempio, B17700–B33800 e V00000,
   che la simulazione non ha salvato).
2. **Riconoscimento delle aste.** Le aste si ricavano dal nome delle sezioni, che è
   `<asta><numero>`: per esempio `N00050` → asta `N`, `B17650` → asta `B`, `S0400` → asta `S`.
   Ogni asta è elaborata come un **tratto indipendente**, con la sua ascissa `s_m` e le sue
   tabelle (vedi [Più aste](#più-aste)).
3. **Lettura delle sezioni** di ogni asta, ordinate da monte verso valle secondo l'ascissa
   curvilinea `s_m`. Tutte le sezioni devono avere lo stesso numero di righe (gli stessi scalini)
   e, se c'è la colonna del tempo, gli stessi istanti.
4. **Pulizia delle righe asciutte.** BASEMENT scrive 0 in tutte le colonne quando la sezione è
   asciutta. Quote di riferimento, fondo e WSE di quelle righe vengono riportate alla quota di
   riferimento della sezione.
5. **Pendenze**, per ogni sezione e per ogni scalino, dal profilo lungo l'asta allo stesso
   scalino (vedi [Pendenza dell'energia](#pendenza-dellenergia)):
   - `iWSE`, pendenza della superficie libera, solo informativa;
   - `J`, **pendenza dell'energia**, usata per Ks e jden;
   - entrambe alle differenze centrate se le due sezioni adiacenti sono bagnate, con la
     differenza unilaterale agli estremi o se una delle adiacenti è asciutta;
   - le J nulle o negative sono interpolate in WSE fra i livelli validi della stessa sezione, e
     ogni sostituzione viene segnalata.
6. **Differenza di portata ΔQ** con la sezione a monte, allo stesso scalino. Rappresenta lo
   scambio con la piana (esondazione/rientro) nel tratto fra le due sezioni.
7. **Coefficiente di quantità di moto β**: vale 1 oppure è calcolato dal campo di velocità 2D
   (vedi [β dal modello 2D](#β-dal-modello-2d)).
8. **Ricostruzione delle righe asciutte.** I primi scalini possono essere asciutti, perché il 2D
   non è stabile a portate troppo basse. La prima riga è ricostruita con tirante `h_dry`,
   portata `Q_dry` e area ricavata da Manning imponendo `Ks_dry`. Le eventuali righe successive
   sono interpolate linearmente fino al primo scalino bagnato. Il modello 1D è pensato per le
   piene, quindi a queste righe basta essere ragionevoli.
9. **Livelli monotoni.** Il modello 1D vuole WSE strettamente crescenti: le righe con livello non
   superiore al massimo dei precedenti vengono scartate e segnalate.
10. **Ultima sezione (condizione di uscita).** Per l'ultima sezione di ogni asta `J` è
   sostituita dalla pendenza media del fondo sull'intera asta. Così il moto uniforme che il modello 1D impone in
   uscita restituisce la portata degli scalini 2D. Vicino al bordo di valle del dominio 2D la
   pendenza del pelo libero è falsata dal richiamo dell'uscita.
11. **Calcolo della tabella** di ogni sezione (vedi sotto) e controlli di plausibilità.
12. **Scrittura** della tabella unica per il modello 1D, del file con la geometria longitudinale e
    di quello con la topologia (numero progressivo → nome della sezione). Con
    `CartelleSezioni = true` scrive anche una cartella per sezione con la tabella completa e i
    grafici. Con più aste e `AsteUnite = true` i tre file sono unici per tutte le aste (vedi
    [Più aste](#più-aste)).

---

## Grandezze tabellate

Ogni tabella ha **una riga per scalino di portata** (livello), con il livello crescente.
Le colonne con suffisso `_s` sono la **derivata rispetto al livello**, d(·)/dWSE, calcolata alle
differenze in avanti (l'ultima riga ripete la penultima).

| Colonna | Simbolo | Unità | Descrizione |
|---|---|---|---|
| `WSE` | η | m s.l.m. | Livello medio della superficie libera (*Mean wse*) |
| `Ω` | Ω | m² | Area bagnata (*Wetted area*) |
| `Ω_s` | dΩ/dη | m | Derivata dell'area rispetto al livello |
| `β` | β | – | Coefficiente di quantità di moto (Boussinesq) |
| `β_s` | dβ/dη | 1/m | Derivata di β |
| `W` | W | m | Larghezza bagnata (*Wetted geometric length*, contorno bagnato) |
| `W_s` | dW/dη | – | Derivata di W |
| `RH` | R_H = Ω/W | m | Raggio idraulico |
| `RH_s` | dR_H/dη | – | Derivata di R_H |
| `iWSE` | i | – | Pendenza della superficie libera (positiva se il livello scende verso valle); solo informativa |
| `J` | J | – | Pendenza dell'energia (positiva se l'energia scende verso valle), usata per Ks e jden |
| `Ks` | K_s | m^(1/3)/s | Coefficiente di Gauckler-Strickler equivalente dell'intera sezione |
| `jden` | – | m | Denominatore del termine d'attrito del modello 1D |
| `jden_s` | – | – | Derivata di `jden` |
| `ΔQ` | ΔQ | m³/s | Portata della sezione meno quella della sezione a monte (negativa se l'acqua esce dall'alveo) |
| `ΔQ_s` | – | m²/s | Derivata di ΔQ |

Formule usate:

- Ks equivalente, da Manning con la portata locale della sezione e la pendenza dell'energia:

  K_s = Q / ( Ω · R_H^(2/3) · √J )

- Denominatore dell'attrito, tale che il termine d'attrito del modello 1D sia j = u·|u| / (g·jden):

  jden = K_s² · R_H^(4/3) / g = u² / (g·J),  con u = Q/Ω

  Allo stato del 2D, quindi, il modello 1D ha come pendenza d'attrito proprio J.

- ΔQ vale 0 nella prima sezione e quando una delle due sezioni è asciutta.

### Pendenza dell'energia

Ks e jden si ricavano dalla pendenza dell'energia

J = −d/ds ( WSE + u²/2g )

e non da quella del pelo libero `iWSE`. Manning/Strickler lega l'attrito alla dissipazione di
energia, e le due pendenze coincidono solo se la velocità non cambia lungo l'asta. Dove la sezione
si allarga la corrente rallenta e il pelo libero può risalire anche se l'energia scende: lì
`iWSE` è nulla o negativa e non darebbe un Ks. Il termine cinetico usa α = 1 (velocità uniforme
sulla sezione).

J può comunque risultare nulla o negativa in pochi punti, per esempio dove la velocità è molto
non uniforme sulla sezione o dove l'acqua esce o rientra lateralmente. In quei punti Ks e jden
non sarebbero definiti, quindi J viene sostituita così:
1. interpolata linearmente in WSE fra il livello valido (bagnato, con J > 0) più vicino sotto e
   quello più vicino sopra, nella stessa sezione;
2. se c'è un solo livello valido, sotto o sopra, si prende quello;
3. se la sezione non ne ha nessuno, si usa la pendenza media del fondo dell'asta.

jden si calcola poi con la velocità del livello, quindi resta coerente con la sua portata. Ogni
sostituzione compare fra gli avvisi, con la sezione, la riga e il valore originale.

### β dal modello 2D

Se `β_dal_2D = true`, β è calcolato come nel metodo di Engelund

β = Ω / Q² · ∫ u² Y dy

ma usando le velocità del 2D al posto di quelle di moto uniforme. Le "strisce" sono i triangoli
della mesh appena **a monte** di ogni lato della nodestring. Per ciascuno si prende il tirante
Y = WSE − z_b, la portata specifica normale alla sezione q_n = **q**·**n** e la lunghezza del
lato ΔL, da cui:

Ω = Σ Y·ΔL,  Q = Σ q_n·ΔL,  β = Ω · Σ(q_n²/Y · ΔL) / Q²

Gli elementi con tirante non superiore a `MinWaterDepth` del modello 2D sono considerati
asciutti. Lo script verifica che l'area ricostruita dagli elementi coincida con quella del file
della sezione e segnala gli scalini in cui la portata degli elementi si discosta di più di
`Qrel_lim` da quella della sezione.

Con `β_dal_2D = false` si pone β = 1: mesh e risultati HDF5 non servono e non vengono letti.

---

## Input

Gli input di un caso stanno in una sottocartella di `input/`. La cartella da usare si passa
dalla riga di comando, vedi [Come lanciarlo](#come-lanciarlo).

```
input/<caso>/
├── centerpoints.csv                              # elenco delle sezioni da elaborare
├── bankpoints.csv                                # quote degli argini
├── <prefisso><nome>.csv                          # un file per sezione (output BASEMENT)
├── <qualsiasi nome>.2dm                          # mesh 2D      (solo se β_dal_2D)
└── <qualsiasi nome>results.h5                    # risultati 2D (solo se β_dal_2D)
```

I nomi dei file non vanno scritti nello script, perché vengono riconosciuti da soli:
- il **prefisso** dei file delle sezioni (es. `ns_50_scalini_`) si ricava dai file che finiscono
  con il nome di una sezione di `centerpoints.csv`, e deve essere uguale per tutte le sezioni;
- **mesh e risultati** sono l'unico file `*.2dm` e l'unico file `*results.h5` della cartella.
  Se ce ne sono zero o più di uno, lo script si ferma.

In tutti i file CSV le colonne sono cercate **per nome**, non per posizione. Il nome deve essere
esatto, maiuscole comprese. Le colonne in più, per esempio altri attributi esportati da QGIS,
vengono ignorate e l'ordine delle colonne non conta. Se manca una colonna richiesta, lo script si
ferma e stampa l'elenco delle colonne mancanti, di quelle trovate e un esempio di file valido.

### `centerpoints.csv`: elenco delle sezioni

Un punto per sezione sull'asse del canale (tipicamente esportato da QGIS). **Solo le sezioni
elencate qui vengono elaborate**, nell'ordine di `s_m` (l'ordine delle righe non conta).

| Colonna | Tipo | Descrizione |
|---|---|---|
| `fid` | intero | Identificativo GIS (non usato) |
| `nome` | testo | Nome della sezione, `<asta><numero>`, es. `S0400` o `N00050`. Deve coincidere con il nome della nodestring |
| `s_m` | reale | Ascissa curvilinea lungo l'asse della propria asta [m], crescente verso valle |
| `dist_next` | reale | Distanza dalla sezione successiva [m] (non usato) |

### `bankpoints.csv`: quote degli argini

Due punti per sezione, sulla sommità degli argini.

| Colonna | Tipo | Descrizione |
|---|---|---|
| `fid` | intero | Identificativo GIS (non usato) |
| `nome` | testo | `<nome sezione>_sx` o `<nome sezione>_dx` (sinistra/destra idrografica) |
| `s_m` | reale | Ascissa curvilinea [m] (non usata) |
| `z_dtm` | reale | Quota dell'argine dal DTM [m s.l.m.] |
| `dist_cp` | reale | Distanza dal centerpoint [m] (non usata) |

Ogni sezione di `centerpoints.csv` deve avere sia `_sx` che `_dx`.

### File delle sezioni: `<prefisso><nome>.csv`

È l'output per nodestring di BASEMENT 2D (*NodeStrg* → CSV), un file per sezione, ad esempio
`ns_50_scalini_S0400.csv`. **Ogni riga è un'uscita della simulazione**: la prima è la
condizione iniziale (tutta a zero), le successive sono gli scalini di portata a moto permanente.

Colonne usate (i nomi devono essere esattamente questi):

| Colonna | Uso |
|---|---|
| `Mean wse [m]` | livello WSE |
| `Discharge [m3/s]` | portata Q |
| `Wetted area [m2]` | area Ω; se è 0 la riga è considerata asciutta |
| `Reference elevation [m]` | quota di riferimento della sezione (talweg), letta dalla prima riga bagnata |
| `Mean bottom elevation [m]` | riparata nelle righe asciutte |
| `Wetted geometric length [m]` | larghezza/contorno bagnato W |
| `t [s]` | facoltativa; se c'è, tutte le sezioni devono avere gli stessi istanti |

Le altre colonne (volumi, trasporto solido, …) vengono ignorate.

Requisiti:
- tutte le sezioni hanno lo **stesso numero di righe** (gli stessi scalini);
- una volta bagnata, una sezione deve restare bagnata negli scalini successivi;
- una sezione deve essere bagnata almeno in una riga.

### Mesh `.2dm` e risultati `.h5` (solo con `β_dal_2D = true`)

Per `main_sezioni_BM.jl` mesh e risultati vanno nella cartella del caso, insieme. La mesh usata
dagli script `_EN` sta invece in `input/mesh/` (vedi
[Geometria delle nodestring dalla mesh](#geometria-delle-nodestring-dalla-mesh-nodestring_mapperjl)).

- **Mesh** in formato SMS 2dm: nodi `ND`, triangoli `E3T` numerati in ordine e nodestring
  `NS n1 n2 … -nk nome`. Ogni sezione di `centerpoints.csv` deve essere una nodestring con lo
  stesso nome.
- **Risultati** HDF5 di BASEMENT 3.x, con i gruppi:
  - `CellsAll/Topology`, `CellsAll/BottomEl`: devono corrispondere alla mesh;
  - `Parameters/MinWaterDepth`;
  - `.config/model`: da qui si legge l'`upstream_direction` di ogni nodestring;
  - `NodeStrg/StrNames`, `RESULTS/NodeStrg/StateVar/*`: usati per verificare che i CSV delle
    sezioni corrispondano alle uscite del file;
  - `RESULTS/CellsAll/HydState/*`: livello, q_x, q_y per cella.

  Il numero di uscite deve essere uguale al numero di righe dei CSV delle sezioni.

### Casi presenti in `input/`

| Cartella | Sezioni | Scalini | Note |
|---|---|---|---|
| `Brenta_caldonazzo_borgo` | 738 in `centerpoints.csv` su due aste, B (B00000–B33800) e V (V00000–V03000), ogni 50 m; **414 con risultati** (B00000–B17650, V00050–V03000), prefisso `scalini_` | 21 + riga iniziale | caso attuale; contiene la diversione Brenta nuovo / Brenta vecchio; niente mesh/`.h5` |
| `S_0050_6000_q2` | 120, ogni 50 m (S0050–S6000), prefisso `ns_50_scalini_` | 52 + riga iniziale, scalini di ~2 m³/s | caso predefinito di `main_sezioni_BM.jl`; c'è la mesh ma non il `.h5` (serve solo con β dal 2D) |
| `Brenta_completo_20` | 738 su due aste, B (677, B00000–B33800) e V (61, V00000–V03000), ogni 50 m, prefisso `scalini_` | 21 + riga iniziale | niente mesh/`.h5` |
| `Brenta_completo_40` | stesse 738 sezioni, prefisso `scalini_40_` | 41 + riga iniziale | niente mesh/`.h5`; i risultati sono in `BM_results/inputs/scalini_40_results.h5` |
| `mesh` | – | – | non è un caso: contiene la mesh di calcolo `10_computational-mesh.2dm` del Brenta completo (738 nodestring di sezione), letta da `nodestring_mapper.jl` |
| `Brenta_minimum` | 735 su tre aste: N (321), V (60), B (354), ogni ~50 m (prefisso `minimum_scalini_`) | 21 + riga iniziale | niente mesh/`.h5` |

I file delle sezioni di `Brenta_caldonazzo_borgo` sono estratti da
`BM_results/inputs/scalini_results.h5` con lo script Python `BM_results/py_src/BMv41nsalldata.py`.

### Più aste

Se i nomi delle sezioni hanno prefissi diversi (es. `N00050`, `V00050`, `B00000`), ogni prefisso è
un'asta e viene elaborata **indipendentemente** dalle altre:
- ha la sua ascissa `s_m`, misurata lungo la propria asta, che può ripartire da 0;
- le pendenze, ΔQ e la condizione di uscita si calcolano solo con le sezioni della stessa asta;
- la prima sezione di ogni asta ha ΔQ = 0 e l'ultima è trattata come sezione di uscita.

Come vengono scritti i risultati dipende da `AsteUnite`:
- `true` (predefinito): **un solo** `tabella_sezioni.csv`, `localslope_xcoord.csv` e
  `topologia_sezioni.csv` per tutte le aste, con le aste una dopo l'altra in ordine alfabetico
  (B prima di V) e il numero progressivo che continua da un'asta all'altra. In
  `Brenta_caldonazzo_borgo`: B = sezioni 1–354, V = sezioni 355–414. `x_coord_[m]` riparte invece
  dall'inizio di ogni asta, e `topologia_sezioni.csv` dice a quale asta appartiene ogni numero;
- `false`: una sottocartella per asta, `output/<caso>/<asta>/`, con il numero progressivo che
  riparte da 1 in ogni asta.

Lo script non sa come le aste sono collegate fra loro (confluenze, diramazioni): i collegamenti
vanno gestiti nel modello 1D. Un'asta deve avere almeno due sezioni.

---

## Output

Gli output vanno in `output/<caso>/` (cartella `OutputFolder`; con β dal 2D il nome ha il
suffisso `_beta`). Contenuto completo, con i file di tutti gli script:

```
output/<caso>/
├── tabella_sezioni.csv        # main_sezioni_BM.jl: tabella unica per il modello 1D
├── localslope_xcoord.csv      # main_sezioni_BM.jl: geometria longitudinale
├── topologia_sezioni.csv      # main_sezioni_BM.jl: numero progressivo → nome e asta della sezione
├── scala_diversione.csv       # main_diversione.jl
├── scala_diversione.png       # main_diversione.jl (grafico della scala)
├── scala_diversione_vecchio.png # main_diversione.jl (Q vecchio / Q monte, Q monte ≤ 150 m³/s)
├── grafici/                   # grafici.jl
├── W_check/                   # W_check_BM.jl
├── W_check_sezioni/           # W_check_sezioni_BM.jl
└── <nome sezione>/            # main_sezioni_BM.jl, solo con CartelleSezioni = true
    ├── tabella.csv            # tabella completa della sezione
    ├── area_bagnata.svg
    ├── larghezza_bagnata.svg
    ├── raggio.idraulico.svg
    ├── pendenza_wse.svg
    ├── pendenza_energia.svg
    ├── ks.svg
    ├── jden.svg
    └── beta.svg               # solo con β_dal_2D = true
```

Con più aste e `AsteUnite = false` i file di `main_sezioni_BM.jl` stanno invece in
`output/<caso>/<asta>/` (vedi [Più aste](#più-aste)). Gli altri script leggono solo la struttura
con le aste unite.

### `tabella_sezioni.csv`: input del modello 1D

Tutte le sezioni impilate, da monte verso valle, nel formato letto da `READ_VALUES!` del
modello 1D:

```
sezione,WSE,Ω,Ω_s,β,β_s,jden,jden_s,W,W_s,RH,RH_s,ΔQ,ΔQ_s
1,430.4703...,...
1,430.7386...,...
...
120,...
```

- `sezione` è il numero progressivo (1 = più a monte), non il nome;
- il modello legge **solo le prime 12 colonne**, in questo ordine fisso;
- `ΔQ` e `ΔQ_s` (colonne 13–14) per ora non sono usate dal modello;
- `iWSE`, `J` e `Ks` non compaiono qui: sono nelle tabelle delle singole sezioni.

### `localslope_xcoord.csv`: geometria longitudinale

Una riga per sezione:

| Colonna | Descrizione |
|---|---|
| `section` | numero progressivo, come in `tabella_sezioni.csv` |
| `local_slope` | pendenza locale del fondo, **negativa se il fondo scende verso valle** (differenze centrate sul talweg). Nell'ultima sezione è la pendenza media dell'intera asta |
| `x_coord_[m]` | ascissa curvilinea `s_m` |
| `talweg_[m]` | quota di riferimento della sezione (`Reference elevation`) |
| `argine_dx_[m]`, `argine_sx_[m]` | quote degli argini da `bankpoints.csv` |

### `topologia_sezioni.csv`: nomi delle sezioni

Il modello 1D numera le sezioni con un intero progressivo; questo file dice a quale sezione reale
corrisponde ogni numero. Una riga per sezione:

| Colonna | Descrizione |
|---|---|
| `section` | numero progressivo, come in `tabella_sezioni.csv` e `localslope_xcoord.csv` |
| `nome` | nome della sezione, es. `B13200` |
| `asta` | asta, ricavata dal prefisso del nome (`B`, `V`, …) |
| `x_coord_[m]` | ascissa curvilinea lungo la propria asta |

### `<nome sezione>/tabella.csv` (solo con `CartelleSezioni = true`)

Tutte le colonne della [tabella delle grandezze](#grandezze-tabellate), compresi `iWSE`, `J` e `Ks`.
Tabella e grafici di una sezione vengono **riscritti solo se la tabella è cambiata** rispetto a
quella già salvata, così i file non cambiano inutilmente.

### Output a terminale

Una riga di riepilogo per sezione:

```
Sezione     n WSE             J [-]    Ks [m^(1/3)/s]             β [-]
S0050          53  0.00xxx  0.00xxx    xx.xx    xx.xx    1.000    1.000
...
```

(numero di livelli; min e max di J, Ks e β), seguita dall'elenco degli
[avvisi](#controlli-e-avvisi).

### Output presenti in `output/`

| Cartella | Origine |
|---|---|
| `Brenta_caldonazzo_borgo` | caso `Brenta_caldonazzo_borgo`, β = 1, aste unite, senza cartelle per sezione; contiene anche gli output di `main_diversione.jl`, `grafici.jl` e `W_check_BM.jl` |
| `S_50m_q2` | caso `S_0050_6000_q2`, β = 1, con una cartella per sezione |
| `Brenta_completo_20` | caso `Brenta_completo_20`, con gli output di `main_diversione.jl`, `grafici.jl`, `W_check_BM.jl` e `W_check_sezioni_BM.jl` |
| `Brenta_completo_40_BM` | caso `Brenta_completo_40` con gli script `_BM` |
| `Brenta_completo_40_EN` | caso `Brenta_completo_40` con `main_engelund.jl` |
| `Brenta_completo_40_EN_Fr` | caso `Brenta_completo_40` con `main_engelund_Fr.jl` (due tabelle lenta / veloce) |
| `nodestrings` | geometria delle nodestring, un gruppo di file per mesh: `nodestring_piatte_<mesh>.jld2`, `nodestring_inclinate_<mesh>.jld2`, `test_mapper_<mesh>.svg` |

---

## Come lanciarlo

Serve **Julia ≥ 1.12** (il `Manifest.toml` è generato con Julia 1.12.6). Le dipendenze sono in
[Project.toml](Project.toml): CSV, DataFrames, HDF5, JLD2, Plots, Printf, Infiltrator.

La prima volta, dalla cartella del progetto:

```bash
julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

Comando pronto da copiare per il caso attuale:

```bash
julia --project=. src/main_sezioni_BM.jl Brenta_caldonazzo_borgo
```

In generale il caso si sceglie dalla riga di comando, senza modificare lo script:

```bash
julia --project=. src/main_sezioni_BM.jl <cartella di input> [<cartella di output>]
```

| Argomento | Significato |
|---|---|
| `<cartella di input>` | sottocartella di `input/`. Va bene sia `Brenta_caldonazzo_borgo` sia `input/Brenta_caldonazzo_borgo/`, che si ottiene con il completamento automatico del terminale |
| `<cartella di output>` | facoltativo: sottocartella di `output/`. Se manca, ha lo stesso nome della cartella di input |

Esempi:

```bash
julia --project=. src/main_sezioni_BM.jl Brenta_caldonazzo_borgo     # → output/Brenta_caldonazzo_borgo
julia --project=. src/main_sezioni_BM.jl Brenta_minimum              # → output/Brenta_minimum
julia --project=. src/main_sezioni_BM.jl S_0050_6000_q2 S_50m_q2     # → output/S_50m_q2
julia --project=. src/main_sezioni_BM.jl                             # caso predefinito: S_0050_6000_q2 → output/S_50m_q2
julia --project=. src/main_sezioni_BM.jl --help                      # uso e cartelle disponibili in input/
```

All'avvio lo script stampa la cartella di input, il prefisso dei file delle sezioni che ha
riconosciuto e la cartella di output. Se la cartella di input non esiste, si ferma ed elenca
quelle disponibili.

I percorsi sono risolti rispetto alla posizione dello script, quindi la cartella di lavoro non
conta. Anche `--project=.` è facoltativo: se manca, lo script attiva da solo l'ambiente Julia
del progetto. Le dipendenze vanno comunque installate una volta con `Pkg.instantiate()`.

In alternativa, dal REPL (utile per avere i grafici a schermo). Il caso si sceglie riempiendo
`ARGS` prima di `include`:

```julia
julia> ]activate .
julia> append!(empty!(ARGS), ["Brenta_caldonazzo_borgo"])   # facoltativo: senza, caso predefinito
julia> include("src/main_sezioni_BM.jl")                      # esegue già main(; dosave=true)
julia> tabelle, tabella_unica, geometria = main(; doplot=true)   # rilancia mostrando i grafici
```

Per cambiare caso dal REPL bisogna riavviare Julia: la cartella viene fissata al primo `include`.

`main` accetta:

| Argomento | Default | Effetto |
|---|---|---|
| `dosave` | `false` | scrive tabelle, geometria e grafici su disco |
| `doplot` | `false` | mostra i grafici di ogni sezione |

e restituisce `(tabelle, tabella_unica, geometria)`: un `Dict` nome → `DataFrame` per sezione,
la tabella unica e la tabella della geometria. Con più aste restituisce invece un `Dict`
asta → `(tabelle, tabella_unica, geometria)`.

> L'ultima riga di `main_sezioni_BM.jl` è `main(; dosave=true)`: con `include` o lanciandolo da terminale,
> l'elaborazione parte subito e **salva**.

Con `β_dal_2D = true` viene letto anche il file HDF5 (~130 MB per `q2`): il calcolo è più lento
e richiede più memoria.

---

## Parametri di configurazione

Sono le costanti in testa a [src/main_sezioni_BM.jl](src/main_sezioni_BM.jl). Il caso da elaborare **non** si cambia
qui ma dalla riga di comando (vedi [Come lanciarlo](#come-lanciarlo)).

| Costante | Significato |
|---|---|
| `InputDefault`, `OutputDefault` | caso elaborato quando si lancia lo script senza argomenti |
| `β_dal_2D` | `true`: β dal campo di velocità 2D; `false`: β = 1 |
| `CartelleSezioni` | `true`: scrive anche una cartella per sezione con tabella completa e grafici `.svg`; `false` (predefinito): solo i file riassuntivi, utile con centinaia di sezioni |
| `AsteUnite` | con più aste, `true` (predefinito): un unico file per tutte le aste; `false`: una sottocartella per asta (vedi [Più aste](#più-aste)) |
| `SaltaSezioniSenzaFile` | `true` (predefinito): le sezioni di `centerpoints.csv` senza file dei risultati sono escluse con un avviso; `false`: l'elaborazione si ferma. Le sezioni escluse devono stare in testa o in coda a un'asta, non in mezzo: lì le pendenze verrebbero calcolate su una distanza più lunga |
| `OutputFolder` | `output/<cartella di output>` con β = 1, `output/<cartella di output>_beta` con β dal 2D, così i due casi non si sovrascrivono |
| `Format` | estensione dei file tabellari (`.csv`) |
| `g` | accelerazione di gravità [m/s²] |
| `J_lim_rel` | intervallo di plausibilità di `J`, in multipli della pendenza media del fondo dell'asta (0,25–2,5), usato **solo** per gli avvisi |
| `Ks_lim`, `β_lim` | intervalli di plausibilità di Ks e β, usati **solo** per gli avvisi |
| `Qrel_lim` | scarto relativo massimo tollerato tra la portata degli elementi e quella della sezione (calcolo di β) |
| `h_dry`, `Q_dry`, `Ks_dry` | tirante, portata e Ks usati per ricostruire la prima riga asciutta |

Di norma si usa **β = 1** (`β_dal_2D = false`): con β dal 2D i risultati del modello 1D cambiano
poco. Il calcolo di β resta disponibile per confronto e scrive in una cartella separata.

---

## Controlli e avvisi

Gli **errori** fermano l'elaborazione con un messaggio che indica il file e cosa correggere:
- cartella o file di input mancanti, colonne mancanti nei CSV;
- in `centerpoints.csv`: nomi ripetuti, nomi che non finiscono con un numero, valori mancanti,
  ascisse ripetute nella stessa asta, aste con una sola sezione;
- punti `_sx`/`_dx` mancanti in `bankpoints.csv`;
- sezioni con numero di righe o istanti diversi;
- sezioni sempre asciutte, o asciutte dopo il primo scalino bagnato;
- sezioni senza nessuna pendenza dell'energia positiva in un'asta con fondo non discendente;
- (con β dal 2D) mesh e risultati che non corrispondono, nodestring mancanti, CSV delle sezioni
  diversi dalle uscite dell'HDF5, area degli elementi diversa da quella della sezione.

Gli **avvisi** non modificano i dati: sono stampati in fondo, con il loro numero
(`Controlli: N valori fuori dai limiti`):
- portata non crescente con gli scalini (normale dove c'è esondazione a monte);
- `J`, `Ks` o `β` fuori dagli intervalli di plausibilità;
- talweg che sale da monte a valle (probabile `s_m` orientata al contrario);
- pendenze dell'energia non positive sostituite (interpolate);
- righe scartate perché il livello non cresce;
- (con β dal 2D) portata degli elementi lontana da quella della sezione.

Molti avvisi sono attesi: per esempio i Ks bassi ai primi scalini o le pendenze elevate vicino
all'uscita del dominio 2D. Vanno letti, non per forza eliminati.

---

## Diversione Brenta nuovo / Brenta vecchio (`main_diversione.jl`)

Il Brenta è a canale singolo fino alla sezione `B13200`, dove si divide nel **Brenta nuovo**
(`B13250`, canale principale) e nel **Brenta vecchio** (`V00000`, imbocco dell'asta V; nel vecchio caso
`Brenta_caldonazzo_borgo` `V00000` non è stata salvata e lo script lì si ferma). Nel modello 1D le due aste sono risolte in modo
indipendente: il Brenta nuovo ha una portata uscente verso il Brenta vecchio, che va imposta come
funzione della portata in arrivo da monte. [src/main_diversione.jl](src/main_diversione.jl)
ricava questa funzione dalla simulazione a scalini.

Comando pronto da copiare:

```bash
julia --project=. src/main_diversione.jl Brenta_caldonazzo_borgo
```

Forma generale:

```bash
julia --project=. src/main_diversione.jl [<cartella di input> [<cartella di output>]]   # predefinita: Brenta_caldonazzo_borgo
julia --project=. src/main_diversione.jl Brenta_completo_40 Brenta_completo_40_EN    # input e output con nomi diversi
```

Il primo argomento è una sottocartella di `input/`. Il secondo, facoltativo, è la sottocartella di
`output/` in cui scrivere `scala_diversione.csv` (un percorso come `output/Brenta_completo_40_EN/`
viene ridotto al nome; la cartella viene creata se non c'è). Se manca, l'output va nella
sottocartella di `output/` con lo stesso nome di quella di input, come prima. Come gli altri script, attiva da solo l'ambiente del progetto.

### Come funziona

1. Legge la colonna `Discharge [m3/s]` dei file delle tre sezioni (`*<nome>.csv` nella cartella di
   input; il prefisso non conta, ma il file deve essere uno solo). Ogni riga è un salvataggio della
   simulazione, quindi le tre sezioni devono avere lo stesso numero di righe.
2. **Bilancio**: per ogni salvataggio calcola `Q_monte − Q_nuovo − Q_vecchio` e avvisa se supera
   `Bilancio_lim` (2 %) di `Q_monte`. Uno scarto piccolo e positivo alle portate alte è atteso:
   parte dell'acqua passa fuori dalle nodestring (in golena) fra `B13200` e la biforcazione.
3. **Monotonia**: la scala deve avere `Q_monte` crescente, quindi i salvataggi in cui `Q_monte` non
   supera il massimo dei precedenti sono scartati con un avviso.
4. Calcola la frazione `Q_vecchio / Q_monte` (0 quando `Q_monte` = 0), stampa la tabella a terminale
   seguita dagli avvisi e scrive `output/<cartella>/scala_diversione.csv`.
5. **Grafico** `output/<cartella>/scala_diversione.png`, accanto al CSV, con quattro riquadri:
   - Q Brenta vecchio e Q Brenta nuovo in funzione di Q monte, con la loro somma (tratteggiata) e
     Q monte stessa per confronto;
   - quota verso il Brenta vecchio [%] in funzione di Q monte;
   - residuo del bilancio in funzione di Q monte, con la fascia ±`Bilancio_lim` · Q monte;
   - le tre portate per salvataggio, con i salvataggi scartati (Q monte non crescente) cerchiati.

   e il grafico `scala_diversione_vecchio.png`: la frazione `Q_brenta_vecchio / Q_monte` [-] in
   funzione di Q monte, senza legenda, per Q monte fino a `Qmax_vecchio` = 150 m³/s (costante in
   testa allo script; il salvataggio con Q monte = 0 è escluso).

### `scala_diversione.csv`

| Colonna | Significato |
|---|---|
| `salvataggio` | riga dei file delle sezioni (1 = istante iniziale, asciutto) |
| `Q_monte_[m3/s]` | portata in arrivo da monte, a `B13200` |
| `Q_brenta_vecchio_[m3/s]` | portata verso il Brenta vecchio, a `V00000` |
| `Q_brenta_nuovo_[m3/s]` | portata nel Brenta nuovo, a `B13250` (solo controllo) |
| `frazione_brenta_vecchio_[-]` | `Q_brenta_vecchio / Q_monte` |
| `residuo_bilancio_[m3/s]` | `Q_monte − Q_nuovo − Q_vecchio` |

La scala da usare nel modello 1D è la coppia `Q_monte_[m3/s]` → `Q_brenta_vecchio_[m3/s]`,
interpolata linearmente. Con `Brenta_caldonazzo_borgo` ha 22 punti, da 0 a 211 m³/s: la quota verso
il Brenta vecchio scende da circa il 19 % a 2 m³/s all'8 % a 211 m³/s (16,6 m³/s); il bilancio chiude
entro 1,5 m³/s (0,7 %). Il grafico è in `scala_diversione.png`, accanto al CSV; `grafici.jl` ne
disegna anche una versione a tre riquadri in `grafici/scala_diversione.png` (vedi
[Grafici di controllo](#grafici-di-controllo-graficijl)).

### Report (`docs/`)

[docs/report_diversione.tex](docs/report_diversione.tex) è un primo report LaTeX sulla scala della
diversione, ricavata dal caso `Brenta_completo_40`. Contiene la simulazione BASEMENT, le sezioni,
il metodo, i risultati e il confronto con la curva del Servizio Bacini Montani
(y = 0.0913·x^0.1233, fra 50 e 140 m³/s) e con la simulazione a scalini di 20 h. Le figure e la
tabella si rigenerano con

```bash
julia --project=. docs/genera_figure_diversione.jl
```

che scrive in `docs/figures/` ogni figura in PDF (per il .tex) e in SVG (per presentazioni), più
`scala_diversione_40.csv` e `tabella_scala.tex`. Per compilare: `cd docs && pdflatex
report_diversione.tex`, due volte.

### Parametri

Costanti in testa allo script:

| Costante | Valore | Significato |
|---|---|---|
| `InputDefault` | `Brenta_caldonazzo_borgo` | cartella usata senza argomenti |
| `SezMonte` | `B13200` | ultima sezione a canale singolo, a monte della biforcazione |
| `SezNuovo` | `B13250` | prima sezione del Brenta nuovo, usata solo per il bilancio |
| `SezVecchio` | `V00000` | prima sezione del Brenta vecchio (imbocco); nel caso `Brenta_caldonazzo_borgo` non c'è, lì serviva `V00050` |
| `Bilancio_lim` | 0,02 | scarto massimo del bilancio, relativo a `Q_monte`, oltre il quale si avvisa |

---

## Grafici di controllo (`grafici.jl`)

[src/grafici.jl](src/grafici.jl) disegna la situazione del caso e aiuta a trovare le sezioni in cui
le tabelle hanno problemi. Legge **solo** i file già salvati in `output/<cartella>`:
`localslope_xcoord.csv` e `tabella_sezioni.csv` (obbligatori), `topologia_sezioni.csv` (se manca, le
sezioni sono indicate con il numero e trattate come un'asta sola) e `scala_diversione.csv` (se manca,
il grafico della diversione è saltato). Salva i PNG in `output/<cartella>/grafici/`, sovrascrivendo
quelli già presenti.

Comando pronto da copiare:

```bash
julia --project=. src/grafici.jl Brenta_caldonazzo_borgo
```

Forma generale:

```bash
julia --project=. src/grafici.jl [<cartella di output>]   # predefinita: Brenta_caldonazzo_borgo
```

L'argomento è una sottocartella di `output/`. I grafici sono solo salvati, non mostrati a schermo
(GR senza finestra), quindi lo script gira anche senza interfaccia grafica.

### Grafici prodotti

| File | Contenuto | A cosa serve |
|---|---|---|
| `profilo_<asta>.png` | talweg (con il fondo campito), argine dx e sx e livello massimo in tabella lungo l'asta; linea verticale alla diversione. In arancione le sezioni in cui il livello massimo supera l'argine più basso | vedere dove le tabelle arrivano oltre l'alveo inciso, cioè dove il 2D esonda |
| `pendenza_<asta>.png` | pendenza locale del fondo (`local_slope`, in ‰; negativa se il fondo scende verso valle) con le contropendenze (> 0) in arancione | trovare contropendenze e salti del talweg |
| `controlli_<asta>.png` | cinque pannelli lungo l'asta: tirante massimo in tabella e altezza dell'argine più basso sul talweg; W al livello massimo; jden massimo (scala log); ΔQ massimo e minimo; punteggio di anomalia | individuare a colpo d'occhio le sezioni fuori dall'andamento delle vicine |
| `mappa_jden.png` | log₁₀(jden) su una mappa sezione (ascissa) × riga della tabella (ordinata, livello crescente); linea bianca fra un'asta e l'altra | vedere dove jden salta, per sezione e per livello |
| `mappa_DQ.png` | ΔQ sulla stessa mappa, scala divergente limitata al 99° percentile di \|ΔQ\| (blu: la portata aumenta rispetto alla sezione a monte, rosso: diminuisce) | localizzare esondazioni e rientri |
| `scala_diversione.png` | Q Brenta vecchio e Q Brenta nuovo in funzione di Q monte; quota verso il Brenta vecchio in %; residuo del bilancio | controllare la scala di `main_diversione.jl` |
| `sezioni/<nome>.png` | per una sezione, sei pannelli in funzione del livello: Ω, W, RH, jden (log), ΔQ e Ω_s, quest'ultima confrontata con la differenza finita ΔΩ/ΔWSE; righe orizzontali a quota talweg e argini | esaminare le sezioni sospette |
| `sezioni_selezionate.csv` | sezioni con grafico dedicato, motivo della scelta e indicatori di anomalia | sapere perché una sezione è stata scelta |

Le sezioni con grafico dedicato sono la prima e l'ultima di ogni asta, quelle della diversione
(`SezioniDiversione`) e le `NSezioniAnomale` con il punteggio di anomalia più alto. La cartella
`sezioni/` non viene svuotata: se cambia la scelta, i grafici delle sezioni non più selezionate
restano.

### Punteggio di anomalia

Serve solo a scegliere quali sezioni guardare, non è una verifica. Per ogni sezione è la somma di:

| Indicatore (colonna di `sezioni_selezionate.csv`) | Peso nel punteggio |
|---|---|
| `geometria`: righe in cui Ω o W calano al crescere del livello, o Ω_s o W_s sono negative | 1 per riga |
| `salto_RH`: righe in cui RH cala di oltre il 20 % rispetto alla riga precedente | 0,5 per riga |
| `jden_rel`: jden massimo della sezione diviso per la mediana dei jden massimi dell'asta | 2 · log₁₀, solo se > 1 |
| `err_Ωs`: massimo scarto relativo fra Ω_s e la differenza finita ΔΩ/ΔWSE | fino a 5 |
| `ΔQ_max`: \|ΔQ\| massimo [m³/s] | 1 ogni 10 m³/s |
| `righe`: righe in meno rispetto alla sezione con più righe | 0,5 per riga |

I pesi sono nella funzione `anomalie()`. Il punteggio è stampato a terminale per le sezioni più
anomale.

### Parametri

| Costante | Valore | Significato |
|---|---|---|
| `OutputDefault` | `Brenta_caldonazzo_borgo` | cartella usata senza argomenti |
| `SezioniDiversione` | `["B13200", "B13250", "V00050"]` | sezioni della diversione, sempre disegnate e segnate sul profilo; vettore vuoto se non c'è diversione |
| `NSezioniAnomale` | 12 | quante sezioni più anomale disegnare |

Le funzioni di `grafici.jl` (lettura degli output, `plot_sezione`, …) sono riusate da `W_check_BM.jl`,
che include il file: per questo `main()` parte solo quando `grafici.jl` è lanciato direttamente.

---

## Controllo della larghezza W (`W_check_BM.jl`)

Nel modello 1D la larghezza W e la sua derivata W_s sono interpolate in funzione del livello. Se in
una sezione W sale e poi torna indietro in pochi centimetri di livello, W_s diventa enorme e cambia
segno, e il modello 1D ne risente. Per esempio in `B13100` W passa da 10,82 a 12,82 m e torna a
10,82 m in 5 cm di livello, con W_s = −368. [src/W_check_BM.jl](src/W_check_BM.jl) cerca questi casi in
tutte le sezioni.

Comando pronto da copiare:

```bash
julia --project=. src/W_check_BM.jl Brenta_caldonazzo_borgo
```

Forma generale:

```bash
julia --project=. src/W_check_BM.jl [<cartella di output>]   # predefinita: Brenta_caldonazzo_borgo
```

Come `grafici.jl`, legge solo gli output già salvati in `output/<cartella>` (lo include e ne usa le
funzioni) e non modifica le tabelle.

### Come funziona

Per ogni sezione scorre le righe della tabella per livello crescente e considera ogni **calo di W**
fra una riga e la successiva più grande della tolleranza max(`TolAbs`, `TolRel` · W). Ogni calo
diventa un evento, classificato così:

| Tipo | Quando | Righe anomale |
|---|---|---|
| **picco** | prima del calo W era salita da un valore non superiore (entro la tolleranza) a quello dopo il calo | le righe del picco |
| **buco** | non è un picco, e più in alto W risale almeno al valore prima del calo | le righe del buco |
| **calo** | non è né un picco né un buco: W scende e non risale più | dalla riga dopo il calo a fine tabella |
| **W_s<0** | righe con W_s negativa non già comprese in un evento (calo di W entro la tolleranza) | quelle righe |

Gli aumenti di W, anche bruschi, non sono segnalati (vedi i limiti sotto).

### Output in `output/<cartella>/W_check/`

- `report_W_check.md`: riepilogo (tolleranza, numero di sezioni per tipo di evento) e, per ogni
  sezione con anomalie, una riga di descrizione per evento e il grafico della sezione. Esempio:

  > **picco** (righe 5-5): W sale da 10.82 a 12.82 m tra WSE 404.679 e 404.724 e torna a 10.82 m a
  > WSE 404.730 (spessore 0.051 m); W_s minima -368.4

- `W_check.csv`: un evento per riga, con le colonne:

  | Colonna | Significato |
  |---|---|
  | `section`, `nome`, `asta` | sezione |
  | `tipo` | `picco`, `buco`, `calo` o `W_s<0` |
  | `righe` | righe anomale della tabella della sezione, `prima-ultima` (1 = livello più basso) |
  | `WSE_da`, `WSE_a` | livelli della prima e dell'ultima riga anomala [m] |
  | `W_prima`, `W_anomala`, `W_dopo` | W prima dell'evento, valore estremo (massimo del picco, minimo del buco) e W dopo [m] |
  | `ampiezza` | \|W_anomala − W_dopo\| [m] |
  | `W_s_min` | W_s minima nelle righe dell'evento e in quelle adiacenti |
  | `descrizione` | la stessa frase del report |

- `sezioni/<nome>.png`: per ogni sezione con anomalie, lo stesso grafico di `grafici/sezioni/`,
  con le righe anomale in arancione in tutti i pannelli. La cartella è svuotata a ogni lancio, così
  contiene solo le sezioni dell'ultimo controllo.

A terminale stampa il numero di sezioni con anomalie e la tabella degli eventi.

Con `Brenta_caldonazzo_borgo` trova 5 picchi, in `B05900`, `B06950`, `B13100`, `B13250` e
`B16850`; il peggiore è `B16850`, con W_s = −2528 perché il picco si chiude in 1 mm di livello.

### Parametri e limiti

| Costante | Valore | Significato |
|---|---|---|
| `TolAbs` | 0,10 m | calo minimo di W considerato |
| `TolRel` | 0,02 | calo minimo di W relativo a W |

La cartella predefinita è quella di `grafici.jl` (`OutputDefault`). Il controllo non segnala:
- i **salti verso l'alto** di W fra due livelli molto vicini (es. `B13500`, dove W passa da 16 a 19 m
  in pochi mm): W_s diventa molto grande ma resta positiva;
- i problemi delle altre grandezze (Ω, RH, jden), che si vedono nei grafici di `grafici.jl`.

---

## Controllo di W su sezioni scelte (`W_check_sezioni_BM.jl`)

[src/W_check_sezioni_BM.jl](src/W_check_sezioni_BM.jl) fa lo stesso controllo di `W_check_BM.jl` (stessi
criteri e tolleranze, vedi sopra), ma **solo sulle sezioni passate come argomenti** invece di
cercarle da solo. Serve soprattutto a ricontrollare le sezioni corrette a mano nei file di input,
dopo aver rilanciato `main_sezioni_BM.jl`.

Comando pronto da copiare:

```bash
julia --project=. src/W_check_sezioni_BM.jl Brenta_caldonazzo_borgo B13100 B32300
```

Forma generale:

```bash
julia --project=. src/W_check_sezioni_BM.jl <cartella di output> <sezione> [<sezione> ...]
```

| Argomento | Significato |
|---|---|
| `<cartella di output>` | sottocartella di `output/` con le tabelle già calcolate; **obbligatoria** (non c'è cartella predefinita) |
| `<sezione>` | una o più sezioni, con il nome come in `topologia_sezioni.csv` (es. `B13100`); i doppioni sono ignorati |

Senza almeno una cartella e una sezione stampa l'uso e si ferma; se una sezione non esiste nella
cartella si ferma indicando quali nomi non ha trovato.

Differenze rispetto a `W_check_BM.jl`:
- report e grafico sono scritti per **tutte** le sezioni richieste, anche quelle senza anomalie
  (titolo "nessuna anomalia"), così si vede l'esito di ognuna;
- per ogni sezione il report contiene anche la **tabella di W riga per riga** (riga, WSE, W, W_s),
  con le righe anomale in grassetto, per trovare subito il valore da correggere. Le righe sono
  quelle della tabella calcolata, ordinate per livello: non coincidono con le righe del file di
  input (la prima riga del file è l'istante iniziale, e le righe asciutte sono ricostruite), ma
  il livello WSE permette di ritrovarle;
- l'output va in `output/<cartella>/W_check_sezioni/`, separata da `W_check/`, con gli stessi file
  (`report_W_check.md`, `W_check.csv`, `sezioni/<nome>.png`). La sottocartella `sezioni/` è svuotata
  a ogni lancio, quindi contiene solo le sezioni dell'ultima richiesta.

Esempio di report per una sezione con un picco:

> **B13100 (sezione 263, x = 13175 m): picco**
>
> - **picco** (righe 5-5): W sale da 10.82 a 12.82 m tra WSE 404.679 e 404.724 e torna a 10.82 m a WSE 404.730 (spessore 0.051 m); W_s minima -368.4
>
> | riga | WSE [m] | W [m] | W_s [-] |
> |---|---|---|---|
> | 4 | 404.679 | 10.821 | 44.29 |
> | **5** | **404.724** | **12.821** | **-368.43** |
> | 6 | 404.730 | 10.821 | 0.00 |

Lo script include `W_check_BM.jl` (che a sua volta include `grafici.jl`) e ne chiama la funzione
`check(; sezioni, cartella)`; per questo `W_check_BM.jl` e `grafici.jl` eseguono il proprio controllo
solo quando sono lanciati direttamente.

Flusso tipico per correggere una sezione:

```bash
julia --project=. src/W_check_BM.jl Brenta_completo                          # trova le sezioni con picchi
# ... correzione a mano dei file in input/Brenta_completo ...
julia --project=. src/main_sezioni_BM.jl Brenta_completo                     # ricalcola le tabelle
julia --project=. src/W_check_sezioni_BM.jl Brenta_completo B13100 B32300    # verifica le sezioni corrette
```

---

## Geometria delle nodestring dalla mesh (`nodestring_mapper.jl`)

Primo passo degli script `_EN`. Invece di usare le grandezze integrali calcolate da BASEMENT, la
geometria delle sezioni si ricostruisce dalla **mesh di calcolo**: ogni nodestring di sezione è
una spezzata di lati della mesh, e i triangoli lungo quei lati hanno una quota costante (il fondo
di BASEMENT è costante su ogni elemento). Lo script legge la mesh una volta sola e salva tutto in
due file JLD2, che gli script successivi leggono senza dover ripetere il calcolo.

La mesh, e quindi le sezioni, sono le stesse per tutti i casi del Brenta completo (scalini 20, 40,
…): per questo la mesh sta in `input/mesh/` e i risultati in `output/nodestrings/`, fuori dalle
cartelle dei singoli casi. Lo script va rilanciato solo se cambia la mesh.

```bash
julia --project=. src/nodestring_mapper.jl                                  # solo se in input/mesh/ c'è una sola mesh
julia --project=. src/nodestring_mapper.jl 10_computational-mesh.2dm        # -> *_10.jld2
julia --project=. src/nodestring_mapper.jl 10_20h_computational-mesh.2dm    # -> *_10_20h.jld2
julia --project=. src/nodestring_mapper.jl 10_borgo20_computational-mesh.2dm # -> *_10_borgo20.jld2 (quote sui nodi)
```

L'argomento è il nome di un file di `input/mesh/` (un percorso viene ridotto al nome). I file di
uscita prendono il nome dalla mesh: l'**etichetta** `<mesh>` è il nome del file senza
`computational-mesh.2dm` e senza il separatore finale (`10_computational-mesh.2dm` → `10`,
`10_20h_computational-mesh.2dm` → `10_20h`; se il nome non finisce così si usa il nome intero
senza `.2dm`). Si scrivono `output/nodestrings/nodestring_piatte_<mesh>.jld2` e
`nodestring_inclinate_<mesh>.jld2`: ogni mesh ha i suoi file e rielaborarne una non tocca quelli
delle altre. Mesh ed etichetta sono scritte anche nel `meta` (`"mesh"`, `"etichetta"`).

I percorsi sono relativi alla cartella del progetto, quindi lo script si può lanciare da
qualunque cartella. Con il Brenta completo (1 038 761 triangoli) impiega pochi secondi più la
compilazione di Julia.

### Input: `input/mesh/*computational-mesh.2dm`

Mesh di calcolo BASEMENT in formato SMS 2dm:

- `ND id x y z`: nodi numerati in ordine.
- `E3T id n1 n2 n3 materiale [quota]`: triangoli numerati in ordine. Elementi quadrangolari
  (`E4Q`) non sono ammessi. La **quota del fondo dell'elemento** si ricava in uno di due modi
  (`quota_elementi` nel meta dei `.jld2` dice quale):
  - mesh con quota sugli elementi (`NUM_MATERIALS_PER_ELEM 2`, es. `10_computational-mesh.2dm`):
    dopo il materiale c'è la quota dell'elemento; le quote dei nodi sono nulle e non vengono usate;
  - mesh con quota sui nodi (`NUM_MATERIALS_PER_ELEM 1`, es. `10_borgo20_computational-mesh.2dm`):
    `E3T` ha solo il materiale e la quota dell'elemento è la **media delle quote dei tre nodi**. È
    quello che fa BASEMENT: in `scalini_40_borgo20_results.h5` `CellsAll/BottomEl` coincide
    esattamente con questa media.
- `NS n1 n2 … -nk nome`: nodestring, anche su più righe; l'ultimo nodo ha il segno meno ed è
  seguito dal nome.

Sono **sezioni** solo le nodestring il cui nome è una lettera maiuscola seguita da 5 cifre
(`B00000`, `V03000`, …); le altre (condizioni al contorno, idrometri, controlli di portata) sono
ignorate. La lettera è l'asta, il numero la progressiva, che si assume crescente verso valle.

### Come funziona

1. **Lettura della mesh**: nodi, triangoli con materiale e quota, nodestring.
2. **Selezione delle sezioni** e ordinamento per asta e numero.
3. **Lati e triangoli**: ogni coppia di nodi consecutivi di una nodestring (un **tratto**) deve
   essere un lato della mesh; con un solo passaggio sui triangoli si trovano i due triangoli che
   condividono ogni tratto e tutti i triangoli che toccano ogni nodo.
4. **Monte e valle**: per ogni tratto il triangolo che sta a destra del verso di percorrenza è
   quello **di monte** (`lato = +1`), l'altro quello **di valle** (`lato = -1`).
5. **Progressiva** `s` dei nodi lungo la nodestring, da 0 al primo nodo.
6. **Controllo del verso**: la direzione verso valle, presa dal punto medio della sezione
   precedente a quello della successiva della stessa asta, deve stare a sinistra del verso di
   percorrenza. Le sezioni discordi sono segnalate (`verso_ok = false`).
7. **Scrittura** di `nodestring_piatte_<mesh>.jld2`.
8. **Sezioni inclinate** (fase 1 di Engelund) e scrittura di `nodestring_inclinate_<mesh>.jld2`.

Lo script si ferma con un errore se due nodi consecutivi non sono un lato della mesh, se un lato
ha più di due triangoli o se i due triangoli di un tratto stanno dalla stessa parte. Segnala
(senza fermarsi) i tratti di bordo con un solo triangolo, le sezioni con verso discorde e quelle
con più tratti alla quota minima. A terminale riassume, per ogni asta, numero di sezioni,
lunghezza media e numero medio di tratti.

### Convenzioni

- **Verso.** La nodestring si percorre nell'ordine del file. Nel modello BASEMENT tutte le
  nodestring di sezione hanno `upstream_direction = "right"`: percorrendole, monte sta a destra.
  Quindi il **primo nodo è in sponda sinistra** (guardando verso valle) e `s` cresce verso la
  sponda destra.
- **Triangoli di monte.** Sono quelli che BASEMENT usa per le grandezze integrali della
  nodestring, e sono quelli usati negli script `_EN`. I triangoli di valle sono salvati comunque.
- **Normale** `(nx, ny)`: unitaria, perpendicolare al tratto, rivolta verso valle.
- **Quota** `z`: quella dell'elemento, costante su tutto il triangolo.

### Sezioni divise da muri (es. `B16470` nella mesh `10_borgo20`)

Una sezione può essere spezzata in più nodestring `<nome>_1`, `<nome>_2`, … numerate da sinistra a
destra (in `10_borgo20`: `B16470_1`, `_2`, `_3`, separate da due pile larghe 2 m che la mesh lascia
fuori). Lo script le riconosce dal nome e le **riunisce in una sola sezione `<nome>`**, usata come
tutte le altre (in `centerpoints.csv` c'è infatti solo `B16470`), come se fra una parte e la
successiva ci fosse un **muro spesso `MURO_SPESSORE` = 2 m**:

- in `nodestring_piatte` i nodi delle parti sono in fila e `s` salta di 2 m fra la fine di una
  parte e l'inizio della successiva; non c'è nessun tratto a cavallo del muro e i tratti sono
  numerati di seguito. La colonna `parti` dà il numero di nodi di ogni parte (`[n]` per le sezioni
  normali);
- in `nodestring_inclinate` il fondo dell'elemento accanto al muro prosegue in piano fino alla
  faccia del muro; il muro è una coppia di tratti verticali con la sommità a **`MURO_SOPRA` = 1 m
  sopra il punto più alto della sezione**. I punti della sommità hanno `tratto = 0` ed
  `elemento = 0`.

Con `engelund()` i tratti verticali non danno area né larghezza, solo perimetro bagnato (le facce
dei muri): su `B16470` Ω, W e p della sezione unita coincidono con la somma delle tre parti più le
facce bagnate dei muri, finché il livello resta sotto la sommità (382,95 m). Lo script avvisa se la
distanza reale fra due parti differisce da 2 m di più di 0,5 m (in `B16470` è 1,99 e 2,00 m) e si
ferma se `<nome>` esiste anche intera o se le parti non sono numerate 1, 2, …

### `nodestring_piatte_<mesh>.jld2`

La geometria come la vede BASEMENT: ogni sezione è una serie di **gradini piatti**, uno per
tratto, alla quota del triangolo di monte. Contiene solo tipi base (niente strutture da
definire) e si legge con:

```julia
using JLD2
d = load("output/nodestrings/nodestring_piatte_10.jld2")
S, T = d["sezioni"], d["tratti"]
S.nome[1], S.s[1]                                     # nome e progressive dei nodi della prima sezione
monte = filter(i -> T.lato[i] == 1, S.righe[1])        # righe dei triangoli di monte della prima sezione
T.s1[monte], T.s2[monte], T.z[monte]                   # gradini: da s1 a s2 alla quota z
```

| Chiave | Tipo | Contenuto |
|---|---|---|
| `meta` | `Dict{String,Any}` | file della mesh (`mesh`, `mesh_bytes`, `mesh_mtime`), data (`creato`), numeri di nodi, elementi, sezioni e tratti, descrizione delle `convenzioni`, `avvisi` |
| `sezioni` | NamedTuple di colonne | una riga per sezione, ordinate per asta e numero |
| `tratti` | NamedTuple di colonne | una riga per ogni coppia (tratto, triangolo adiacente), ordinate per sezione, tratto e lato (prima monte poi valle) |
| `elementi` | `Dict{Int,Int}` | per ogni triangolo citato, l'indice della sua prima riga in `tratti` |

Colonne di `sezioni`:

| Colonna | Tipo | Significato |
|---|---|---|
| `nome`, `asta`, `numero` | `String`, `String`, `Int` | es. `B01250`, `B`, `1250` |
| `nodi` | `Vector{Int}` | nodi della nodestring, dalla sponda sinistra |
| `x`, `y` | `Vector{Float64}` | coordinate dei nodi [m] |
| `s` | `Vector{Float64}` | progressiva dei nodi lungo la nodestring [m], `s[1] = 0` |
| `lunghezza` | `Float64` | lunghezza della nodestring [m] |
| `righe` | `UnitRange{Int}` | righe di `tratti` della sezione |
| `n_tratti` | `Int` | numero di tratti (nodi − 1) |
| `verso_ok` | `Bool` | esito del controllo del verso |
| `elementi_nodi` | `Vector{Vector{Int}}` | per ogni nodo, tutti i triangoli che lo contengono |

Colonne di `tratti`:

| Colonna | Significato |
|---|---|
| `sezione`, `nome` | indice della sezione in `sezioni` e suo nome |
| `tratto` | k: il tratto va dal nodo k al nodo k+1 della nodestring |
| `lato` | +1 triangolo di monte (a destra), −1 di valle (a sinistra) |
| `elemento`, `materiale` | numero del triangolo nella mesh e suo materiale |
| `nodo1`, `nodo2` | nodi del tratto, nell'ordine della nodestring |
| `s1`, `s2` | progressive dei due nodi [m] |
| `x1`, `y1`, `x2`, `y2` | coordinate dei due nodi [m] |
| `L` | lunghezza del tratto [m] |
| `nx`, `ny` | normale unitaria al tratto, verso valle |
| `z` | quota del triangolo [m] |
| `area`, `xc`, `yc` | area [m²] e baricentro del triangolo |
| `nodo3`, `x3`, `y3` | vertice del triangolo opposto al tratto |
| `d3` | distanza del vertice opposto dal tratto [m] |

Con `x1, y1, x2, y2, x3, y3` si ridisegnano i triangoli, con `s1, s2, z` il profilo a gradini.

Verifica fatta sul caso `Brenta_completo_40`, confrontando i triangoli di monte con i file delle
sezioni di BASEMENT all'ultimo scalino: la `Reference elevation` coincide esattamente con la quota
minima dei triangoli di monte in tutte le 738 sezioni; area bagnata, larghezza bagnata e quota media
del fondo coincidono nella mediana (le differenze in 42 sezioni vengono dal confronto con il
livello medio della sezione invece che con quello di ogni elemento).

### `nodestring_inclinate_<mesh>.jld2`

I gradini piatti diventano una **spezzata di tratti inclinati**, che è la geometria su cui lavorerà
il metodo di Engelund modificato (fase 2). Si usano solo i triangoli di monte:

- ogni triangolo dà un punto **al centro del suo tratto** lungo la nodestring, alla quota
  dell'elemento;
- il triangolo **più basso** della sezione dà invece **due punti** alla stessa quota, a **1/4 e 3/4**
  del suo tratto, così il fondo resta piatto su metà del tratto. A parità di quota minima si prende
  il primo da sinistra (e la sezione è segnalata).

Ogni sezione ha quindi **n_tratti + 1 punti**, con `s` crescente dalla sponda sinistra. La spezzata
va dal centro del primo tratto al centro dell'ultimo: le due mezze strisce alle estremità della
nodestring restano fuori.

```julia
using JLD2
I = load("output/nodestrings/nodestring_inclinate_10.jld2", "sezioni")
I.nome[1], I.s[1], I.z[1]                              # punti (s, z) della prima sezione
```

| Chiave | Contenuto |
|---|---|
| `meta` | file della mesh e date (come sopra), `n_sezioni`, `origine`, `costruzione`, `sezioni_fondo_pari` (sezioni con più tratti alla quota minima) |
| `sezioni` | NamedTuple di colonne, una riga per sezione, nello stesso ordine di `nodestring_piatte_<mesh>.jld2` |

Colonne di `sezioni`:

| Colonna | Tipo | Significato |
|---|---|---|
| `nome`, `asta`, `numero` | `String`, `String`, `Int` | come in `nodestring_piatte` |
| `lunghezza` | `Float64` | lunghezza della nodestring [m] |
| `i_fondo`, `z_fondo` | `Int`, `Float64` | tratto più basso e sua quota [m] |
| `s`, `z` | `Vector{Float64}` | progressiva [m] e quota [m] dei punti |
| `x`, `y` | `Vector{Float64}` | coordinate dei punti, sulla nodestring [m] |
| `tratto`, `elemento` | `Vector{Int}` | tratto e triangolo da cui viene ogni punto |

---

## Controllo della geometria (`test_mapper.jl`)

Controllo visivo dei due file JLD2: sceglie **10 sezioni a caso**, diverse a ogni lancio (i nomi
sono stampati a terminale), più **sempre tutte le sezioni divise da muri** (es. `B16470` in
`10_borgo20`, con i muri in grigio in tutti e tre i riquadri), e le disegna leggendo **solo** `nodestring_piatte_<mesh>.jld2` e
`nodestring_inclinate_<mesh>.jld2` della mesh scelta. Se i due file non contengono le stesse sezioni si ferma.

```bash
julia --project=. src/test_mapper.jl 10          # etichetta o nome della mesh; senza argomento solo se ce n'è una
```

Scrive `output/nodestrings/test_mapper_<mesh>.svg`, con tre riquadri per sezione:

| Riquadro | Cosa mostra |
|---|---|
| pianta | triangoli di monte pieni (colore = quota, giallo il più alto, viola il più basso della sezione), triangoli di valle in grigio, nodestring in rosso, cerchio sul primo nodo (sponda sinistra), freccia verso valle |
| profilo | quota in funzione di `s`, a gradini: triangoli di monte in nero, di valle tratteggiati, nodi in rosso |
| inclinata | spezzata di `nodestring_inclinate` in blu sopra i gradini di monte in grigio, con i due punti del fondo in arancione |

Cosa deve risultare: triangoli di monte sempre a destra del verso di percorrenza e freccia
verso valle dalla parte opposta; nel profilo alveo al centro e sponde ai lati; spezzata che passa
per il centro di ogni gradino con il fondo piatto fra 1/4 e 3/4 del tratto più basso.

---

## Tabelle con Engelund (`main_engelund.jl`)

Fase 2 degli script `_EN`. Calcola le tabelle delle sezioni per il modello 1D con il metodo di
Engelund applicato alla **geometria inclinata** di `nodestring_inclinate_<mesh>.jld2`, usando i **livelli
(WSE) e le portate (Q) degli scalini BASEMENT** del caso. Rispetto a `main_sezioni_BM.jl` cambia
quindi da dove vengono le grandezze geometriche: non più dalle grandezze integrali di BASEMENT, ma
dalla geometria della sezione.

```bash
julia --project=. src/main_engelund.jl [<caso> [<nodestring>]]   # predefiniti Brenta_completo_40 e 10
julia --project=. src/main_engelund.jl Brenta_completo_40 10_20h   # stesso caso, geometria della mesh 10_20h
```

**Input**: da `input/<caso>/` gli stessi file di `main_sezioni_BM.jl` (`centerpoints.csv`,
`bankpoints.csv`, `<prefisso><nome>.csv`, di cui usa `Mean wse [m]`, `Discharge [m3/s]`,
`Wetted area [m2]` per riconoscere le righe asciutte e `Reference elevation [m]` per il
controllo); da `output/nodestrings/` il file `nodestring_inclinate_<mesh>.jld2` scelto con il secondo argomento:
nome del file (`nodestring_inclinate_10.jld2`), etichetta della mesh (`10`, `10_20h`) o nome della
mesh (`10_computational-mesh.2dm`); senza argomento `NodestringDefault = "10"`. Se il file non esiste
lo script si ferma ed elenca quelli disponibili. Ogni sezione di `centerpoints.csv` deve esserci nel
file scelto. Attenzione: la cartella di uscita dipende solo dal caso, quindi un secondo lancio con
un'altra mesh sovrascrive il primo.

**Output** in `output/<caso>_EN/`, con lo stesso formato e la stessa numerazione di quelli `_BM`:

| File | Contenuto |
|---|---|
| `tabella_sezioni.csv` | `sezione,WSE,Ω,Ω_s,β,β_s,γ_den,γ_den_s,W,W_s,RH,RH_s,ΔQ,ΔQ_s`: stesse colonne e stesso ordine della tabella `_BM`, con `γ_den` al posto di `jden` |
| `localslope_xcoord.csv` | come in `_BM`; il talweg è la quota minima della sezione inclinata |
| `topologia_sezioni.csv` | come in `_BM` |
| `avvisi.txt` | tutti gli avvisi (a terminale solo il riepilogo per tipo) |
| `report.md` | in Markdown, tutte le righe scartate perché il livello non cresce, sezione per sezione: scalino, livello e portata BASEMENT, variazioni rispetto allo scalino precedente e motivo, con le 3 righe precedenti e la successiva tenuta |
| `grafici/<nome>.svg` | un grafico per sezione (vedi sotto) |

### Come funziona

1. **Lettura** di geometria, sezioni e argini, con i controlli su file e colonne; le aste sono
   riconosciute dalla lettera del nome e le sezioni ordinate per `s_m`, come in `_BM`.
2. **Controllo della quota di riferimento**: la `Reference elevation` di BASEMENT deve coincidere
   con la quota più bassa della sezione (`z_fondo`), entro `tol_zref`. Se non coincide è solo un
   avviso. Su `Brenta_completo_40` coincide in tutte le 738 sezioni.
3. **Nessuna pendenza per γ_den**: con Ks costante γ_den non dipende né dalla pendenza del fondo né
   da quella del pelo libero. La pendenza locale del fondo (`local_slope`, negativa se il fondo
   scende verso valle; nell'ultima sezione la media dell'asta) serve solo per `localslope_xcoord.csv`.
4. **Geometria con Engelund**, pannello per pannello (tratto fra due punti consecutivi della
   spezzata), per ogni WSE. Su ogni pannello i tiranti agli estremi sono h = WSE − z; se un estremo
   è asciutto il pannello è tagliato dove incontra il pelo libero. Della parte bagnata (larghezza
   dy, tiranti a e b) si sommano:
   - area Ω += (a + b)/2 · dy
   - contorno bagnato p += √(dy² + (b − a)²)
   - larghezza in superficie W += dy

   e poi RH = Ω/p. Oltre gli estremi della spezzata la sezione non continua: se il livello li
   supera l'area si ferma alla loro verticale, senza contorno aggiunto (come nello script
   [ENGELUND/ENGELUND.jl](ENGELUND/ENGELUND.jl)).
5. **β = 1**, deliberatamente, senza nessun calcolo.
6. **γ_den** (l'ex `jden`, rinominato per non confonderlo con quello di `_BM`) con un **Ks di
   Gauckler-Strickler costante** (`Ks = 30` m^(1/3)/s, uguale per tutte le sezioni e tutti i livelli):

   γ_den = Ks² · RH^(4/3) / g,   cioè il termine d'attrito del modello 1D è j = u·|u| / (g·γ_den)

   γ_den dipende solo dalla geometria (RH) e non dalla portata. Dove RH diminuisce al crescere del
   livello (esondazione nelle golene) diminuisce anche γ_den, e `γ_den_s` è negativa.
   (Fino a dicembre 2026 lo script usava γ_den = Q² / (g · Ω² · |S|) con la pendenza del pelo libero
   S; quella logica è rimasta, con la pendenza del fondo, in `main_engelund_Fr.jl`.)
7. **ΔQ** con la sezione a monte allo stesso scalino, come in `_BM`.
8. **Righe asciutte** (scalini in cui BASEMENT dà area nulla): la prima ha livello `h_dry` sopra il
   fondo, le successive sono interpolate fino al primo scalino bagnato. La geometria è calcolata
   esattamente con Engelund e γ_den = Ks² · RH^(4/3) / g con lo stesso Ks costante.
9. **Livelli strettamente crescenti**: le righe con WSE non superiore ai precedenti sono scartate e
   segnalate, come in `_BM`.
10. **Derivate** `_s` rispetto al livello, alle differenze in avanti (l'ultima riga ripete la
    penultima).
11. **Scrittura** dei file e dei grafici.

### Sezioni divise da muri (es. `B16470` in `Brenta_40_10h_borgo20`)

Se per una sezione di `centerpoints.csv` non c'è `<prefisso><nome>.csv` ma ci sono
`<prefisso><nome>_1.csv`, `_2.csv`, … (una nodestring BASEMENT per ogni parte fra i muri), lo script
le riunisce **in automatico** (funzione `leggi_sezioni`, uguale in `main_engelund_Fr.jl`):

- **portata** = somma delle parti;
- **livello** e `Reference elevation` = quelli della **parte centrale** (la ((n+1)÷2)-esima: per
  `B16470` la `_2`, che contiene il fondo e porta quasi tutta la portata, 121 m³/s su 141 all'ultimo
  scalino);
- area bagnata (serve solo a decidere se la riga è bagnata) = somma delle parti, 0 dove la parte
  centrale è asciutta.

La geometria è quella della sezione unita con i muri, costruita da `nodestring_mapper.jl` (vedi
[Sezioni divise da muri](#sezioni-divise-da-muri-es-b16470-nella-mesh-10_borgo20)). La riunione è
stampata a terminale e scritta in testa ad `avvisi.txt`. Con `beta` (`main_engelund_Fr.jl`) la
portata di controllo del `.h5` è la somma delle nodestring delle parti e i punti della sommità dei
muri hanno u_n = 0. In `Brenta_40_10h_borgo20` il livello della parte centrale arriva al massimo a
382,57 m, sotto la sommità dei muri (382,95 m).

```bash
julia --project=. src/main_engelund.jl    Brenta_40_10h_borgo20 10_borgo20
julia --project=. src/main_engelund_Fr.jl Brenta_40_10h_borgo20 10_borgo20 [beta]
```

### Grafici

Un file `grafici/<nome>.svg` per sezione: la sezione inclinata con i livelli
degli scalini, poi, in funzione del WSE, Q, Ω (con l'area bagnata di BASEMENT tratteggiata per
confronto), p, W, RH, Froude Fr = Q/(Ω·√(g·Ω/W)) e γ_den, in otto riquadri (2×4). Le righe
asciutte ricostruite sono segnate da un cerchio rosso. I 738 grafici del Brenta occupano circa 330 MB; con `Grafici = false` non vengono creati.

### Parametri

Costanti in testa a [src/main_engelund.jl](src/main_engelund.jl):

| Costante | Significato |
|---|---|
| `CasoDefault` | caso elaborato senza argomenti |
| `Grafici` | `true`: scrive i grafici per sezione |
| `g` | accelerazione di gravità [m/s²] |
| `tol_zref` | scarto tollerato fra `Reference elevation` e quota minima della sezione [m] |
| `Ks` | Ks costante per γ_den = Ks²·RH^(4/3)/g (30 m^(1/3)/s) |
| `h_dry` | tirante della prima riga asciutta ricostruita [m] |

### Risultati su `Brenta_completo_40`

Confronto con `output/Brenta_completo_40_BM/` sulle righe con lo stesso livello (30 050 righe),
come quantili 5 / 25 / 50 / 75 / 95 %:

| Rapporto EN/BM | Quantili | Commento |
|---|---|---|
| Ω | 0,85 / 0,94 / 0,97 / 0,99 / 1,03 | nel 62 % delle righe il livello supera almeno un estremo della spezzata, e le due mezze strisce estreme restano fuori |
| RH | 0,70 / 0,91 / 0,99 / 1,03 / 1,12 | |

γ_den con Ks = 30 rispetto alla versione precedente con la pendenza del pelo libero (stesse 30 788
righe): rapporto 0,28 / 1,14 / 4,4 (quantili 5 / 50 / 95 %). Le altre colonne (WSE, Ω, W, RH, ΔQ) sono
identiche. Avvisi: 208 righe scartate perché il livello non cresce; 581 righe con `γ_den_s` < 0.

---

## Tabelle lenta / veloce con Engelund (`main_engelund_Fr.jl`)

Derivato dalla versione di `main_engelund.jl` con γ_den dalla pendenza (prima del passaggio a Ks costante). Per ogni sezione produce **due tabelle**, una per
la corrente lenta (Fr ≤ 1) e una per la veloce (Fr > 1). Uscite in `output/<caso>_EN_Fr/`, oppure
`output/<caso>_EN_Fr_beta/` se β è calcolato.

```bash
julia --project=. src/main_engelund_Fr.jl [<caso> [<nodestring> [beta]]]   # come main_engelund.jl
julia --project=. src/main_engelund_Fr.jl Brenta_completo_40_20h 10_20h beta  # con β dal file .h5 del caso
```

Il terzo argomento è facoltativo: vuoto (o `""`) dà β = 1 come prima; `beta` calcola β (punto 10).
Le sezioni divise da muri (es. `B16470`) sono riunite come in `main_engelund.jl` (vedi
[Sezioni divise da muri](#sezioni-divise-da-muri-es-b16470-in-brenta_40_10h_borgo20)), anche con `beta`.

**Differenze rispetto a `main_engelund.jl`**

1. **Geometria** (Ω, p, W, RH) per ogni scalino con Engelund, indipendente dal regime; Q e WSE da BASEMENT. β = 1, salvo con il terzo argomento `beta` (punto 10).
2. **Righe escluse**: le righe con Q = 0 (riga iniziale vuota di BASEMENT) sono escluse e contate (avvisi, `report.md`). Le righe con Q < 0 (deflusso inverso, Fr negativo, regime lento) sono tenute così come sono, con un solo avviso. Il bagnato si decide con Ω_Engelund(WSE BASEMENT) > 0 (la `Wetted area` di BASEMENT non si usa; nei grafici resta tratteggiata). Una riga con Q ≠ 0 e Ω = 0 non si ricostruisce: elenco in `righe_asciutte.md` e arresto.
3. **Pendenza del fondo iF5** (talweg = quota minima della sezione inclinata, negativa verso valle) su stencil centrato: `iF5(i) = (z_{i+h} − z_{i−h}) / (s_{i+h} − s_{i−h})`, `h = stencil_F5 = 2`. Agli estremi dell'asta lo stencil è ridotto ai dati disponibili (prima sezione 0:+2, seconda −1:+2, …, ultima −2:0), senza override. iF5 non dipende dallo scalino né dal WSE.
4. **Contropendenze** (iF5 ≥ 0 con ±2): con `politica_contropendenze = :allarga_stencil` (predefinita) lo stencil è allargato progressivamente (h = 3, 4, …, ridotto ai dati disponibili agli estremi dell'asta) finché iF5 < 0. Solo se neppure l'intera asta dà una pendenza negativa si usa −|pendenza media del fondo dell'asta|, segnalandolo. Lo stencil finale di ogni sezione è in `avvisi.txt` e in una sezione di `report.md` (sezione, iF5 con ±2, h finale, iF5 finale). Opzione `:stop`: non corregge, elenca le sezioni in `contropendenze.md` e si ferma.
5. **γ_den = Q² / (g Ω² (−iF5))**. `Ks_fisso = nothing` predispone il caso 2 (Ks fisso, γ_den = Ks²·RH^(4/3)/g), non implementato.
6. **Froude** Fr = Q / (Ω √(g Ω / W)); Fr ≤ 1 → tabella lenta, Fr > 1 → veloce. ΔQ = differenza con la sezione a monte allo stesso scalino, calcolata prima della divisione; è 0 nella prima sezione e se la riga di una delle due sezioni è esclusa (Q = 0); le derivate `_s` sono calcolate separatamente in ciascuna tabella, dopo ogni aggiunta di punti.
7. **Riga minima**: fondo + `h_dry` (1 cm), `Ks_dry = 35`, γ_den = Ks²·RH^(4/3)/g, Q ricostruita con Manning e iF5 (solo per Fr, che per questa riga non va controllato); presente in **entrambe** le tabelle. Le sezioni senza righe veloci compaiono comunque nella tabella veloce, con la sola riga minima.
8. **Zona di transizione**: se una tabella sta sopra l'altra (WSE minimo della superiore, riga minima esclusa, maggiore del WSE massimo dell'inferiore) resta una fascia di livelli non coperta. Il punto più basso della tabella superiore è **sempre** aggiunto come **ultima riga della inferiore** (con tutte le sue grandezze, Fr compreso anche se > 1) e le `_s` della inferiore sono ricalcolate, così la penultima riga ha la derivata che porta a quel punto. Con tabelle sovrapposte in WSE non si aggiunge nulla. Il punto aggiunto non ha colonna nel CSV; è marcato nei grafici e in `report.md`.
9. **Livello non crescente**: in ogni tabella (lenta o veloce, in ordine di scalino, riga minima in testa) una riga è tenuta solo se il suo WSE supera quello di tutte le righe tenute prima; le altre sono **scartate** da quella tabella, prima della zona di transizione (il punto aggiunto viene quindi sempre da una riga tenuta). Le righe scartate sono elencate in `avvisi.txt` (`riga SCARTATA`), in `report.md` (sezione *Righe scartate*) e nei grafici (crocette grigie). `report.md` mappa anche i casi in cui il livello non supera il massimo precedente senza cambio di regime.
10. **β (terzo argomento `beta`)**: legge l'unico file `.h5` di `input/<caso>/` (errore se manca o se ce n'è più di uno). In `RESULTS/CellsAll/HydState/<passo>` ogni cella ha WSE, q_x, q_y (portata specifica h·u, non il modulo della velocità); il passo k−1 corrisponde allo scalino k. Per ogni punto della sezione inclinata (triangolo di monte del suo tratto) la velocità ortogonale è u_n = (q_x n_x + q_y n_y) / h_cella, con n normale al tratto verso valle (da `nodestring_piatte_<mesh>.jld2`) e u_n = 0 se h_cella ≤ `MinWaterDepth`. Poi, come in `ENGELUND/ENGELUND.jl`, sui pannelli della spezzata al livello della tabella: **β = Ω ∫u_n² dA / Q_u²**, con **Q_u = ∫u_n h dy** portata ricavata dalle stesse velocità, ∫u² h dy ≈ (u_L² h_L + u_R² h_R)/2 · dy e ∫u h dy con la stessa quadratura. Normalizzando con Q_u, e non con la portata dei file, velocità e portata sono coerenti e β ≥ 1 (disuguaglianza di Cauchy-Schwarz). Riga minima: β = 1; se Q_u = 0 (celle asciutte per BASEMENT) β = 1 con avviso. Il rapporto Q_u/Q, con Q portata del file della sezione, resta come controllo: ≠ 1 indica che velocità delle celle e portata della nodestring non sono del tutto coerenti. Lo script si ferma se il numero di passi non è uguale al numero di scalini, se le quote delle celle non coincidono con la spezzata (mesh sbagliata) o se la portata delle nodestring nel `.h5` è diversa da quella dei file (simulazione diversa). Le righe con β fuori da `β_lim = (1, 2)` sono segnalate in `avvisi.txt`; `report.md` riporta i quantili di β e di Q_u/Q; i grafici hanno due riquadri in più (β e Q_u/Q).

| File | Contenuto |
|---|---|
| `tabella_sezioni_lenta.csv`, `tabella_sezioni_veloce.csv` | `sezione,WSE,Ω,Ω_s,β,β_s,γ_den,γ_den_s,W,W_s,RH,RH_s,ΔQ,ΔQ_s,Fr,Fr_s` |
| `localslope_xcoord.csv`, `topologia_sezioni.csv` | come in `main_engelund.jl` (`local_slope` invariata, ±1 sezione) |
| `avvisi.txt` | avvisi: righe Q = 0 escluse, Q negative, stencil di iF5 allargato, righe scartate perché non crescenti dentro una tabella, punti aggiunti |
| `report.md` | riepilogo, sezioni in evidenza (B02100, B13050, B29250, B25750, V00400), punti aggiunti nella zona di transizione, stencil di iF5 allargato, righe scartate, righe non crescenti senza cambio di regime, indice e tabella (scalino, WSE, Q, Fr, β, regime) per sezione |
| `contropendenze.md`, `righe_asciutte.md` | solo se lo script si ferma (`:stop`, o riga con Q ≠ 0 e Ω = 0; vedi punti 2 e 4) |
| `grafici/<nome>.svg` | 9 riquadri (3×3): sezione, Q, Ω, p, W, RH, Ks, γ_den e Fr(WSE) con la linea Fr = 1 (iF5 non è tracciata), più β e Q_u/Q se β è calcolato; crocette grigie per le righe scartate; lenta in blu, veloce in rosso; la riga minima (rombo vuoto) non è collegata agli altri punti; stella vuota per il punto aggiunto; linea grigia tratteggiata fra l'ultimo punto della lenta e il primo della veloce quando non si raccordano |

**Parametri** (in testa allo script): `stencil_F5`, `Ks_fisso`, `politica_contropendenze`, `Ks_dry = 35`, `h_dry`, `Grafici`, `Ks_lim`, `β_lim`, `tol_zref`.

**Risultati su `Brenta_completo_40`** (`output/Brenta_completo_40_EN_Fr/`): 745 righe con Q = 0 escluse; 67 righe con Q < 0 tenute. 28 sezioni (tutte nell'asta B) hanno iF5 ≥ 0 con ±2: lo stencil allargato dà iF5 < 0 con h = 3 in 24 casi, 4 in uno (B00800), 6 in B00100, 7 in B00050 e 8 in B00000 (le prime tre sezioni dell'asta, con stencil ridotto a monte); nessun fallback alla media. 169 righe con WSE non crescente dentro una tabella, scartate (100 lente, 69 veloci). Righe tenute: 26 532 lente, 3 550 veloci; 545 sezioni con la sola lenta, 5 con la sola veloce, 188 con entrambe, di cui 110 con punto aggiunto e 78 sovrapposte.

**β su `Brenta_completo_40_20h`** (mesh `10_20h`, prova): β mediana 1.04 (5 % 1.00, 95 % 1.14), mai < 1; 69 righe su 30 255 hanno β > 2, dove la portata è vicina a zero o negativa (ricircolo, ad esempio B01900). Q_u/Q mediana 1.02 (5 % 0.90, 95 % 1.15).

---

## Struttura della cartella

```
calcolo_tabelle_2Dto1D/
├── README.md
├── Project.toml          # dipendenze Julia
├── Manifest.toml         # versioni esatte (non versionato, vedi .gitignore)
├── src/
│   ├── main_sezioni_BM.jl      # tabelle delle sezioni per il modello 1D (BASEMENT)
│   ├── main_diversione.jl      # scala di deflusso della diversione Brenta nuovo / Brenta vecchio
│   ├── grafici.jl              # grafici di controllo dagli output (incluso da W_check_BM.jl)
│   ├── W_check_BM.jl           # controllo dei picchi della larghezza W (incluso da W_check_sezioni_BM.jl)
│   ├── W_check_sezioni_BM.jl   # controllo di W sulle sezioni passate come argomenti
│   ├── nodestring_mapper.jl    # geometria delle nodestring dalla mesh (per gli script _EN)
│   ├── main_engelund.jl        # tabelle delle sezioni con Engelund (_EN)
│   ├── main_engelund_Fr.jl     # come sopra, due tabelle lenta / veloce (_EN_Fr)
│   └── test_mapper.jl          # controllo visivo della geometria delle nodestring
├── input/
│   ├── mesh/                   # mesh di calcolo *computational-mesh.2dm, comune a tutti i casi
│   └── <caso>/                 # un caso per sottocartella (vedi "Input")
├── output/
│   ├── nodestrings/            # nodestring_piatte_<mesh>.jld2, nodestring_inclinate_<mesh>.jld2, test_mapper_<mesh>.svg
│   └── <caso>[_BM|_EN|_EN_Fr]/        # un caso per sottocartella (vedi "Output")
├── docs/                       # report LaTeX (report_diversione.tex), genera_figure_diversione.jl, figures/ (PDF + SVG)
├── ENGELUND/                   # script di Engelund originale con input e output di prova (riferimento)
└── BM_results/           # estrazione dei risultati BASEMENT (.h5 → CSV delle sezioni), progetto a parte
```

I file dei risultati `.h5`, sopra i 50 MB, sono gestiti con **Git LFS** (vedi
`.gitattributes`). Dopo un clone serve `git lfs pull` per scaricarli.

---

## Note e limitazioni

- **Sezioni = canale principale.** Le nodestring tagliano solo l'alveo inciso, non la piana. Con
  l'esondazione la portata cambia lungo l'asta, e lo scambio con la piana è descritto da `ΔQ`.
- **Moto permanente a scalini.** Ogni riga corrisponde a uno scalino a regime. Si assume che a
  ogni livello di una sezione corrisponda una sola portata, cioè niente isteresi.
- **Ks equivalente.** È un Ks "di sezione" che riassume l'attrito 2D in un valore 1D. Valori
  plausibili (10–50 m^(1/3)/s) indicano che l'approccio è fisicamente coerente.
- **Righe asciutte ricostruite.** Sono artificiali: vanno bene solo perché il modello 1D lavora
  a portate ben superiori (> 1 m³/s).
- **Unicode nei nomi delle colonne.** Le tabelle usano `Ω`, `β`, `ΔQ`. Chi le legge deve
  usare UTF-8.
- **Infiltrator** è una dipendenza di debug: `@infiltrate false` in fondo a `main` non ha
  effetto finché non lo si cambia in `true`.
