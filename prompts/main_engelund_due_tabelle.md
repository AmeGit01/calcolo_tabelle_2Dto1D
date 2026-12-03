# Prompt: `src/main_engelund.jl` con due tabelle (corrente lenta / corrente veloce)

## Contesto

Progetto Julia `/home/amedeo/Documents/approcio_2D_1D/calcolo_tabelle_2Dto1D`. Lo script
`src/main_engelund.jl` costruisce le tabelle delle sezioni del modello 1D dai risultati 2D di BASEMENT
(`input/<caso>/`), usando la geometria `output/nodestrings/nodestring_inclinate.jld2` e il metodo dei
pannelli di Engelund. Le uscite vanno in `output/<caso>_EN/`. Leggi prima `README.md`, la sezione
"Tabelle con Engelund (`main_engelund.jl`)", e tutto lo script attuale.

Oggi lo script produce **una** tabella per sezione e scarta le righe in cui il livello non cresce
(208 righe in 69 sezioni su `Brenta_completo_40`, elencate in `report.md`). Quelle righe sono quasi
sempre cambi di regime della corrente: il livello scende mentre la portata cresce. La nuova versione
deve invece produrre **due tabelle per sezione**, una per la corrente lenta e una per la veloce,
separate dal numero di Froude, senza scartare righe per livello non crescente.

## Cosa resta uguale

- Lettura di `nodestring_inclinate.jld2` e dei CSV BASEMENT, con Q e WSE presi da BASEMENT.
- Controllo della `Reference elevation` contro la quota minima della sezione (solo avviso).
- `engelund(s, z, η)` per Ω, p, W, con RH = Ω/p, nessuna estensione oltre gli estremi della spezzata.
- β = 1.
- Convenzione delle pendenze: **negative verso valle**, chiamate "pendenza", anche nei grafici.
- Aste B e V numerate di seguito, `localslope_xcoord.csv` e `topologia_sezioni.csv` invariati.
- Derivate `_s` alle differenze in avanti rispetto a WSE.

## Cosa cambia

### 0. Nessun controllo di WSE crescente sull'insieme delle righe

Elimina lo scarto delle righe con livello non crescente (`tieni`, `report_scarti`). Ci si aspetta che
un livello non crescente coincida con un cambio di regime, quindi la monotonia va controllata **dentro
ciascuna tabella** (vedi punto 4), non sull'insieme. Mantieni il controllo per mappare e salvare in un report i casi in cui il livello non sia crescente e il cambio di regime non sussista.

### 1. Geometria per ogni WSE, indipendente da Froude

Per ogni scalino (tutte le righe) calcola Ω, p, RH, W con Engelund e prendi la Q di BASEMENT
corrispondente. Questa parte non dipende dal regime.

### 2. γ_den con la pendenza del pelo libero su 5 sezioni

Caso 1, quello da implementare:

    γ_den = Q² / (g · Ω² · (−i_FS))

La pendenza dell'energia i_H dà vari problemi, quindi si usa la pendenza del pelo libero i_FS. Va
calcolata su uno stencil centrato **largo**, dalla sezione i−2 alla i+2, non più i−1 / i+1:

    i_FS(i) = (η_{i+2} − η_{i−2}) / Σ_{j=i−2}^{i+2} dx_j  =  (η_{i+2} − η_{i−2}) / (s_{i+2} − s_{i−2})

dove dx_j = s_j − s_{j−1}. i_FS è negativa verso valle.

- Calcolala allo stesso scalino k nelle cinque sezioni, come fa oggi `free_surface_slope`.
- Vicino agli estremi dell'asta (i−2 < 1 oppure i+2 > n) restringi lo stencil alle sezioni disponibili
  (i−1 / i+1, poi differenza unilaterale). Scrivi un commento che lo dica.
- Se una delle sezioni dello stencil è asciutta a quello scalino, restringi lo stencil come sopra.
- Se dovessero risultare pendenze non negative allora fermati e fai prendere a noi umani una decisione, spiega le alternative.
  nell'ultima sezione dell'asta.
- Rendi la semi-ampiezza dello stencil una costante (`const stencil_FS = 2`) per poter confrontare
  con il valore 1 attuale.

Caso 2, da non implementare ora ma da predisporre: Ks fisso, γ_den = Ks²·RH^(4/3)/g. Basta una
costante `const Ks_fisso = nothing` con un commento, senza logica aggiuntiva.

### 3. Numero di Froude per ogni riga

    Fr = Q / (Ω · √(g · Ω / W))

con Ω e W da Engelund e Q da BASEMENT. Aggiungi `Fr` alle tabelle in uscita.

### 4. Divisione in due tabelle

- Fr ≤ 1: **tabella lenta**.
- Fr > 1: **tabella veloce**.
- Le due tabelle possono sovrapporsi nel campo di livelli (in generale ci si aspetta di sì), ma non è
  necessario.
- In ciascuna tabella le righe restano in ordine di scalino. WSE deve essere strettamente crescente
  **dentro la tabella**. Se non lo è, la riga viene segnalata in `avvisi.txt` e in `report.md` (vedi
  "Decisioni aperte", punto A, per cosa farne).
- ΔQ resta la differenza con la sezione a monte allo stesso scalino, calcolata prima della divisione.
- Le derivate `_s` si calcolano separatamente in ciascuna tabella, dopo la divisione.
- Se una sezione non ha righe veloci, la sua tabella veloce è vuota (vedi punto B).

### 5. Riga minima (fondo + 1 cm)

La tabella che contiene il livello più basso della sezione (in generale la lenta) riceve come prima
riga:

- η = quota del fondo + 1 cm (`h_dry = 0.01`);
- Ω, p, RH, W da Engelund a quel livello;
- **Ks = 35** m^(1/3)/s (`Ks_dry = 35.0`, oggi è 20);
- γ_den = Ks²·RH^(4/3)/g.

Gli scalini asciutti di BASEMENT intermedi restano ricostruiti come oggi (livello interpolato, Ks
interpolato da Ks_dry al primo scalino bagnato) e vanno nella stessa tabella della riga minima.
Segnalali con la colonna `ricostruita`.  
Mentre lavori spiega cosa intendi con scalini sciutti di BASEMENT.

## Uscite in `output/<caso>_EN/`

| File | Contenuto |
|---|---|
| `tabella_sezioni_lenta.csv` | come l'attuale `tabella_sezioni.csv` con in più `Fr`, solo righe Fr ≤ 1 (più la riga minima) |
| `tabella_sezioni_veloce.csv` | stesse colonne, solo righe Fr > 1 |
| `localslope_xcoord.csv`, `topologia_sezioni.csv` | invariati |
| `avvisi.txt` | come oggi, più le righe non crescenti dentro una tabella |
| `report.md` | sostituisce il report delle righe scartate (vedi sotto) |
| `grafici/<sezione>.svg` | come oggi, con le due tabelle distinte |

Colonne: `sezione,WSE,Ω,Ω_s,β,β_s,γ_den,γ_den_s,W,W_s,RH,RH_s,ΔQ,ΔQ_s,Fr,Fr_s`.

Salva i nuovi risultati in una nuova cartella `output/Brenta_completo_40_EN_Fr`.  

### `report.md`

- Riepilogo: numero di righe lente e veloci, sezioni con sola lenta, sola veloce, entrambe; sezioni in
  cui i campi di WSE delle due tabelle si sovrappongono.
- Indice con link alle sezioni e, per ogni sezione, una tabella con scalino, WSE, Q, Fr, regime e le
  righe non crescenti dentro la propria tabella in grassetto.
- Evidenzia in testa le sezioni B02100, B13050, B29250 (origine delle oscillazioni nel modello 1D) e
  B25750, V00400 (stesse caratteristiche).

### Grafici per sezione

Stessa griglia di pannelli di oggi. Lenta in blu, veloce in rosso, riga minima e righe ricostruite con
un marker diverso. Aggiungi un pannello Fr(WSE) con la linea Fr = 1. I pannelli WSE–Ω e WSE–γ_den sono
quelli da guardare per primi, come negli schizzi: due curve, eventualmente sovrapposte in livello.

## Verifiche richieste

1. Lancia lo script su `Brenta_completo_40`, prima con `Grafici = false`.
2. Ogni scalino di BASEMENT compare in esattamente una delle due tabelle; la riga minima compare una
   sola volta.
3. Fr ≤ 1 in tutta la lenta (tranne la riga minima e quelle ricostruite), Fr > 1 in tutta la veloce.
4. Su una sezione interna, ricalcola a mano i_FS con lo stencil a 5 sezioni e confrontalo con il valore
   in tabella.
5. Confronta γ_den con la versione attuale (stencil ±1): mediana e percentili 5–95 del rapporto.
   Cerca anche le sezioni dove cambia di più.
6. Mostra le tabelle lenta e veloce di B13050 e B29250.
7. Rilancia con `Grafici = true` e controlla visivamente due o tre svg.
8. Aggiorna il README: sezione di `main_engelund.jl`, tabella delle uscite, parametri (`Ks_dry = 35`,
   `stencil_FS`).

Non fare commit. Prima di iniziare, suggerisci all'utente di fare un commit della versione attuale di
`main_engelund.jl`, che ha modifiche non ancora salvate in git.

## Decisioni aperte da confrrmate dall'utente:

- **A. Righe non crescenti dentro una tabella.**
  - tenerle e solo segnalarle.
- **B. Sezioni senza righe veloci.**
  - Scrivere comunque la sezione nel CSV veloce senza righe, così il modello 1D trova tutte
    le sezioni in entrambi i file.
- **C. Riga minima nella tabella veloce.**
  - Metti la riga minima in entrambe le tabelle.
- **D. "Origine?" (seconda pagina degli appunti).** Non è chiaro se riguardi:
  - intendeva la riga minima della tabella, ovvero il punto precedente.
- **E. Formato per il modello 1D.**
  - Due file CSV distinti.
- **F. Soglia Fr = 1 netta.**
  - Si