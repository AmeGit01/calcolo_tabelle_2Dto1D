#= MAIN_ENGELUND_FR
    Tabelle delle sezioni per il modello 1D con il metodo di Engelund, DUE tabelle per sezione:
    corrente lenta (Fr <= 1) e corrente veloce (Fr > 1). Derivato da main_engelund.jl (che resta
    invariato); scrive in output/<caso>_EN_Fr/.

    La geometria di ogni sezione è la spezzata inclinata di output/nodestrings/nodestring_inclinate_<mesh>.jld2.
    Livelli e portate sono quelli degli scalini BASEMENT. Per ogni sezione e per ogni scalino:
    - geometria con Engelund (Ω, p, W, RH = Ω/p), indipendente dal regime;
    - β = 1 (nessun calcolo), oppure, con il terzo argomento "beta", β = Ω ∫u_n² dA / Q_u² con la velocità ortogonale
      u_n delle celle dal file di risultati BASEMENT .h5 del caso e Q_u = ∫u_n dA (vedi leggi_velocita e beta_sezione);
    - γ_den = Q² / (g Ω² (-iF5)), con iF5 pendenza del FONDO (talweg) su stencil ±2 sezioni (const stencil_F5),
      negativa verso valle, ridotta agli estremi dell'asta, indipendente dallo scalino;
    - numero di Froude Fr = Q / (Ω √(g Ω / W)), che divide le righe fra tabella lenta e veloce;
    - righe con WSE non crescente DENTRO una tabella (lenta o veloce, in ordine di scalino): SCARTATE da quella
      tabella e segnalate (avvisi.txt, report.md, crocette grigie nei grafici), vedi scarta_non_crescenti.
    Righe con Q = 0 (riga iniziale vuota di BASEMENT): escluse e contate. Righe con Q ≠ 0 e Ω_Engelund = 0:
    non si ricostruiscono, elenco in righe_asciutte.md e arresto.
    Riga minima (fondo + h_dry, Ks = Ks_dry) in ENTRAMBE le tabelle.
    Zona di transizione: se una tabella sta sopra l'altra in WSE (nessuna sovrapposizione), il suo punto più
    basso è SEMPRE aggiunto come ultima riga della tabella inferiore.
    CONTROPENDENZE (iF5 >= 0 con lo stencil ±stencil_F5): lo stencil è allargato (h = 3, 4, ...) finché iF5 < 0;
    se neppure l'intera asta dà una pendenza negativa si usa -|pendenza media del fondo dell'asta|
    (vedi politica_contropendenze).

    Uso:  julia --project=. src/main_engelund_Fr.jl [<caso> [<nodestring> [beta]]]
          <caso>        cartella di input/ (predefinito CasoDefault = Brenta_completo_40)
          <nodestring>  geometria da output/nodestrings/: nome del file (nodestring_inclinate_10.jld2),
                        etichetta della mesh (10, 10_20h) o nome della mesh (10_computational-mesh.2dm);
                        predefinito NodestringDefault = "10"
          beta          facoltativo: calcola β dal file .h5 di input/<caso>/ (deve essercene uno solo) e scrive in
                        output/<caso>_EN_Fr_beta/; senza (o con "") β = 1 come prima
    Scrive in output/<caso>_EN_Fr/ (o _EN_Fr_beta/): tabella_sezioni_lenta.csv, tabella_sezioni_veloce.csv,
    localslope_xcoord.csv, topologia_sezioni.csv, avvisi.txt, report.md, grafici/.
=#

using JLD2, HDF5, CSV, DataFrames, Plots, Plots.Measures, Printf, Dates

const ProjectFolder = dirname(@__DIR__)
const CasoDefault = "Brenta_completo_40"
const NodestringFolder = joinpath(ProjectFolder, "output", "nodestrings")
const NodestringDefault = "10"   # mesh input/mesh/10_computational-mesh.2dm
const SUFFISSO_OUT = "_EN_Fr"   # cartella di uscita: output/<caso>_EN_Fr
const SUFFISSO_BETA = "_beta"   # con il terzo argomento "beta": output/<caso>_EN_Fr_beta
const β_lim = (1.0, 2.0)        # [-], limiti di plausibilità di β calcolato (solo avvisi)
const Grafici = true            # false: salta i grafici per sezione (sono la parte lenta)
const g = 9.81                  # [m/s²]
const tol_zref = 1e-3           # [m], scarto tollerato fra Reference elevation e quota minima della sezione
const Ks_lim = (10.0, 50.0)     # [m^(1/3)/s], limiti di plausibilità di Ks (solo avvisi)
# riga minima (fondo + h_dry, Ks_dry) in entrambe le tabelle
const h_dry = 0.01              # [m]
const Ks_dry = 35.0             # [m^(1/3)/s] (nella versione main_engelund.jl era 20)

# Pendenza del FONDO iF5 (talweg = z_fondo della sezione inclinata): semi-ampiezza dello stencil centrato,
# iF5(i) = (z_{i+h} − z_{i−h}) / (s_{i+h} − s_{i−h}), h = stencil_F5 (2 = 5 sezioni). Agli estremi
# dell'asta lo stencil è ridotto ai dati disponibili (prima sezione 0:+2, seconda −1:+2, ..., ultima −2:0),
# senza nessun override. iF5 non dipende dallo scalino: è negativa verso valle.
const stencil_F5 = 2
# Ks fisso (caso 2, NON implementato): γ_den = Ks²·RH^(4/3)/g. nothing = si usa γ_den = Q²/(g Ω² (-iF5)).
const Ks_fisso = nothing
# Politica per le contropendenze del fondo (iF5 >= 0 con lo stencil ±stencil_F5):
#   :allarga_stencil (predefinita) stencil h = stencil_F5+1, +2, ... (ridotto ai dati disponibili agli estremi
#                    dell'asta) finché iF5 < 0; se neppure l'intera asta dà iF5 < 0, -|pendenza media del fondo|
#                    dell'asta (segnalato);
#   :stop            non corregge: elenca le sezioni in contropendenze.md e si ferma con un errore.
# Altre alternative possibili, non implementate: :interpola (fra le sezioni vicine), :media_asta (sempre la media).
const politica_contropendenze = :allarga_stencil

const COL_WSE, COL_Q, COL_A, COL_ZREF = "Mean wse [m]", "Discharge [m3/s]", "Wetted area [m2]", "Reference elevation [m]"

function stop_with(msg)
    printstyled(msg, "\n"; color = :red, bold = true)
    exit(1)
end

function read_csv(path, colonne)
    isfile(path) || stop_with("ERRORE: file $path inesistente")
    d = CSV.read(path, DataFrame)
    mancanti = setdiff(colonne, names(d))
    isempty(mancanti) || stop_with("ERRORE: in $path mancano le colonne $(join(mancanti, ", "))")
    return d
end

#= SEZIONI DIVISE DA MURI (es. B16470 in Brenta_40_10h_borgo20, mesh 10_borgo20)
    Se per una sezione di centerpoints.csv manca <prefisso><nome>.csv ma ci sono <prefisso><nome>_1.csv,
    <nome>_2.csv, ... (una nodestring BASEMENT per ogni parte fra i muri; nella geometria le parti sono
    già riunite in <nome> da nodestring_mapper.jl), le parti vengono riunite in automatico:
    - portata: somma delle parti;
    - livello e Reference elevation: quelli della parte centrale (la ((n+1)÷2)-esima, per B16470 la _2,
      che contiene il fondo della sezione e porta quasi tutta la portata);
    - area bagnata (serve solo a decidere se la riga è bagnata): somma delle parti, 0 dove la parte
      centrale è asciutta (lì il livello non c'è); se capita con le altre parti bagnate si avvisa.
    Restituisce i dati per sezione, il prefisso, le parti delle sezioni divise e gli avvisi.
=#
function leggi_sezioni(InputFolder, nomi)
    colonne = [COL_WSE, COL_Q, COL_A, COL_ZREF]
    files = readdir(InputFolder)
    prefissi = Set(f[1:end-length(n)-4] for n in nomi for f in files if endswith(f, n * ".csv") && f != n * ".csv")
    length(prefissi) == 1 || stop_with("ERRORE: prefissi dei file delle sezioni non univoci: $(collect(prefissi))")
    prefisso = only(prefissi)
    file(n) = joinpath(InputFolder, prefisso * n * ".csv")
    dati, divise, avvisi = Dict{String,DataFrame}(), Dict{String,Vector{String}}(), String[]
    for n in nomi
        if isfile(file(n))
            dati[n] = read_csv(file(n), colonne)
            continue
        end
        parti = String[]
        while isfile(file(n * "_$(length(parti) + 1)")); push!(parti, n * "_$(length(parti) + 1)"); end
        length(parti) >= 2 || continue                       # né intera né divisa: errore più sotto
        d = [read_csv(file(p), colonne) for p in parti]
        all(nrow(x) == nrow(d[1]) for x in d) || stop_with("ERRORE: le parti $(join(parti, " ")) hanno numeri di righe diversi")
        c = (length(parti) + 1) ÷ 2                          # parte centrale
        A = sum(x[!, COL_A] for x in d)
        secca = d[c][!, COL_A] .== 0
        k = count(secca .& (A .> 0))
        k > 0 && push!(avvisi, "$n: in $k righe la parte centrale $(parti[c]) è asciutta e le altre no: righe trattate come asciutte")
        A[secca] .= 0.0
        dati[n] = DataFrame(COL_WSE => d[c][!, COL_WSE], COL_Q => sum(x[!, COL_Q] for x in d),
                            COL_A => A, COL_ZREF => d[c][!, COL_ZREF])
        divise[n] = parti
        push!(avvisi, "$n: sezione divisa da muri, riunite le parti $(join(parti, " ")) (Q = somma, livello di $(parti[c]))")
    end
    mancanti = [n for n in nomi if !haskey(dati, n)]
    isempty(mancanti) || stop_with("ERRORE: mancano i file delle sezioni $(join(mancanti, " "))")
    for (n, p) in sort(collect(divise))
        println("Sezione divisa: $n = $(join(p, " + ")) (Q = somma delle parti, livello di $(p[(length(p) + 1) ÷ 2]))")
    end
    return dati, prefisso, divise, avvisi
end

#= GEOMETRIA CON ENGELUND
    Sezione = spezzata (s, z), s dalla sponda sinistra. Per il livello η, su ogni pannello (punti i,
    i+1) i tiranti agli estremi sono hL = η - z[i], hR = η - z[i+1]; se un estremo è asciutto il
    pannello è tagliato dove incontra il pelo libero. Contributi della parte bagnata (larghezza dy,
    tiranti a, b): area (a+b)/2·dy, contorno √(dy² + (b-a)²), larghezza dy.
    Fuori dalla spezzata la sezione non continua: se il livello supera un estremo, l'area è limitata
    alla verticale dell'estremo, senza contorno aggiunto (come nello script ENGELUND originale).
=#
function engelund(s, z, η)
    Ω = p = W = 0.0
    for i in 1:length(s)-1
        hL, hR = η - z[i], η - z[i+1]
        (hL > 0 || hR > 0) || continue
        dy = s[i+1] - s[i]
        if hL < 0
            dy *= hR / (hR - hL); hL = 0.0
        elseif hR < 0
            dy *= hL / (hL - hR); hR = 0.0
        end
        Ω += (hL + hR) / 2 * dy
        p += hypot(dy, hR - hL)
        W += dy
    end
    return Ω, p, W
end

# derivata alle differenze in avanti rispetto al livello; l'ultima riga ripete la penultima
# (tabella di una sola riga: 0; con livello non crescente il passo è <= 0 e la derivata è inf/negativa/NaN)
function slope(y, x)
    d = zeros(length(y))
    length(y) < 2 && return d
    @. d[1:end-1] = (y[2:end] - y[1:end-1]) / (x[2:end] - x[1:end-1])
    d[end] = d[end-1]
    return d
end

#= VELOCITÀ ORTOGONALE DAL FILE DI RISULTATI BASEMENT (solo con il terzo argomento "beta")
    Il file è l'unico *.h5 di input/<caso>/. RESULTS/CellsAll/HydState/<passo> è una matrice 3 × n_celle con, per
    cella: WSE, q_x, q_y (portata specifica h·u [m²/s]). Il passo k-1 corrisponde allo scalino k (riga k dei file
    delle sezioni; la prima è t = 0).
    Ogni punto della sezione inclinata viene dal triangolo di monte del suo tratto: u_n = (q_x n_x + q_y n_y) / h_cella,
    con n normale al tratto rivolta verso valle (da nodestring_piatte_<mesh>.jld2) e h_cella = WSE_cella − BottomEl;
    u_n = 0 se h_cella <= MinWaterDepth (Parameters del file).
    Controlli (arresto): un solo .h5; numero di passi = righe dei file delle sezioni; BottomEl delle celle = quote
    della spezzata (stessa mesh); portata della nodestring in RESULTS/NodeStrg/StateVar = Discharge dei file
    (stessa simulazione, passi allineati).
    Sezioni divise da muri (divise: nome => parti, da leggi_sezioni): la portata del .h5 è la somma delle
    nodestring delle parti e i punti della sommità dei muri (elemento 0) hanno u_n = 0.
    Restituisce Dict nome => matrice (scalini × punti della spezzata) di u_n e il percorso del file.
=#
function leggi_velocita(InputFolder, NodestringFile, I, nomi, dati, divise)
    h5s = filter(f -> endswith(lowercase(f), ".h5"), readdir(InputFolder))
    isempty(h5s) && stop_with("ERRORE: con \"beta\" serve il file di risultati BASEMENT (.h5) in $InputFolder: non trovato")
    length(h5s) == 1 || stop_with("ERRORE: più file .h5 in $InputFolder ($(join(h5s, ", "))): ne serve uno solo")
    H5File = joinpath(InputFolder, only(h5s))
    PiatteFile = joinpath(dirname(NodestringFile), replace(basename(NodestringFile), "nodestring_inclinate_" => "nodestring_piatte_"))
    isfile(PiatteFile) || stop_with("ERRORE: per le normali ai tratti serve $PiatteFile (src/nodestring_mapper.jl)")
    T = load(PiatteFile, "tratti")
    normale = Dict((T.nome[i], T.tratto[i]) => (T.nx[i], T.ny[i], T.elemento[i]) for i in eachindex(T.nome) if T.lato[i] == 1)
    idx = Dict(I.nome[j] => j for j in eachindex(I.nome))
    nl = nrow(dati[first(nomi)])
    u = Dict(n => zeros(nl, length(I.s[idx[n]])) for n in nomi)
    println("Velocità per β: $H5File")
    h5open(H5File) do f
        passi = sort(keys(f["RESULTS/CellsAll/HydState"]))
        length(passi) == nl || stop_with("ERRORE: $H5File ha $(length(passi)) passi in RESULTS/CellsAll/HydState, i file delle sezioni $nl righe")
        sort(keys(f["RESULTS/NodeStrg/StateVar"])) == passi || stop_with("ERRORE: in $H5File i passi di NodeStrg/StateVar e CellsAll/HydState differiscono")
        hmin = only(read(f["Parameters/MinWaterDepth"]))
        zb = vec(read(f["CellsAll/BottomEl"]))
        sn = String.(read(f["NodeStrg/StrNames"]))
        # colonne delle nodestring nel .h5: per le sezioni divise da muri quelle delle parti (Q = somma)
        col = Dict(n => [findfirst(==(p), sn) for p in get(divise, n, [n])] for n in nomi)
        senza = [p for n in nomi for (p, c) in zip(get(divise, n, [n]), col[n]) if c === nothing]
        isempty(senza) || stop_with("ERRORE: nodestring assenti in $H5File: $(join(senza, " "))")
        for n in nomi
            j = idx[n]
            el = filter(>(0), I.elemento[j])          # elemento 0 = sommità di un muro (sezioni divise)
            maximum(el) <= length(zb) || stop_with("ERRORE: $n elementi oltre il numero di celle di $H5File: mesh diversa da $NodestringFile?")
            err = maximum(abs.(zb[el] .- I.z[j][I.elemento[j] .> 0]))
            err <= tol_zref || stop_with(@sprintf("ERRORE: %s quote delle celle di %s diverse dalla spezzata (fino a %.3f m): mesh diversa da %s?", n, H5File, err, NodestringFile))
            for (t, e) in zip(I.tratto[j], I.elemento[j])
                e == 0 && continue
                haskey(normale, (n, t)) && normale[(n, t)][3] == e || stop_with("ERRORE: $n tratto $t: elemento diverso fra $NodestringFile e $PiatteFile")
            end
        end
        for (k, p) in enumerate(passi)
            A = read(f["RESULTS/CellsAll/HydState/" * p])
            S = read(f["RESULTS/NodeStrg/StateVar/" * p])
            for n in nomi
                Qf = dati[n][k, COL_Q]
                Qh = sum(S[2, c] for c in col[n])
                abs(Qh - Qf) <= 1e-6 * max(1.0, abs(Qf)) ||
                    stop_with(@sprintf("ERRORE: %s scalino %d: portata %.4f in %s, %.4f nel file della sezione (simulazioni o passi diversi)", n, k, Qh, H5File, Qf))
                j = idx[n]
                for (i, (t, e)) in enumerate(zip(I.tratto[j], I.elemento[j]))
                    e == 0 && continue                     # sommità di un muro: u = 0
                    nx, ny, _ = normale[(n, t)]
                    h = A[1, e] - zb[e]
                    u[n][k, i] = h > hmin ? (A[2, e] * nx + A[3, e] * ny) / h : 0.0
                end
            end
        end
    end
    return u, H5File
end

#= COEFFICIENTE DI BOUSSINESQ β = Ω ∫ u_n² dA / Q_u², Q_u = ∫ u_n dA
    Come in ENGELUND/ENGELUND.jl: somma sui pannelli della spezzata al livello η della tabella, con tiranti hL, hR
    agli estremi e pannelli tagliati al pelo libero; per pannello ∫ u² h dy ≈ (uL² hL + uR² hR)/2 · dy, con u_n dei
    due punti (celle BASEMENT); Q_u = ∫ u_n h dy con la stessa quadratura. Normalizzando con Q_u (e non con la Q del
    file della sezione) velocità e portata sono coerenti e β >= 1 (disuguaglianza di Cauchy-Schwarz). Q_u/Q resta
    come controllo. Restituisce β (NaN se Q_u = 0: nessuna cella bagnata per BASEMENT) e Q_u.
=#
function beta_sezione(s, z, u, η, Ω)
    I2 = Qu = 0.0
    for i in 1:length(s)-1
        hL, hR = η - z[i], η - z[i+1]
        (hL > 0 || hR > 0) || continue
        dy = s[i+1] - s[i]
        if hL < 0
            dy *= hR / (hR - hL); hL = 0.0
        elseif hR < 0
            dy *= hL / (hL - hR); hR = 0.0
        end
        I2 += (u[i]^2 * hL + u[i+1]^2 * hR) / 2 * dy
        Qu += (u[i] * hL + u[i+1] * hR) / 2 * dy
    end
    return Qu == 0.0 ? NaN : Ω * I2 / Qu^2, Qu
end

#= PENDENZA LUNGO L'ASTA per la colonna local_slope di localslope_xcoord.csv (invariata rispetto a main_engelund.jl,
    ±1 sezione, NON usata per γ_den).
    WSE e wet: una riga per scalino, una colonna per sezione, da monte verso valle. S = dWSE/ds,
    NEGATIVA se il livello scende verso valle (s cresce verso valle); differenze centrate se le due adiacenti sono bagnate, altrimenti
    unilaterale; NaN se la sezione è asciutta o isolata.
=#
function free_surface_slope(WSE, wet, s)
    nl, ns = size(WSE)
    S = fill(NaN, nl, ns)
    for j in 1:ns, k in 1:nl
        wet[k, j] || continue
        up = (j > 1 && wet[k, j-1]) ? j - 1 : j
        dn = (j < ns && wet[k, j+1]) ? j + 1 : j
        up == dn && continue
        S[k, j] = (WSE[k, dn] - WSE[k, up]) / (s[dn] - s[up])
    end
    return S
end


#= PENDENZA DEL FONDO iF5
    talweg e s: una sezione per elemento, da monte verso valle. iF5(j) = (z_hi − z_lo)/(s_hi − s_lo) con
    lo = max(1, j−h0), hi = min(n, j+h0): stencil ±h0 ridotto ai dati disponibili agli estremi dell'asta
    (prima sezione 0:+h0, seconda −1:+h0, penultima −h0:+1, ultima −h0:0). Negativa se il fondo scende verso valle.
    Restituisce iF5 e, per ogni sezione, (lo, hi) come offset rispetto a j.
=#
function pendenza_fondo(talweg, s, h0)
    n = length(talweg)
    i5 = zeros(n)
    st = Tuple{Int,Int}[]
    for j in 1:n
        lo, hi = max(1, j - h0), min(n, j + h0)
        i5[j] = (talweg[hi] - talweg[lo]) / (s[hi] - s[lo])
        push!(st, (lo - j, hi - j))
    end
    return i5, st
end

#= STENCIL ALLARGATO PER LE CONTROPENDENZE
    Per la sezione j con iF5 >= 0 a ±h0: h = h0+1, h0+2, ... (lo = max(1, j−h), hi = min(n, j+h)) finché
    iF5 < 0; si arriva al massimo a coprire l'intera asta (lo = 1, hi = n). Restituisce (iF5, h, fallback):
    se neppure l'intera asta dà iF5 < 0, iF5 = -|pendenza media del fondo dell'asta| e fallback = true.
=#
function allarga_stencil(talweg, s, j, h0, i_media)
    n = length(talweg)
    for h in h0+1:n
        lo, hi = max(1, j - h), min(n, j + h)
        v = (talweg[hi] - talweg[lo]) / (s[hi] - s[lo])
        v < 0.0 && return v, h, false
        (lo == 1 && hi == n) && break
    end
    return -abs(i_media), n, true
end

#= RIGHE NON CRESCENTI
    tab: una tabella (lenta o veloce) in ordine di scalino, con la riga minima in testa. Una riga è tenuta solo
    se il suo WSE supera quello di tutte le righe tenute prima (quindi anche della riga minima); le altre sono
    scartate, perché nel modello 1D il livello deve crescere strettamente lungo la tabella (derivate _s finite e
    positive). Restituisce la tabella ripulita e l'elenco delle righe scartate (NamedTuple).
=#
function scarta_non_crescenti(tab, nome)
    tieni = trues(nrow(tab))
    scartate = NamedTuple[]
    wmax = -Inf
    for i in 1:nrow(tab)
        if tab.WSE[i] > wmax
            wmax = tab.WSE[i]
        else
            tieni[i] = false
            push!(scartate, (tabella = nome, scalino = tab.scalino[i], WSE = tab.WSE[i], Q = tab.Q[i], Fr = tab.Fr[i], WSE_max = wmax))
        end
    end
    return tab[tieni, :], scartate
end

#= ZONA DI TRANSIZIONE
    Se le due tabelle (escluse le righe minime) non si sovrappongono in WSE, cioè il WSE minimo della superiore
    è maggiore del WSE massimo dell'inferiore, resta una fascia di livelli non coperta. Il punto più basso della
    tabella superiore è SEMPRE aggiunto come ULTIMA riga della inferiore (con tutte le sue grandezze, Fr compreso,
    anche se > 1); le `_s` si calcolano dopo, nel chiamante. Restituisce lenta, veloce, esito (NamedTuple).
=#
function transizione(lenta, veloce)
    esito = (stato = :una_sola, tab = "", scalino = 0, dWSE = NaN)
    (nrow(lenta) > 1 && nrow(veloce) > 1) || return lenta, veloce, esito
    Ln, Vn = lenta[2:end, :], veloce[2:end, :]
    if minimum(Vn.WSE) > maximum(Ln.WSE)
        basso, alto, nome = lenta, veloce, "lenta"
    elseif minimum(Ln.WSE) > maximum(Vn.WSE)
        basso, alto, nome = veloce, lenta, "veloce"
    else
        return lenta, veloce, (stato = :sovrapposte, tab = "", scalino = 0, dWSE = NaN)
    end
    alto_ne = alto[2:end, :]
    r = alto_ne[argmin(alto_ne.WSE), :]
    nuova = DataFrame(r)
    nuova.aggiunta = [true]
    dW = r.WSE - basso.WSE[end]
    if nome == "lenta"
        lenta = vcat(lenta, nuova; cols = :union)
    else
        veloce = vcat(veloce, nuova; cols = :union)
    end
    return lenta, veloce, (stato = :aggiunto, tab = nome, scalino = r.scalino, dWSE = dW)
end

#= ELABORAZIONE DI UN'ASTA
    nomi: sezioni ordinate da monte verso valle (s_m crescente). Per ogni sezione costruisce la tabella
    completa `t` (una riga per scalino valido, più la riga minima), la divide in lenta e veloce e applica la
    zona di transizione. Restituisce: per ogni sezione (t, lenta, veloce, esito), la geometria longitudinale,
    gli avvisi, lo scarto massimo di γ_den, le sezioni con iF5 ≥ 0 a ±stencil_F5 (con lo stencil finale usato), le
    righe con Ω = 0 e Q ≠ 0 e il numero di righe con Q = 0 escluse.
    Colonne di t: scalino (0 = riga minima, 1..nl = scalino BASEMENT), WSE, Q, Ω, p, W, RH, S (= iF5),
    Ks, γ_den, ΔQ, β, Q_u, Fr, regime (:lenta/:veloce; la minima è :lenta), ricostruita (= minima), minima, A_BM.
    u: nothing (β = 1, Q_u = NaN) oppure Dict nome => u_n (scalini × punti) da leggi_velocita; la riga minima ha
    sempre β = 1.
=#
function process_reach(nomi, s, dati, geo, z_argine, u)
    avvisi = String[]
    nl = nrow(dati[nomi[1]])
    ns = length(nomi)
    all(nrow(dati[n]) == nl for n in nomi) || stop_with("ERRORE: i file delle sezioni non hanno tutti lo stesso numero di righe")
    WSE = reduce(hcat, [dati[n][!, COL_WSE] for n in nomi])
    Q   = reduce(hcat, [dati[n][!, COL_Q] for n in nomi])
    A   = reduce(hcat, [dati[n][!, COL_A] for n in nomi])

    talweg = [geo[n].z_fondo for n in nomi]
    # righe con Q = 0 (riga iniziale vuota di BASEMENT): escluse. Le righe con Q < 0 (deflusso inverso) sono tenute e segnalate. Fra le altre, valida = Ω_Engelund(WSE BASEMENT) > 0
    # (la "Wetted area" di BASEMENT non si usa); Q ≠ 0 con Ω = 0: non si ricostruisce, elenco e arresto (main).
    valida = falses(nl, ns)
    asciutte = NamedTuple[]
    nQ0 = 0
    for (j, n) in enumerate(nomi)
        esc = Int[]
        for k in 1:nl
            if Q[k, j] == 0.0
                push!(esc, k); continue
            end
            if engelund(geo[n].s, geo[n].z, WSE[k, j])[1] > 0.0
                valida[k, j] = true
                Q[k, j] < 0.0 && push!(avvisi, @sprintf("%-6s scalino %2d  WSE=%8.3f  Q=%8.3f NEGATIVA (riga tenuta; Fr negativo, regime lento)", n, k, WSE[k, j], Q[k, j]))
            else
                push!(asciutte, (sezione = n, k = k, WSE = WSE[k, j], Q = Q[k, j], A_BM = A[k, j]))
            end
        end
        nQ0 += length(esc)
        isempty(esc) || push!(avvisi, @sprintf("%-6s %d righe con Q = 0 escluse (scalini %s)", n, length(esc), join(esc, ",")))
        any(valida[:, j]) || isempty(asciutte) || continue
        any(valida[:, j]) || stop_with("ERRORE: la sezione $n non ha nessuna riga valida")
        zr = unique(dati[n][valida[:, j], COL_ZREF])
        for z in zr
            abs(z - talweg[j]) <= tol_zref || push!(avvisi, @sprintf("%-6s Reference elevation %.3f diversa dalla quota minima della sezione %.3f (scarto %+.3f m)",
                n, z, talweg[j], z - talweg[j]))
        end
    end
    i_media = (talweg[end] - talweg[1]) / (s[end] - s[1])
    i_media < 0 || push!(avvisi, @sprintf("%-6s il talweg sale da monte (%.2f) a valle (%.2f)", nomi[end], talweg[1], talweg[end]))

    # pendenza del fondo iF5; con iF5 >= 0 (contropendenza) si applica politica_contropendenze
    iF5, stenc = pendenza_fondo(talweg, s, stencil_F5)
    contro = NamedTuple[]
    for j in 1:ns
        iF5[j] < 0.0 && continue
        lo, hi = stenc[j]
        c = (sezione = nomi[j], j = j, iF5 = iF5[j], lo = lo, hi = hi, z_lo = talweg[j+lo], z_hi = talweg[j+hi],
             h = stencil_F5, iF5_finale = iF5[j], fallback = false)
        if politica_contropendenze == :allarga_stencil
            v, h, fb = allarga_stencil(talweg, s, j, stencil_F5, i_media)
            iF5[j] = v
            c = merge(c, (h = h, iF5_finale = v, fallback = fb))
            push!(avvisi, @sprintf("%-6s iF5 = %+.6f >= 0 con stencil ±%d: stencil allargato a ±%d, iF5 = %+.6f%s", nomi[j], c.iF5, stencil_F5, h, v,
                fb ? " (FALLBACK: pendenza media del fondo dell'asta, nessuno stencil dà iF5 < 0)" : ""))
        end
        push!(contro, c)
    end

    # ΔQ con la sezione a monte allo stesso scalino; 0 nella prima sezione e se la riga di una delle due sezioni
    # è esclusa (Q = 0) o non valida (come la logica originale "0 se una delle due è asciutta")
    ΔQ = zeros(size(Q))
    for j in 2:ns, k in 1:nl
        (valida[k, j] && valida[k, j-1]) && (ΔQ[k, j] = Q[k, j] - Q[k, j-1])
    end

    local_slope = vec(free_surface_slope(permutedims(talweg), trues(1, ns), s))
    local_slope[end] = i_media

    res = Dict{String,NamedTuple}()
    err_γ = 0.0
    for (j, n) in enumerate(nomi)
        sz, zz = geo[n].s, geo[n].z
        Sj = iF5[j]
        w = findall(valida[:, j])
        Ω, p, W = zeros(length(w)), zeros(length(w)), zeros(length(w))
        Ks, γ = fill(NaN, length(w)), fill(NaN, length(w))
        β, Qu = ones(length(w)), fill(NaN, length(w))
        for (i, k) in enumerate(w)
            Ω[i], p[i], W[i] = engelund(sz, zz, WSE[k, j])
            RH = Ω[i] / p[i]
            if u !== nothing
                β[i], Qu[i] = beta_sezione(sz, zz, view(u[n], k, :), WSE[k, j], Ω[i])
                if isnan(β[i])
                    β[i] = 1.0
                    push!(avvisi, @sprintf("%-6s scalino %2d  WSE=%8.3f  Q=%8.3f  Q_u = 0 (celle asciutte per BASEMENT): β = 1", n, k, WSE[k, j], Q[k, j]))
                else
                    β_lim[1] - 1e-9 <= β[i] <= β_lim[2] || push!(avvisi, @sprintf("%-6s scalino %2d  WSE=%8.3f  Q=%8.3f  β=%.3f fuori da %s (Q_u/Q = %.3f)",
                        n, k, WSE[k, j], Q[k, j], β[i], β_lim, Qu[i] / Q[k, j]))
                end
            end
            Sj < 0.0 || continue            # solo con politica :stop (contropendenza non corretta): lo script si ferma più avanti
            γ[i] = Q[k, j]^2 / (g * Ω[i]^2 * (-Sj))      # caso 1 (Ks_fisso === nothing); il caso 2 non è implementato
            Ks[i] = sqrt(Q[k, j]^2 / (Ω[i]^2 * cbrt(RH)^4 * (-Sj)))
            err_γ = max(err_γ, abs(Ks[i]^2 * cbrt(RH)^4 / g / γ[i] - 1))
        end
        # riga minima (scalino 0): fondo + h_dry, geometria esatta, Ks = Ks_dry, γ_den = Ks² RH^(4/3)/g;
        # Q ricostruita con Manning e iF5 (solo per Fr)
        ηm = talweg[j] + h_dry
        Ωm, pm, Wm = engelund(sz, zz, ηm)
        Ωm > 0 || stop_with("ERRORE: $n riga minima, WSE $ηm non bagna la spezzata (Ω = 0)")
        RHm = Ωm / pm
        Sref = Sj < 0.0 ? -Sj : NaN
        pre = DataFrame(scalino = [0], WSE = [ηm], Q = [Ks_dry * Ωm * cbrt(RHm)^2 * sqrt(Sref)], Ω = [Ωm], p = [pm], W = [Wm],
            RH = [RHm], S = [Sj], Ks = [Ks_dry], γ_den = [Ks_dry^2 * cbrt(RHm)^4 / g], ΔQ = [0.0])
        pre.ricostruita = [true]; pre.minima = [true]; pre.A_BM = [NaN]; pre.β = [1.0]; pre.Q_u = [NaN]
        bag = DataFrame(scalino = w, WSE = WSE[w, j], Q = Q[w, j], Ω = Ω, p = p, W = W,
            RH = Ω ./ p, S = fill(Sj, length(w)), Ks = Ks, γ_den = γ, ΔQ = ΔQ[w, j])
        bag.ricostruita = falses(length(w)); bag.minima = falses(length(w)); bag.A_BM = A[w, j]; bag.β = β; bag.Q_u = Qu
        t = vcat(pre, bag)
        t.Fr = t.Q ./ (t.Ω .* sqrt.(g .* t.Ω ./ t.W))
        t.regime = [(r.minima || r.Fr <= 1.0) ? :lenta : :veloce for r in eachrow(t)]
        t.rQ = t.Q_u ./ t.Q
        t.aggiunta = falses(nrow(t))
        lenta = t[t.regime .== :lenta, :]
        veloce = vcat(t[1:1, :], t[t.regime .== :veloce, :])
        # righe non crescenti scartate PRIMA della zona di transizione: il punto aggiunto viene da righe tenute
        lenta, sc_L = scarta_non_crescenti(lenta, "lenta")
        veloce, sc_V = scarta_non_crescenti(veloce, "veloce")
        scartate = vcat(sc_L, sc_V)
        for c in scartate
            push!(avvisi, @sprintf("%-6s scalino %2d  WSE=%8.3f  Q=%7.3f  Fr=%.3f  livello non crescente nella tabella %s (max precedente %.3f): riga SCARTATA",
                n, c.scalino, c.WSE, c.Q, c.Fr, c.tabella, c.WSE_max))
        end
        lenta, veloce, esito = transizione(lenta, veloce)
        for tab in (lenta, veloce)
            for c in ("Ω", "β", "γ_den", "W", "RH", "ΔQ", "Fr")
                tab[!, c*"_s"] = slope(tab[!, c], tab.WSE)
            end
        end
        esito.stato == :aggiunto && push!(avvisi, @sprintf("%-6s punto aggiunto in fondo alla tabella %s: scalino %d, ΔWSE = %.3f m",
            n, esito.tab, esito.scalino, esito.dWSE))
        for k in findall(.!t.minima)
            Ks_lim[1] <= t.Ks[k] <= Ks_lim[2] || push!(avvisi, @sprintf("%-6s WSE=%8.3f  Q=%7.3f  Ks=%.2f", n, t.WSE[k], t.Q[k], t.Ks[k]))
        end
        res[n] = (t = t, lenta = lenta, veloce = veloce, esito = esito, iF5 = Sj, scartate = scartate)
    end
    geometria = DataFrame("local_slope" => local_slope, "x_coord_[m]" => s, "talweg_[m]" => talweg,
        "argine_dx_[m]" => [z_argine[n*"_dx"] for n in nomi], "argine_sx_[m]" => [z_argine[n*"_sx"] for n in nomi])
    return res, geometria, avvisi, err_γ, contro, asciutte, nQ0
end

#= RIGHE CON Q > 0 E Ω_Engelund = 0: non si ricostruiscono, si elencano in righe_asciutte.md e ci si ferma.
=#
function ferma_asciutte(OutputFolder, caso, asc, ncontro)
    mkpath(OutputFolder)
    nsez = length(unique(a.sezione for a in asc))
    open(joinpath(OutputFolder, "righe_asciutte.md"), "w") do io
        println(io, "# Righe con Q ≠ 0 e Ω_Engelund = 0: `$caso`\n")
        println(io, "Generato da `src/main_engelund_Fr.jl` il $(Dates.format(now(), "yyyy-mm-dd HH:MM")).\n")
        println(io, "**$(length(asc))** righe in **$nsez** sezioni. Contropendenze di iF5: $ncontro.\n")
        println(io, "| Sezione | Scalino | WSE BASEMENT [m] | Q [m³/s] | Wetted area BASEMENT [m²] |\n|---|--:|--:|--:|--:|")
        for a in asc
            println(io, @sprintf("| %s | %d | %.3f | %.3f | %.3f |", a.sezione, a.k, a.WSE, a.Q, a.A_BM))
        end
    end
    stop_with("ERRORE: $(length(asc)) righe con Q ≠ 0 e Ω_Engelund = 0 in $nsez sezioni (non ricostruite). Elenco in " *
              joinpath(OutputFolder, "righe_asciutte.md") * "\nPrime 20 (sezione scalino WSE Q A_BM):\n" *
              join([@sprintf("  %s  scalino %2d  WSE=%8.3f  Q=%8.3f  A_BM=%8.3f", a.sezione, a.k, a.WSE, a.Q, a.A_BM) for a in asc[1:min(20, end)]], "\n"))
end

#= CONTROPENDENZE DEL FONDO (iF5 >= 0): elenco in contropendenze.md e arresto (politica_contropendenze == :stop)
=#
function ferma_contropendenze(OutputFolder, caso, contro; fermati = true)
    mkpath(OutputFolder)
    nrist = count(c -> (c.lo, c.hi) != (-stencil_F5, stencil_F5), contro)
    open(joinpath(OutputFolder, "contropendenze.md"), "w") do io
        println(io, "# Contropendenze del fondo iF5: `$caso`\n")
        println(io, "Generato da `src/main_engelund_Fr.jl` il $(Dates.format(now(), "yyyy-mm-dd HH:MM")) con `stencil_F5 = $stencil_F5`.\n")
        println(io, "Sezioni con pendenza del fondo iF5 = (z_hi − z_lo)/(s_hi − s_lo) >= 0 (z = quota minima della sezione). Con `politica_contropendenze = :stop` non vengono corrette: lo script si ferma.\n")
        println(io, "- Sezioni con iF5 >= 0: **$(length(contro))**")
        println(io, "- con stencil ridotto agli estremi dell'asta: $nrist\n")
        println(io, "| Indice | Sezione | iF5 | Stencil (offset) | z_lo [m] | z_hi [m] |\n|--:|---|--:|---|--:|--:|")
        for c in contro
            println(io, @sprintf("| %d | %s | %+.6f | %+d:%+d | %.3f | %.3f |", c.indice, c.sezione, c.iF5, c.lo, c.hi, c.z_lo, c.z_hi))
        end
    end
    fermati || return
    msg = "ERRORE: $(length(contro)) sezioni con iF5 >= 0 (stencil_F5 = $stencil_F5); politica :stop, nessuna correzione.\n" *
          "Elenco in $(joinpath(OutputFolder, "contropendenze.md")) (indice sezione iF5 stencil z_lo z_hi):\n" *
          join([@sprintf("  %4d  %s  iF5=%+.6f  stencil %+d:%+d  z_lo=%.3f  z_hi=%.3f", c.indice, c.sezione, c.iF5, c.lo, c.hi, c.z_lo, c.z_hi)
                for c in contro[1:min(60, end)]], "\n") *
          "\nDecidere la politica (:allarga_stencil, :interpola, :media_asta, ...) e implementarla."
    stop_with(msg)
end

#= GRAFICO DI UNA SEZIONE
    Sezione inclinata con i livelli degli scalini, poi le grandezze in funzione del livello. Lenta in
    blu, veloce in rosso. La riga minima (primo punto di ogni tabella) NON è collegata agli altri punti: rombo
    vuoto. Il punto aggiunto nella zona di transizione ha una stella vuota. Le righe scartate perché non crescenti
    sono crocette grigie. Se le due tabelle non si raccordano
    (sovrapposte), l'ultimo punto della lenta e il primo della
    veloce sono uniti da una linea grigia tratteggiata. Nove riquadri (3×3), più β e Q_u/Q se β è calcolato; la pendenza iF5 non è tracciata.
=#
function plot_section(r, n, geo, path; beta = false)
    common = (legend = false, titlefontsize = 9, tickfontsize = 6, guidefontsize = 7, ylabel = "WSE [m]")
    L, V = r.lenta, r.veloce
    function pannello(col, titolo, xlabel; extra = false, vline1 = false)
        p = plot(; title = titolo, xlabel, common...)
        for (tab, c) in ((L, :royalblue), (V, :crimson))
            x = tab[!, col]
            mn, ag = tab.minima, tab.aggiunta
            ne = .!mn
            extra && plot!(p, tab.A_BM[ne .& .!ag], tab.WSE[ne .& .!ag]; color = :gray60, ls = :dash, lw = 1)
            plot!(p, x[ne], tab.WSE[ne]; color = c, lw = 1.2, marker = :circle, ms = 2, msw = 0)
            any(mn) && scatter!(p, x[mn], tab.WSE[mn]; color = :white, markerstrokecolor = c, marker = :diamond, ms = 4.5)
            any(ag) && scatter!(p, x[ag], tab.WSE[ag]; color = :white, markerstrokecolor = c, marker = :star5, ms = 6)
        end
        sc = findall(in(Set(c.scalino for c in r.scartate)), r.t.scalino)
        isempty(sc) || scatter!(p, r.t[sc, col], r.t.WSE[sc]; color = :gray40, marker = :xcross, ms = 3.5)
        if !any(L.aggiunta) && !any(V.aggiunta) && nrow(L) > 1 && nrow(V) > 1
            plot!(p, [L[end, col], V[2, col]], [L.WSE[end], V.WSE[2]]; color = :gray50, ls = :dot, lw = 1)
        end
        vline1 && vline!(p, [1.0]; color = :gray50, ls = :dash, lw = 1)   # dopo i dati, per non alterare gli assi
        return p
    end
    sez = plot(geo.s, geo.z; title = "$n  sezione inclinata", xlabel = "s dalla sponda sinistra [m]",
               color = :blue, lw = 1.5, marker = :circle, ms = 2, msw = 0, common..., ylabel = "z [m]")
    hline!(sez, r.t.WSE; color = :steelblue, alpha = 0.25, lw = 0.5)
    pannelli = [
        sez,
        pannello(:Q, "Portata Q (BASEMENT)", "Q [m³/s]"),
        pannello(:Ω, "Area Ω, Ω BASEMENT (tratt.)", "Ω [m²]"; extra = true),
        pannello(:p, "Contorno bagnato p", "p [m]"),
        pannello(:W, "Larghezza W", "W [m]"),
        pannello(:RH, "Raggio idraulico RH = Ω/p", "RH [m]"),
        pannello(:Ks, "Ks equivalente", "Ks [m^(1/3)/s]"),
        pannello(:γ_den, "γ_den = Q²/(g Ω² (-iF5))", "γ_den [m]"),
        pannello(:Fr, "Numero di Froude (tratt.: Fr = 1)", "Fr [-]"; vline1 = true),
    ]
    if beta
        append!(pannelli, [pannello(:β, "β = Ω ∫u_n² dA / Q_u² (tratt.: 1)", "β [-]"; vline1 = true),
                           pannello(:rQ, "Q_u / Q, Q_u = ∫u_n h dy (tratt.: 1)", "Q_u/Q [-]"; vline1 = true),
                           plot(; framestyle = :none)])
    end
    fig = plot(pannelli...; layout = (beta ? 4 : 3, 3), size = (1300, beta ? 1450 : 1100), left_margin = 4mm, bottom_margin = 3mm,
               plot_title = "$n - Engelund (blu: lenta, rosso: veloce; rombo vuoto: riga minima; stella: punto aggiunto; x grigia: scartata)", plot_titlefontsize = 10)
    savefig(fig, path)
end

const SEZ_EVIDENZA = ["B02100", "B13050", "B29250", "B25750", "V00400"]

#= report.md: riepilogo, punti aggiunti, righe non crescenti senza cambio di regime, indice e dettaglio per sezione
=#
function scrivi_report(path, caso, tutte, nomi_ord, avvisi, nQ0, allargate, H5File)
    nrig(tb) = count(.!tb.minima .& .!tb.aggiunta)       # righe BASEMENT (senza minima né punto aggiunto)
    nlenta = sum(nrig(tutte[n].lenta) for n in nomi_ord)
    nvel = sum(nrig(tutte[n].veloce) for n in nomi_ord)
    nmin = length(nomi_ord)
    soloL = [n for n in nomi_ord if nrig(tutte[n].veloce) == 0]
    soloV = [n for n in nomi_ord if nrig(tutte[n].lenta) == 0 && nrig(tutte[n].veloce) > 0]
    entr = [n for n in nomi_ord if nrig(tutte[n].lenta) > 0 && nrig(tutte[n].veloce) > 0]
    stato(n) = tutte[n].esito.stato
    sovr = [n for n in nomi_ord if stato(n) == :sovrapposte]
    agg = [n for n in nomi_ord if stato(n) == :aggiunto]
    # righe non crescenti: dentro la tabella (scartate) e globali (senza cambio di regime)
    dentro = Dict(n => [(c.tabella, c.scalino) for c in tutte[n].scartate] for n in nomi_ord if !isempty(tutte[n].scartate))
    senza = NamedTuple[]
    cambio = 0
    for n in nomi_ord
        t = tutte[n].t; w = t[.!t.minima, :]
        for i in 2:nrow(w)
            km = argmax(w.WSE[1:i-1])
            w.WSE[i] > w.WSE[km] && continue
            if w.regime[i] == w.regime[km]
                push!(senza, (sezione = n, k = w.scalino[i], WSE = w.WSE[i], Q = w.Q[i], Fr = w.Fr[i], reg = w.regime[i],
                              km = w.scalino[km], WSEm = w.WSE[km], Qm = w.Q[km]))
            else
                cambio += 1
            end
        end
    end
    ndentro = sum(length.(values(dentro)); init = 0)
    open(path, "w") do io
        println(io, """
            # Tabelle lenta / veloce: `$caso`

            Generato da `src/main_engelund_Fr.jl` il $(Dates.format(now(), "yyyy-mm-dd HH:MM")) con `stencil_F5 = $stencil_F5`, `Ks_dry = $Ks_dry`.

            Fr = Q / (Ω √(g Ω / W)) con Ω e W da Engelund e Q da BASEMENT. Fr ≤ 1: tabella lenta; Fr > 1: veloce.
            γ_den = Q² / (g Ω² (−iF5)) con iF5 pendenza del fondo (talweg) su stencil ±$stencil_F5, ridotto agli estremi dell'asta.
            La riga minima (fondo + $(h_dry) m, Ks = $Ks_dry) è in entrambe le tabelle; la sua Q è ricostruita, Fr solo indicativa.
            Le righe con Q = 0 (riga iniziale vuota di BASEMENT) sono escluse: **$nQ0** righe.
            Bagnato = Ω_Engelund(WSE BASEMENT) > 0.
            $(H5File === nothing ? "β = 1 (non calcolato)." : "β = Ω ∫u_n² dA / Q_u², Q_u = ∫u_n dA, con u_n velocità ortogonale delle celle da `$(basename(H5File))` (riga minima: β = 1). Q_u/Q confronta Q_u con la portata dei file delle sezioni.")

            ## Riepilogo

            - Sezioni: $nmin. Righe lente (BASEMENT, senza minima né punti aggiunti): **$nlenta**; righe veloci: **$nvel**
            - Righe minime: $nmin per tabella
            - Sezioni con sola lenta: **$(length(soloL))**; sola veloce (nessuna riga lenta BASEMENT): **$(length(soloV))**; entrambe: **$(length(entr))**
            - Zona di transizione (una tabella sopra l'altra): punto **aggiunto** in **$(length(agg))** sezioni; tabelle **sovrapposte** in WSE (nessun buco, nulla da aggiungere): **$(length(sovr))**; una sola tabella con righe BASEMENT: **$(length(soloL) + length(soloV))**
            - Sezioni con iF5 ≥ 0 a ±$stencil_F5 (stencil allargato, vedi sotto): **$(length(allargate))**, di cui con fallback alla pendenza media dell'asta: **$(count(c -> c.fallback, allargate))**
            - Righe con WSE non crescente DENTRO la propria tabella, **scartate** (elenco sotto e in avvisi.txt): **$ndentro** in $(length(dentro)) sezioni
            - Righe in cui il livello non supera il massimo precedente (scalini BASEMENT, ordine di scalino): **$(length(senza) + cambio)**,
              di cui con cambio di regime rispetto alla riga del massimo: **$cambio**, **senza** cambio di regime: **$(length(senza))**

            $(riga_beta(tutte, nomi_ord, H5File))

            ## Sezioni in evidenza

            | Sezione | Righe lente | Righe veloci | Transizione | Scartate (non crescenti) |
            |---|--:|--:|---|--:|""")
        for n in SEZ_EVIDENZA
            n in nomi_ord || continue
            println(io, "| [$n](#$(lowercase(n))) | $(nrig(tutte[n].lenta)) | $(nrig(tutte[n].veloce)) | $(stato(n)) | $(length(get(dentro, n, []))) |")
        end
        println(io, "\n## Punti aggiunti nella zona di transizione\n")
        println(io, "Quando il WSE minimo (riga minima esclusa) di una tabella supera il WSE massimo dell'altra (nessuna sovrapposizione), il punto più basso della superiore è SEMPRE aggiunto come ultima riga dell'inferiore (con tutte le sue grandezze, Fr compreso) e le `_s` dell'inferiore sono ricalcolate.\n")
        println(io, "| Sezione | Tabella inferiore | Scalino del punto | ΔWSE [m] |\n|---|---|--:|--:|")
        for n in nomi_ord
            e = tutte[n].esito
            e.stato == :aggiunto || continue
            println(io, @sprintf("| [%s](#%s) | %s | %d | %.3f |", n, lowercase(n), e.tab, e.scalino, e.dWSE))
        end
        println(io, "\n## Stencil di iF5 allargato (contropendenze)\n")
        if isempty(allargate)
            println(io, "Nessuna sezione con iF5 ≥ 0 a ±$stencil_F5.")
        else
            println(io, "Sezioni con iF5 ≥ 0 con lo stencil ±$stencil_F5; politica `$politica_contropendenze`.\n")
            println(io, "| Indice | Sezione | iF5 (±$stencil_F5) | h finale | iF5 finale | Fallback |\n|--:|---|--:|--:|--:|---|")
            for c in allargate
                println(io, @sprintf("| %d | [%s](#%s) | %+.6f | %d | %+.6f | %s |", c.indice, c.sezione, lowercase(c.sezione), c.iF5, c.h, c.iF5_finale, c.fallback ? "sì (media asta)" : "no"))
            end
        end
        println(io, "\n## Righe scartate (WSE non crescente dentro la tabella)\n")
        if ndentro == 0
            println(io, "Nessuna riga scartata.")
        else
            println(io, "Scorrendo ogni tabella per scalino (riga minima in testa), la riga è scartata se il suo WSE non supera il massimo delle righe tenute prima. Lo scarto è fatto prima della zona di transizione.\n")
            println(io, "| Sezione | Tabella | Scalino | WSE [m] | WSE max precedente [m] | Q [m³/s] | Fr |\n|---|---|--:|--:|--:|--:|--:|")
            for n in nomi_ord, c in tutte[n].scartate
                println(io, @sprintf("| [%s](#%s) | %s | %d | %.3f | %.3f | %.3f | %.3f |", n, lowercase(n), c.tabella, c.scalino, c.WSE, c.WSE_max, c.Q, c.Fr))
            end
        end
        println(io, "\n## Livello non crescente senza cambio di regime\n")
        if isempty(senza)
            println(io, "Nessun caso.")
        else
            println(io, "Scalino (BASEMENT) il cui WSE non supera il massimo degli scalini precedenti, con lo stesso regime della riga che ha quel massimo.\n")
            println(io, "| Sezione | Scalino | WSE [m] | Q [m³/s] | Fr | Regime | Scalino del massimo | WSE max [m] | Q max [m³/s] |\n|---|--:|--:|--:|--:|---|--:|--:|--:|")
            for c in senza
                println(io, @sprintf("| [%s](#%s) | %d | %.3f | %.3f | %.3f | %s | %d | %.3f | %.3f |", c.sezione, lowercase(c.sezione),
                    c.k, c.WSE, c.Q, c.Fr, c.reg, c.km, c.WSEm, c.Qm))
            end
        end
        println(io, "\n## Indice\n")
        ordine = vcat(filter(in(nomi_ord), SEZ_EVIDENZA), setdiff(nomi_ord, SEZ_EVIDENZA))
        println(io, join(["[$n](#$(lowercase(n)))" for n in ordine], " · "))
        println(io, "\n## Dettaglio per sezione\n")
        println(io, "Per ogni sezione: scalino (0 = riga minima), WSE, Q (BASEMENT; ricostruita per la riga minima), Fr, β, regime e tabella di appartenenza. In **grassetto** le righe scartate dalla propria tabella perché con WSE non crescente.\n")
        for n in ordine
            r = tutte[n]
            nd = get(dentro, n, Tuple{String,Int}[])
            println(io, "### $n\n")
            println(io, "Lenta: $(nrow(r.lenta)) righe, veloce: $(nrow(r.veloce)) righe (minima inclusa in entrambe); iF5 = $(@sprintf("%.6f", r.iF5)); transizione: $(r.esito.stato); righe scartate: $(length(nd)).\n")
            println(io, "| Scalino | WSE [m] | Q [m³/s] | Fr | β | Regime | Nota |\n|--:|--:|--:|--:|--:|---|---|")
            for row in eachrow(r.t)
                bad = any(x -> x[2] == row.scalino && !row.minima, nd)
                nota = row.minima ? "minima (in entrambe)" : ""
                bad && (nota *= " scartata (non crescente) da " * join([x[1] for x in nd if x[2] == row.scalino], "/"))
                (r.esito.stato == :aggiunto && row.scalino == r.esito.scalino && !row.minima) && (nota *= " punto aggiunto in fondo alla tabella $(r.esito.tab)")
                f = bad ? "**" : ""
                println(io, @sprintf("| %s%d%s | %s%.3f%s | %s%.3f%s | %s%.3f%s | %.3f | %s | %s |", f, row.scalino, f, f, row.WSE, f, f, row.Q, f, f, row.Fr, f, row.β, row.regime, nota))
            end
            println(io)
        end
    end
    println("Report: $path")
    return (nlenta = nlenta, nvel = nvel, soloL = length(soloL), soloV = length(soloV), entr = length(entr),
            sovr = length(sovr), aggiunti = length(agg), allargate = length(allargate), ndentro = ndentro, nsenza = length(senza), ncambio = cambio)
end

# riga di riepilogo su β per report.md: quantili di β e di Q_u/Q sulle righe BASEMENT, righe fuori da β_lim
function riga_beta(tutte, nomi_ord, H5File)
    H5File === nothing && return "- β non calcolato (terzo argomento assente)"
    b = reduce(vcat, [tutte[n].t.β[.!tutte[n].t.minima] for n in nomi_ord])
    r = reduce(vcat, [tutte[n].t.rQ[.!tutte[n].t.minima] for n in nomi_ord])
    q(v, a) = sort(v)[clamp(round(Int, a * length(v)), 1, length(v))]
    fuori = count(x -> !(β_lim[1] - 1e-9 <= x <= β_lim[2]), b)
    return @sprintf("- β (righe BASEMENT): mediana %.3f, 5%% %.3f, 95%% %.3f, min %.3f, max %.3f; fuori da %s: **%d** su %d righe\n", q(b, 0.5), q(b, 0.05), q(b, 0.95), minimum(b), maximum(b), β_lim, fuori, length(b)) *
           @sprintf("- Q_u / Q (coerenza fra velocità delle celle e portata dei file): mediana %.3f, 5%% %.3f, 95%% %.3f", q(r, 0.5), q(r, 0.05), q(r, 0.95))
end

const COLONNE = ["sezione", "WSE", "Ω", "Ω_s", "β", "β_s", "γ_den", "γ_den_s", "W", "W_s", "RH", "RH_s", "ΔQ", "ΔQ_s", "Fr", "Fr_s"]
function righe_csv(num, tb)
    d = DataFrame("sezione" => fill(num, nrow(tb)))
    for c in COLONNE[2:end]
        d[!, c] = tb[!, c]
    end
    return d
end

# controlli interni sulle tabelle finali: Fr (escluse riga minima e punto aggiunto), ogni scalino in una sola tabella
# o fra le scartate, WSE strettamente crescente in ogni tabella
function verifica_interna(tutte, nomi_ord)
    nL = nV = nscal = ncresc = 0
    for n in nomi_ord
        r = tutte[n]
        L, V = r.lenta, r.veloce
        nL += count((L.Fr .> 1.0) .& .!L.minima .& .!L.aggiunta)
        nV += count((V.Fr .<= 1.0) .& .!V.minima .& .!V.aggiunta)
        sL = L.scalino[.!L.minima .& .!L.aggiunta]; sV = V.scalino[.!V.minima .& .!V.aggiunta]
        sS = [c.scalino for c in r.scartate]
        allunique(vcat(sL, sV, sS)) && sort(vcat(sL, sV, sS)) == sort(r.t.scalino[.!r.t.minima]) || (nscal += 1)
        ncresc += count(tb -> !all(diff(tb.WSE) .> 0), (L, V))
    end
    println("Verifica interna: Fr > 1 nelle lente $nL, Fr <= 1 nelle veloci $nV, sezioni con scalini non in una sola tabella $nscal, " *
            "tabelle con WSE non strettamente crescente $ncresc")
    return nL == 0 && nV == 0 && nscal == 0 && ncresc == 0
end

#= SCELTA DEL FILE DELLA GEOMETRIA (output/nodestrings/nodestring_inclinate_<mesh>.jld2)
    scelta può essere il nome del file ("nodestring_inclinate_10_20h.jld2"), l'etichetta della mesh
    ("10_20h") o il nome della mesh ("10_20h_computational-mesh.2dm"); l'etichetta è quella data da
    nodestring_mapper.jl (nome della mesh senza "computational-mesh.2dm" e senza separatore finale).
=#
function trova_nodestring(scelta)
    disponibili = sort(filter(f -> startswith(f, "nodestring_inclinate_") && endswith(f, ".jld2"),
                              isdir(NodestringFolder) ? readdir(NodestringFolder) : String[]))
    elenco = isempty(disponibili) ? "nessuno: lanciare prima src/nodestring_mapper.jl <mesh>.2dm" : join(disponibili, ", ")
    b = basename(scelta)
    nome = if endswith(b, ".jld2")
        b
    else
        base = replace(b, r"\.2dm$" => "")
        tag = rstrip(replace(base, r"computational-mesh$" => ""), ['_', '-', '.', ' '])
        "nodestring_inclinate_" * (isempty(tag) ? base : tag) * ".jld2"
    end
    startswith(nome, "nodestring_inclinate_") ||
        stop_with("ERRORE: $nome non è un file di sezioni inclinate (nodestring_inclinate_<mesh>.jld2); disponibili: $elenco")
    path = joinpath(NodestringFolder, nome)
    isfile(path) || stop_with("ERRORE: $path inesistente; disponibili: $elenco")
    return path
end

function main(caso, scelta_nodestring, beta::Bool)
    t0 = time()
    NodestringFile = trova_nodestring(scelta_nodestring)
    InputFolder = joinpath(ProjectFolder, "input", caso)
    OutputFolder = joinpath(ProjectFolder, "output", caso * SUFFISSO_OUT * (beta ? SUFFISSO_BETA : ""))
    isdir(InputFolder) || stop_with("ERRORE: cartella $InputFolder inesistente")

    I = load(NodestringFile, "sezioni")
    geo = Dict(I.nome[j] => (s = I.s[j], z = I.z[j], z_fondo = I.z_fondo[j]) for j in eachindex(I.nome))

    cp = read_csv(joinpath(InputFolder, "centerpoints.csv"), ["nome", "s_m"])
    cp.nome = String.(strip.(string.(cp.nome)))
    bp = read_csv(joinpath(InputFolder, "bankpoints.csv"), ["nome", "z_dtm"])
    z_argine = Dict(String(strip(string(r.nome))) => Float64(r.z_dtm) for r in eachrow(bp))

    senza_geo = setdiff(cp.nome, keys(geo))
    isempty(senza_geo) || stop_with("ERRORE: sezioni di centerpoints.csv non presenti in $NodestringFile: $(join(senza_geo, " "))")
    senza_arg = [n*l for n in cp.nome for l in ("_sx", "_dx") if !haskey(z_argine, n*l)]
    isempty(senza_arg) || stop_with("ERRORE: in bankpoints.csv mancano $(join(senza_arg, " "))")

    # file delle sezioni (prefisso unico per tutte; sezioni divise da muri riunite, vedi leggi_sezioni)
    dati, prefisso, divise, avvisi_lettura = leggi_sezioni(InputFolder, cp.nome)
    u, H5File = beta ? leggi_velocita(InputFolder, NodestringFile, I, cp.nome, dati, divise) : (nothing, nothing)
    println("Input:  $InputFolder ($(nrow(cp)) sezioni, file $(prefisso)<nome>.csv)")
    println("Geometria: $NodestringFile")
    println("Output: $OutputFolder   (stencil_F5 = $stencil_F5, politica contropendenze: $politica_contropendenze)")

    cp.asta = first.(cp.nome, 1)
    lenta, veloce, geometria, topologia, avvisi = DataFrame[], DataFrame[], DataFrame[], DataFrame[], copy(avvisi_lettura)
    err_max = 0.0
    contro_tutte = NamedTuple[]
    asciutte_tutte = NamedTuple[]
    tutte = Dict{String,NamedTuple}()
    nomi_ord = String[]
    nQ0_tot = 0
    n0 = 0
    for asta in sort(unique(cp.asta))
        sez = sort(cp[cp.asta .== asta, :], :s_m)
        nomi, s = sez.nome, Float64.(sez.s_m)
        length(nomi) >= 2 || stop_with("ERRORE: l'asta $asta ha una sola sezione")
        allunique(s) || stop_with("ERRORE: l'asta $asta ha ascisse s_m ripetute")
        res, geom, avv, err, contro, asc, nQ0 = process_reach(nomi, s, dati, geo, z_argine, u)
        append!(contro_tutte, [merge(c, (indice = n0 + c.j,)) for c in contro]); append!(asciutte_tutte, asc)
        nQ0_tot += nQ0
        err_max = max(err_max, err)
        append!(avvisi, "[$asta] " .* avv)
        merge!(tutte, res)
        append!(nomi_ord, nomi)
        for (j, n) in enumerate(nomi)
            push!(lenta, righe_csv(n0 + j, res[n].lenta))
            push!(veloce, righe_csv(n0 + j, res[n].veloce))
        end
        push!(geometria, insertcols(geom, 1, "section" => n0 .+ (1:length(nomi))))
        push!(topologia, DataFrame("section" => n0 .+ (1:length(nomi)), "nome" => nomi, "asta" => asta, "x_coord_[m]" => s))
        @printf("Asta %s: %d sezioni (%d-%d)\n", asta, length(nomi), n0 + 1, n0 + length(nomi))
        n0 += length(nomi)
    end
    @printf("Righe con Q = 0 escluse: %d\n", nQ0_tot)

    politica_contropendenze in (:allarga_stencil, :stop) || stop_with("ERRORE: politica_contropendenze = $politica_contropendenze non implementata")
    # con :stop le contropendenze si scrivono sempre (anche se ci si ferma prima per le righe asciutte)
    if !isempty(contro_tutte) && politica_contropendenze == :stop
        ferma_contropendenze(OutputFolder, caso, contro_tutte; fermati = false)
    end
    isempty(asciutte_tutte) || ferma_asciutte(OutputFolder, caso, asciutte_tutte, length(contro_tutte))
    isempty(contro_tutte) || politica_contropendenze != :stop || ferma_contropendenze(OutputFolder, caso, contro_tutte)
    @printf("Sezioni con iF5 >= 0 a ±%d: %d (fallback alla media dell'asta: %d)\n", stencil_F5, length(contro_tutte), count(c -> c.fallback, contro_tutte))

    mkpath(OutputFolder)
    CSV.write(joinpath(OutputFolder, "tabella_sezioni_lenta.csv"), reduce(vcat, lenta))
    CSV.write(joinpath(OutputFolder, "tabella_sezioni_veloce.csv"), reduce(vcat, veloce))
    CSV.write(joinpath(OutputFolder, "localslope_xcoord.csv"), reduce(vcat, geometria))
    CSV.write(joinpath(OutputFolder, "topologia_sezioni.csv"), reduce(vcat, topologia))
    open(joinpath(OutputFolder, "avvisi.txt"), "w") do io
        foreach(a -> println(io, a), avvisi)
    end
    st = scrivi_report(joinpath(OutputFolder, "report.md"), caso, tutte, nomi_ord, avvisi, nQ0_tot, contro_tutte, H5File)
    println(st)
    verifica_interna(tutte, nomi_ord) || printstyled("ATTENZIONE: verifica interna fallita\n"; color = :red, bold = true)
    @printf("Verifica γ_den = Ks² RH^(4/3)/g: scarto relativo massimo %.1e\n", err_max)
    err_max < 1e-10 || printstyled("ATTENZIONE: le due espressioni di γ_den non coincidono\n"; color = :red, bold = true)

    tipi = ["Reference elevation" => "Reference elevation diversa dalla quota minima",
            "riga SCARTATA" => "righe con livello non crescente dentro una tabella (scartate)",
            "punto aggiunto" => "punti aggiunti nella zona di transizione",
            "stencil allargato" => "sezioni con stencil di iF5 allargato",
            "righe con Q = 0" => "sezioni con righe Q = 0 escluse",
            "Ks=" => "Ks fuori da $(Ks_lim)", "β=" => "β fuori da $(β_lim)", "Q_u = 0" => "righe con Q_u = 0 (β = 1)", "talweg sale" => "talweg che sale verso valle"]
    println("Avvisi: $(length(avvisi)) (tutti in avvisi.txt)")
    for (chiave, descr) in tipi
        c = count(a -> occursin(chiave, a), avvisi)
        c > 0 && @printf("  %5d  %s\n", c, descr)
    end

    if Grafici
        cartella = joinpath(OutputFolder, "grafici")
        mkpath(cartella)
        for (k, n) in enumerate(cp.nome)
            plot_section(tutte[n], n, geo[n], joinpath(cartella, n * ".svg"); beta)
            k % 100 == 0 && println("  grafici: $k / $(nrow(cp))")
        end
        println("Grafici in $cartella")
    end
    @printf("Fatto in %.0f s\n", time() - t0)
end

const USO = "Uso: julia --project=. src/main_engelund_Fr.jl [<caso> [<nodestring> [beta]]]"
length(ARGS) <= 3 || stop_with(USO)
const ARG_BETA = length(ARGS) >= 3 ? lowercase(strip(ARGS[3])) : ""
ARG_BETA in ("", "beta") || stop_with("ERRORE: terzo argomento \"$(ARGS[3])\" non riconosciuto (vuoto oppure \"beta\")\n" * USO)
main(length(ARGS) >= 1 && !isempty(ARGS[1]) ? ARGS[1] : CasoDefault, length(ARGS) >= 2 && !isempty(ARGS[2]) ? ARGS[2] : NodestringDefault, ARG_BETA == "beta")
