#= NODESTRING_MAPPER
    Legge la mesh di calcolo BASEMENT (input/mesh/*computational-mesh.2dm) e costruisce, una volta
    per tutte, la topologia delle sezioni: per ogni nodestring di sezione (nome = una lettera
    maiuscola + 5 cifre, es. B01250) i suoi nodi, la distanza progressiva lungo la nodestring e, per
    ogni coppia di nodi consecutivi (tratto = lato della mesh), i due triangoli che condividono il
    lato, con la loro quota (costante sull'elemento). Il risultato è salvato in
    output/nodestrings/nodestring_piatte_<mesh>.jld2 e basta da solo a ricostruire la geometria delle
    sezioni. Poi trasforma ogni sezione da gradini piatti a tratti inclinati e salva
    output/nodestrings/nodestring_inclinate_<mesh>.jld2 (vedi SEZIONI INCLINATE in fondo).

    <mesh> è il nome del file della mesh senza "computational-mesh.2dm" e senza il separatore finale:
    input/mesh/10_computational-mesh.2dm     -> nodestring_piatte_10.jld2,     nodestring_inclinate_10.jld2
    input/mesh/10_20h_computational-mesh.2dm -> nodestring_piatte_10_20h.jld2, nodestring_inclinate_10_20h.jld2
    (se il nome non finisce con computational-mesh.2dm si usa il nome intero senza .2dm).
    Ogni mesh ha quindi i suoi file e lanciare lo script su una mesh non tocca quelli delle altre.
    Le sezioni di una mesh sono comuni a tutti i casi calcolati su quella mesh (scalini 20, 40, ...).

    Uso:  julia --project=. src/nodestring_mapper.jl [<mesh>.2dm]
          <mesh>.2dm è un file di input/mesh/ (basta il nome; un percorso viene ridotto al nome).
          Senza argomento usa l'unico *.2dm di input/mesh/; se ce n'è più di uno va indicato.

    CONVENZIONI
    - Verso: la nodestring si percorre nell'ordine del file. Nel modello BASEMENT le nodestring di
      sezione hanno upstream_direction = "right": percorrendole monte sta a destra, quindi il primo
      nodo è sulla sponda SINISTRA (guardando verso valle) e la progressiva s cresce verso destra.
      Lo script controlla il verso anche geometricamente con le sezioni vicine della stessa asta
      (si assume che il numero nel nome cresca verso valle) e segnala le sezioni discordi.
    - lato = +1: triangolo a destra del tratto = MONTE (è quello che BASEMENT usa per le grandezze
      integrali della nodestring); lato = -1: triangolo a sinistra = VALLE.
    - (nx, ny) è la normale unitaria al tratto rivolta verso valle (a sinistra del verso di percorrenza).
    - Quota dell'elemento, due formati di mesh accettati (anche misti, elemento per elemento):
      * "computational mesh" (NUM_MATERIALS_PER_ELEM 2): quote dei nodi nulle, quota dell'elemento
        come ultimo valore di E3T (il penultimo è l'indice del materiale);
      * quote sui nodi (NUM_MATERIALS_PER_ELEM 1, es. 10_borgo20_computational-mesh.2dm): E3T ha solo
        il materiale e la quota dell'elemento è la media delle quote dei suoi tre nodi, come fa
        BASEMENT (verificato su scalini_40_borgo20_results.h5: CellsAll/BottomEl coincide esattamente
        con la media dei nodi).

    CONTENUTO DEL FILE JLD2 (solo tipi base: si legge con `using JLD2; d = load(file)`)
    - "meta"     Dict{String,Any}: file della mesh, data, convenzioni, numeri di controllo.
    - "sezioni"  NamedTuple di colonne, una riga per sezione (ordinate per asta e numero):
                 nome, asta, numero, nodi (Vector{Int}), x, y, s (progressiva dei nodi, s[1] = 0),
                 lunghezza, righe (UnitRange delle righe di "tratti" della sezione), n_tratti,
                 verso_ok (controllo geometrico del verso), elementi_nodi (per ogni nodo tutti i
                 triangoli che lo contengono).
    - "tratti"   NamedTuple di colonne, una riga per coppia (tratto, triangolo adiacente), ordinate per
                 sezione, tratto e lato (prima monte poi valle):
                 sezione (indice in "sezioni"), nome, tratto (k: fra il nodo k e k+1), lato (+1/-1),
                 elemento (numero del triangolo nella mesh), nodo1, nodo2, s1, s2, x1, y1, x2, y2,
                 L (lunghezza del tratto), nx, ny, z (quota dell'elemento), materiale, area, xc, yc
                 (baricentro), nodo3, x3, y3 (vertice opposto al tratto), d3 (distanza del vertice
                 opposto dal tratto, > 0).
    - "elementi" Dict{Int,Int} che dà, per ogni triangolo citato, l'indice della sua prima riga in "tratti".

    SEZIONI DIVISE DA MURI (es. B16470 nella mesh 10_borgo20)
    Una sezione può essere spezzata in più nodestring <nome>_1, <nome>_2, ... (es. B16470_1, _2, _3),
    numerate da sinistra a destra, separate da muri (pile, edifici) che la mesh lascia fuori. Le parti
    vengono riunite in una sola sezione <nome>, usata come le altre, come se fra una parte e la
    successiva ci fosse un muro di spessore MURO_SPESSORE = 2 m e indefinitamente alto:
    - in nodestring_piatte i nodi delle parti sono in fila, la progressiva s salta di MURO_SPESSORE
      fra la fine di una parte e l'inizio della successiva e non ci sono tratti a cavallo del muro
      (i tratti sono numerati di seguito, parte dopo parte); la colonna "parti" dà il numero di
      nodi di ogni parte ([n] per le sezioni normali);
    - in nodestring_inclinate il fondo dell'ultimo (primo) elemento di una parte prosegue in piano
      fino alla faccia del muro, poi il muro è una coppia di tratti verticali con la sommità a
      MURO_SOPRA = 1 m sopra il punto più alto della sezione. I punti
      della sommità hanno tratto = 0 ed elemento = 0. Con engelund() i tratti verticali danno solo
      perimetro bagnato (il muro), niente area né larghezza.
    Si controlla che la distanza reale fra le parti sia vicina a MURO_SPESSORE (avviso se differisce
    più di 0.5 m) e che <nome> non esista anche come nodestring intera.

    SEZIONI INCLINATE (nodestring_inclinate_<mesh>.jld2)
    Si usano solo i triangoli di monte. Ogni triangolo diventa un punto (s, z) al centro del suo tratto
    lungo la nodestring, con la quota dell'elemento; fa eccezione il triangolo più basso della sezione
    (a parità di quota il primo da sinistra), che diventa due punti alla stessa quota, a 1/4 e a 3/4
    del suo tratto, così il fondo resta piatto su metà del tratto. La sezione è la spezzata che unisce
    i punti: n_tratti + 1 punti, da s = L1/2 a s = lunghezza - Ln/2 (le due mezze strisce estreme
    restano fuori). Contenuto:
    - "meta"     Dict{String,Any}: come sopra più la descrizione della costruzione.
    - "sezioni"  NamedTuple di colonne, una riga per sezione (stesso ordine di nodestring_piatte):
                 nome, asta, numero, lunghezza (della nodestring), i_fondo (tratto più basso),
                 z_fondo, s, z, x, y (i punti, Vector{Float64}), tratto ed elemento di origine di
                 ogni punto (Vector{Int}).
=#

using JLD2, Printf, Dates

const PATTERN = r"^[A-Z][0-9]{5}$"
const PATTERN_PARTE = r"^([A-Z][0-9]{5})_([0-9]+)$"   # parte di una sezione divisa da muri
const MURO_SPESSORE = 2.0     # [m] spessore dei muri fra le parti di una sezione divisa
const MURO_SOPRA = 1.0        # [m] sommità dei muri sopra il punto più alto della sezione

function stop_with(msg)
    println(stderr, msg)
    exit(1)
end

#= LETTURA DEL FILE 2DM
    Nodi (x, y, z), triangoli (3 nodi, materiale, quota) e nodestring (nome => nodi in ordine). Una
    nodestring può proseguire su più righe NS: finisce col nodo negativo, seguito dal nome.
=#
function read_2dm(path)
    X, Y, ZN = Float64[], Float64[], Float64[]
    tri = NTuple{3,Int}[]
    mat = Int[]
    zel = Float64[]
    strings = Dict{String,Vector{Int}}()
    order = String[]
    cur = Int[]
    for line in eachline(path)
        t = split(line)
        isempty(t) && continue
        if t[1] == "ND"
            parse(Int, t[2]) == length(X) + 1 || error("$path: nodi non numerati in ordine (nodo $(t[2]))")
            push!(X, parse(Float64, t[3])); push!(Y, parse(Float64, t[4]))
            push!(ZN, length(t) >= 5 ? parse(Float64, t[5]) : NaN)
        elseif t[1] == "E3T"
            parse(Int, t[2]) == length(tri) + 1 || error("$path: triangoli non numerati in ordine ($(t[2]))")
            length(t) >= 6 || error("$path: E3T $(t[2]) senza materiale")
            push!(tri, (parse(Int, t[3]), parse(Int, t[4]), parse(Int, t[5])))
            # senza quota dell'elemento (mesh con quote sui nodi) la si calcola dopo dai nodi: NaN per ora
            push!(mat, parse(Int, t[6])); push!(zel, length(t) >= 7 ? parse(Float64, t[7]) : NaN)
        elseif t[1] == "NS"
            fine = false
            for v in t[2:end]
                n = tryparse(Int, v)
                if n === nothing
                    fine || error("$path: nome di nodestring '$v' non preceduto dal nodo finale negativo")
                    haskey(strings, v) && error("$path: nodestring $v ripetuta")
                    strings[v] = cur; push!(order, v)
                    cur = Int[]; fine = false
                else
                    push!(cur, abs(n)); fine = n < 0
                end
            end
        elseif t[1] == "E4Q"
            error("$path: elementi quadrangolari non gestiti (la mesh di BASEMENT è di soli triangoli)")
        end
    end
    isempty(cur) || error("$path: ultima nodestring non chiusa")
    # elementi senza quota: media delle quote dei tre nodi (come BASEMENT)
    dai_nodi = findall(isnan, zel)
    for e in dai_nodi
        zs = (ZN[tri[e][1]], ZN[tri[e][2]], ZN[tri[e][3]])
        any(isnan, zs) && error("$path: E3T $e senza quota e con nodi senza quota")
        zel[e] = sum(zs) / 3
    end
    quota = isempty(dai_nodi) ? "elementi (E3T)" :
            length(dai_nodi) == length(zel) ? "media dei nodi" : "mista: $(length(dai_nodi)) elementi dalla media dei nodi"
    return X, Y, tri, mat, zel, strings, order, quota
end

cross2(ax, ay, bx, by) = ax * by - ay * bx

const ProjectFolder = dirname(@__DIR__)
const InputFolder = joinpath(ProjectFolder, "input", "mesh")
const OutputFolder = joinpath(ProjectFolder, "output", "nodestrings")

# etichetta della mesh usata nei nomi dei file di uscita: "10_computational-mesh.2dm" -> "10"
function etichetta_mesh(nome)
    base = replace(basename(nome), r"\.2dm$" => "")
    tag = rstrip(replace(base, r"computational-mesh$" => ""), ['_', '-', '.', ' '])
    return isempty(tag) ? base : tag
end

function main(args)
    isdir(InputFolder) || stop_with("ERRORE: cartella $InputFolder inesistente")
    if isempty(args)
        meshes = filter(f -> endswith(f, ".2dm"), readdir(InputFolder))
        length(meshes) == 1 || stop_with("ERRORE: in $InputFolder ci sono $(length(meshes)) file .2dm " *
            "($(join(meshes, ", "))): indicare quale usare, es.\n  julia --project=. src/nodestring_mapper.jl $(isempty(meshes) ? "<mesh>.2dm" : meshes[1])")
        MeshName = only(meshes)
    elseif length(args) == 1
        MeshName = basename(args[1])
        endswith(MeshName, ".2dm") || stop_with("ERRORE: $MeshName non è un file .2dm")
    else
        stop_with("Uso: julia --project=. src/nodestring_mapper.jl [<mesh>.2dm]")
    end
    MeshPath = joinpath(InputFolder, MeshName)
    isfile(MeshPath) || stop_with("ERRORE: $MeshPath inesistente (mesh disponibili: " *
        "$(join(filter(f -> endswith(f, ".2dm"), readdir(InputFolder)), ", ")))")
    Tag = etichetta_mesh(MeshName)
    println("Mesh: $MeshPath  ->  etichetta \"$Tag\"")

    t0 = time()
    println("Lettura di $MeshPath ...")
    X, Y, tri, mat, zel, strings, order, quota = read_2dm(MeshPath)
    @printf("  %d nodi, %d triangoli, %d nodestring (%.1f s); quota degli elementi: %s\n",
            length(X), length(tri), length(order), time() - t0, quota)

    # sezioni: nome lettera + 5 cifre, ordinate per asta e numero
    # sezioni divise da muri: <nome>_1, <nome>_2, ... riunite in <nome> (vedi SEZIONI DIVISE)
    divise = Dict{String,Vector{String}}()
    for n in order
        m = match(PATTERN_PARTE, n)
        m === nothing || push!(get!(divise, m[1], String[]), n)
    end
    for (b, ps) in divise
        sort!(ps; by = p -> parse(Int, match(PATTERN_PARTE, p)[2]))
        [parse(Int, match(PATTERN_PARTE, p)[2]) for p in ps] == 1:length(ps) ||
            stop_with("ERRORE: le parti di $b non sono numerate 1, 2, ...: $(join(ps, " "))")
        length(ps) >= 2 || stop_with("ERRORE: $b ha una sola parte ($(only(ps)))")
        haskey(strings, b) && stop_with("ERRORE: $b esiste sia intera sia divisa in parti ($(join(ps, " ")))")
    end
    parti_di(n) = haskey(divise, n) ? [strings[p] for p in divise[n]] : [strings[n]]
    nomi = sort([filter(n -> occursin(PATTERN, n), order); collect(keys(divise))]; by = n -> (n[1], parse(Int, n[2:end])))
    isempty(nomi) && stop_with("ERRORE: nessuna nodestring di sezione in $MeshPath")
    scartate = filter(n -> !occursin(PATTERN, n) && !occursin(PATTERN_PARTE, n), order)
    println("  $(length(nomi)) nodestring di sezione, $(length(scartate)) altre ignorate")
    for b in sort(collect(keys(divise)))
        println("  $b divisa in $(length(divise[b])) parti da muri di $MURO_SPESSORE m: $(join(divise[b], " "))")
    end

    # lati e nodi richiesti -> triangoli che li contengono (un solo passaggio sui triangoli)
    edges = Dict{Tuple{Int,Int},Vector{Int}}()
    node_el = Dict{Int,Vector{Int}}()
    for n in nomi, ns in parti_di(n)
        length(ns) >= 2 || stop_with("ERRORE: la nodestring $n ha meno di due nodi")
        all(1 .<= ns .<= length(X)) || stop_with("ERRORE: la nodestring $n cita nodi inesistenti")
        for (p, q) in zip(ns[1:end-1], ns[2:end]); edges[minmax(p, q)] = Int[]; end
        for p in ns; node_el[p] = Int[]; end
    end
    for n in nomi
        allunique(reduce(vcat, parti_di(n))) || stop_with("ERRORE: la nodestring $n passa due volte per lo stesso nodo")
    end
    for (e, (a, b, c)) in enumerate(tri)
        for (p, q) in ((a, b), (b, c), (c, a))
            v = get(edges, minmax(p, q), nothing)
            v === nothing || push!(v, e)
        end
        for p in (a, b, c)
            v = get(node_el, p, nothing)
            v === nothing || push!(v, e)
        end
    end

    # colonne di "tratti"
    T = (sezione = Int[], nome = String[], tratto = Int[], lato = Int[], elemento = Int[],
         nodo1 = Int[], nodo2 = Int[], s1 = Float64[], s2 = Float64[],
         x1 = Float64[], y1 = Float64[], x2 = Float64[], y2 = Float64[],
         L = Float64[], nx = Float64[], ny = Float64[], z = Float64[], materiale = Int[], area = Float64[],
         xc = Float64[], yc = Float64[], nodo3 = Int[], x3 = Float64[], y3 = Float64[], d3 = Float64[])
    S = (nome = String[], asta = String[], numero = Int[], nodi = Vector{Int}[], x = Vector{Float64}[],
         y = Vector{Float64}[], s = Vector{Float64}[], lunghezza = Float64[], righe = UnitRange{Int}[],
         n_tratti = Int[], verso_ok = Bool[], elementi_nodi = Vector{Vector{Int}}[], parti = Vector{Int}[])
    avvisi = String[]

    for (j, n) in enumerate(nomi)
        parti = parti_di(n)
        ns = reduce(vcat, parti)
        xs, ys = X[ns], Y[ns]
        # progressiva: lungo ogni parte, più MURO_SPESSORE fra la fine di una parte e l'inizio della successiva
        s = Float64[]
        for (ip, pn) in enumerate(parti)
            s0 = ip == 1 ? 0.0 : s[end] + MURO_SPESSORE
            if ip > 1
                gap = hypot(X[pn[1]] - xs[length(s)], Y[pn[1]] - ys[length(s)])
                abs(gap - MURO_SPESSORE) > 0.5 && push!(avvisi, @sprintf("%s: distanza reale fra la parte %d e la %d %.2f m, muro di %.1f m",
                                                                        n, ip - 1, ip, gap, MURO_SPESSORE))
            end
            append!(s, s0 .+ [0.0; cumsum(hypot.(diff(X[pn]), diff(Y[pn])))])
        end
        fine_parte = cumsum(length.(parti))           # indice dell'ultimo nodo di ogni parte
        primo = length(T.sezione) + 1
        kt = 0                                        # numero del tratto, di seguito sulle parti
        for k in 1:length(ns)-1
            k in fine_parte && continue               # fra due parti c'è il muro, non un tratto
            kt += 1
            p, q = ns[k], ns[k+1]
            dx, dy = xs[k+1] - xs[k], ys[k+1] - ys[k]
            L = hypot(dx, dy)
            L > 0 || stop_with("ERRORE: $n tratto $kt di lunghezza nulla")
            nx, ny = -dy / L, dx / L                     # normale a sinistra del verso = verso valle
            lato_el = edges[minmax(p, q)]
            isempty(lato_el) && stop_with("ERRORE: $n, i nodi $p-$q (tratto $kt) non sono un lato della mesh")
            length(lato_el) > 2 && stop_with("ERRORE: $n, il lato $p-$q appartiene a più di due triangoli")
            righe_k = Tuple{Int,Int}[]                   # (lato, elemento)
            for e in lato_el
                (a, b, c) = tri[e]
                r = a ∉ (p, q) ? a : b ∉ (p, q) ? b : c
                lato = cross2(dx, dy, X[r] - xs[k], Y[r] - ys[k]) < 0 ? 1 : -1   # a destra = monte
                push!(righe_k, (lato, e))
            end
            length(unique(first.(righe_k))) == length(righe_k) ||
                stop_with("ERRORE: $n tratto $kt, i due triangoli stanno dalla stessa parte (mesh non valida)")
            length(righe_k) == 1 &&
                push!(avvisi, "$n tratto $kt (nodi $p-$q): lato di bordo, solo il triangolo di " *
                              (righe_k[1][1] == 1 ? "monte" : "valle"))
            for (lato, e) in sort(righe_k; rev = true)  # prima monte (+1) poi valle (-1)
                (a, b, c) = tri[e]
                r = a ∉ (p, q) ? a : b ∉ (p, q) ? b : c
                area = abs(cross2(X[b] - X[a], Y[b] - Y[a], X[c] - X[a], Y[c] - Y[a])) / 2
                d3 = abs(cross2(dx, dy, X[r] - xs[k], Y[r] - ys[k])) / L
                push!(T.sezione, j); push!(T.nome, n); push!(T.tratto, kt); push!(T.lato, lato)
                push!(T.elemento, e); push!(T.nodo1, p); push!(T.nodo2, q)
                push!(T.s1, s[k]); push!(T.s2, s[k+1])
                push!(T.x1, xs[k]); push!(T.y1, ys[k]); push!(T.x2, xs[k+1]); push!(T.y2, ys[k+1])
                push!(T.L, L); push!(T.nx, nx); push!(T.ny, ny)
                push!(T.z, zel[e]); push!(T.materiale, mat[e]); push!(T.area, area)
                push!(T.xc, (X[a] + X[b] + X[c]) / 3); push!(T.yc, (Y[a] + Y[b] + Y[c]) / 3)
                push!(T.nodo3, r); push!(T.x3, X[r]); push!(T.y3, Y[r]); push!(T.d3, d3)
            end
        end
        push!(S.nome, n); push!(S.asta, n[1:1]); push!(S.numero, parse(Int, n[2:end]))
        push!(S.nodi, ns); push!(S.x, xs); push!(S.y, ys); push!(S.s, s); push!(S.lunghezza, s[end])
        push!(S.righe, primo:length(T.sezione)); push!(S.n_tratti, kt)
        push!(S.verso_ok, true)
        push!(S.elementi_nodi, [sort(node_el[p]) for p in ns])
        push!(S.parti, length.(parti))
    end

    # controllo geometrico del verso: la direzione verso valle (dal punto medio della sezione
    # precedente a quello della successiva, stessa asta) deve stare a sinistra del verso di percorrenza
    mid(j) = ((S.x[j][1] + S.x[j][end]) / 2, (S.y[j][1] + S.y[j][end]) / 2)
    for j in eachindex(S.nome)
        prev = j > 1 && S.asta[j-1] == S.asta[j] ? j - 1 : j
        next = j < length(S.nome) && S.asta[j+1] == S.asta[j] ? j + 1 : j
        prev == next && continue
        (xa, ya), (xb, yb) = mid(prev), mid(next)
        d = (S.x[j][end] - S.x[j][1], S.y[j][end] - S.y[j][1])
        if cross2(d..., xb - xa, yb - ya) <= 0
            S.verso_ok[j] = false
            push!(avvisi, "$(S.nome[j]): verso discorde con le sezioni vicine (monte non a destra?)")
        end
    end

    elementi = Dict{Int,Int}()
    for (i, e) in enumerate(T.elemento); get!(elementi, e, i); end

    meta = Dict{String,Any}(
        "mesh" => MeshName,
        "etichetta" => Tag,
        "mesh_bytes" => filesize(MeshPath),
        "mesh_mtime" => string(unix2datetime(mtime(MeshPath))),
        "creato" => string(now()),
        "n_nodi_mesh" => length(X),
        "quota_elementi" => quota,
        "n_elementi_mesh" => length(tri),
        "n_sezioni" => length(S.nome),
        "n_tratti" => sum(S.n_tratti),
        "n_righe_tratti" => length(T.sezione),
        "convenzioni" => "Nodestring percorsa nell'ordine del file (upstream_direction = right): primo nodo in " *
            "sponda sinistra guardando verso valle, s cresce verso destra. lato=+1 triangolo a destra = monte " *
            "(usato da BASEMENT per le grandezze integrali), lato=-1 a sinistra = valle. (nx,ny) normale verso " *
            "valle. z = quota dell'elemento (costante sul triangolo). Righe di 'tratti' ordinate per sezione, " *
            "tratto, lato (monte prima). Sezioni divise da muri (<nome>_1, _2, ...): parti in fila, s salta " *
            "di $MURO_SPESSORE m fra le parti, nessun tratto a cavallo del muro; colonna 'parti' = nodi per parte.",
        "sezioni_divise" => Dict(b => divise[b] for b in keys(divise)),
        "muro_spessore" => MURO_SPESSORE,
        "avvisi" => avvisi)

    mkpath(OutputFolder)
    out = joinpath(OutputFolder, "nodestring_piatte_$Tag.jld2")
    jldsave(out; meta, sezioni = S, tratti = T, elementi)

    I, pari = inclina(S, T)
    meta_i = Dict{String,Any}(k => meta[k] for k in ("mesh", "etichetta", "mesh_bytes", "mesh_mtime", "creato", "n_sezioni",
                                                     "quota_elementi", "sezioni_divise", "muro_spessore"))
    meta_i["muro_sopra"] = MURO_SOPRA
    meta_i["origine"] = "nodestring_piatte_$Tag.jld2, solo triangoli di monte"
    meta_i["costruzione"] = "un punto per triangolo di monte al centro del tratto (quota dell'elemento); il " *
        "triangolo più basso (a parità il primo da sinistra) dà due punti a 1/4 e 3/4 del tratto. " *
        "Sezione = spezzata fra i punti, s dalla sponda sinistra come in nodestring_piatte. Sezioni divise: " *
        "fondo in piano fino alla faccia del muro, muro = due tratti verticali con sommità a $MURO_SOPRA m sopra " *
        "il punto più alto della sezione (punti della sommità con tratto = 0, elemento = 0)."
    meta_i["sezioni_fondo_pari"] = pari
    out_i = joinpath(OutputFolder, "nodestring_inclinate_$Tag.jld2")
    jldsave(out_i; meta = meta_i, sezioni = I)

    # riepilogo
    for a in unique(S.asta)
        idx = findall(==(a), S.asta)
        @printf("  asta %s: %d sezioni (%s ... %s), lunghezza media %.1f m, %.1f tratti/sezione\n", a,
            length(idx), S.nome[idx[1]], S.nome[idx[end]], sum(S.lunghezza[idx]) / length(idx),
            sum(S.n_tratti[idx]) / length(idx))
    end
    nb = count(==(1), T.lato); nv = count(==(-1), T.lato)
    @printf("  %d tratti: %d triangoli di monte, %d di valle\n", meta["n_tratti"], nb, nv)
    println("  verso discorde in $(count(!, S.verso_ok)) sezioni")
    if !isempty(avvisi)
        println("AVVISI ($(length(avvisi))):")
        foreach(a -> println("  ", a), first(avvisi, 30))
        length(avvisi) > 30 && println("  ... (tutti in meta[\"avvisi\"])")
    end
    isempty(pari) || println("  $(length(pari)) sezioni con più tratti alla quota minima (usato il primo): ",
                             join(first(pari, 10), " "), length(pari) > 10 ? " ..." : "")
    @printf("Scritti %s e %s (%.1f s)\n", out, out_i, time() - t0)
end

#= SEZIONI INCLINATE
    Dai gradini piatti (triangoli di monte) ai punti della spezzata: vedi l'intestazione.
    Restituisce le colonne delle sezioni e i nomi di quelle con più tratti alla quota minima.
=#
function inclina(S, T)
    I = (nome = String[], asta = String[], numero = Int[], lunghezza = Float64[], i_fondo = Int[],
         z_fondo = Float64[], s = Vector{Float64}[], z = Vector{Float64}[], x = Vector{Float64}[],
         y = Vector{Float64}[], tratto = Vector{Int}[], elemento = Vector{Int}[])
    pari = String[]
    for j in eachindex(S.nome)
        r = filter(i -> T.lato[i] == 1, collect(S.righe[j]))
        T.tratto[r] == 1:S.n_tratti[j] || error("$(S.nome[j]): manca un triangolo di monte")
        zf = minimum(T.z[r])
        kf = findfirst(i -> T.z[i] == zf, r)
        count(i -> T.z[i] == zf, r) > 1 && push!(pari, S.nome[j])
        s, z, x, y, tr, el = Float64[], Float64[], Float64[], Float64[], Int[], Int[]
        punto!(ss, zz, xx, yy, t, e) = (push!(s, ss); push!(z, zz); push!(x, xx); push!(y, yy); push!(tr, t); push!(el, e))
        # sezioni divise: ultimo tratto di ogni parte tranne l'ultima (poi c'è un muro)
        prima_del_muro = cumsum(S.parti[j] .- 1)[1:end-1]
        zmuro = maximum(T.z[r]) + MURO_SOPRA
        for (k, i) in enumerate(r)
            if k - 1 in prima_del_muro               # primo tratto dopo un muro: muro e fondo in piano dalla faccia
                punto!(T.s1[i], zmuro, T.x1[i], T.y1[i], 0, 0)
                punto!(T.s1[i], T.z[i], T.x1[i], T.y1[i], k, T.elemento[i])
            end
            for f in (k == kf ? (0.25, 0.75) : (0.5,))
                punto!(T.s1[i] + f * (T.s2[i] - T.s1[i]), T.z[i], T.x1[i] + f * (T.x2[i] - T.x1[i]),
                       T.y1[i] + f * (T.y2[i] - T.y1[i]), k, T.elemento[i])
            end
            if k in prima_del_muro                   # ultimo tratto prima di un muro: fondo in piano fino alla faccia, poi muro
                punto!(T.s2[i], T.z[i], T.x2[i], T.y2[i], k, T.elemento[i])
                punto!(T.s2[i], zmuro, T.x2[i], T.y2[i], 0, 0)
            end
        end
        push!(I.nome, S.nome[j]); push!(I.asta, S.asta[j]); push!(I.numero, S.numero[j])
        push!(I.lunghezza, S.lunghezza[j]); push!(I.i_fondo, kf); push!(I.z_fondo, zf)
        push!(I.s, s); push!(I.z, z); push!(I.x, x); push!(I.y, y); push!(I.tratto, tr); push!(I.elemento, el)
    end
    return I, pari
end

main(ARGS)
