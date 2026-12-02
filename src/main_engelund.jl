#= MAIN_ENGELUND
    Tabelle delle sezioni per il modello 1D con il metodo di Engelund (fase 2 degli script _EN).

    La geometria di ogni sezione è la spezzata inclinata di output/nodestrings/nodestring_inclinate.jld2
    (fase 1, nodestring_mapper.jl). Livelli e portate sono quelli degli scalini BASEMENT, letti dai
    file delle sezioni del caso. Per ogni sezione e per ogni scalino (WSE crescente):
    - geometria con Engelund, pannello per pannello (tratto fra due punti della spezzata): area Ω,
      contorno bagnato p, larghezza in superficie W, raggio idraulico RH = Ω/p;
    - β = 1, deliberatamente (nessun calcolo);
    - per l'intera sezione, con la portata dello scalino e la pendenza del pelo libero S = dWSE/ds
      (NEGATIVA quando il livello scende verso valle, la stessa convenzione di local_slope):
          γ_den = Q² / (g Ω² |S|) = Q² / (g Ω² (-S))
      equivalente a γ_den = Ks² RH^(4/3) / g con il Ks equivalente di Manning/Strickler
          Ks² = Q² / (Ω² RH^(4/3) |S|)
      (lo script verifica che le due espressioni coincidano; Ks compare solo nei grafici).
    γ_den è l'ex jden degli script _BM (rinominato per non confonderli): il termine d'attrito del
    modello 1D è j = u|u| / (g γ_den).

    Uso:  julia --project=. src/main_engelund.jl [<caso>]        (predefinito Brenta_completo_40)
    Legge input/<caso>/ (centerpoints.csv, bankpoints.csv, <prefisso><nome>.csv) e
    output/nodestrings/nodestring_inclinate.jld2; scrive in output/<caso>_EN/:
    tabella_sezioni.csv, localslope_xcoord.csv, topologia_sezioni.csv, avvisi.txt, report.md
    (righe scartate), grafici/<nome>.svg.
=#

using JLD2, CSV, DataFrames, Plots, Plots.Measures, Printf, Dates

const ProjectFolder = dirname(@__DIR__)
const CasoDefault = "Brenta_completo_40"
const NodestringFile = joinpath(ProjectFolder, "output", "nodestrings", "nodestring_inclinate.jld2")
const Grafici = true            # false: salta i grafici per sezione (sono la parte lenta)
const g = 9.81                  # [m/s²]
const tol_zref = 1e-3           # [m], scarto tollerato fra Reference elevation e quota minima della sezione
const Ks_lim = (10.0, 50.0)     # [m^(1/3)/s], limiti di plausibilità di Ks (solo avvisi)
# righe asciutte (come negli script _BM): tirante e Ks della prima riga ricostruita
const h_dry = 0.01              # [m]
const Ks_dry = 20.0             # [m^(1/3)/s]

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
function slope(y, x)
    d = similar(y)
    @. d[1:end-1] = (y[2:end] - y[1:end-1]) / (x[2:end] - x[1:end-1])
    d[end] = d[end-1]
    return d
end

#= PENDENZA DEL PELO LIBERO LUNGO L'ASTA (come negli script _BM)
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

#= PENDENZE NON NEGATIVE: CONTROPENDENZE (come fix_slope! degli script _BM)
    Una pendenza S ≥ 0 (o non definita) è un livello che non scende verso valle: γ_den verrebbe
    negativo o infinito. S viene interpolata in WSE fra i livelli validi (S < 0) più vicini della
    stessa sezione; con un solo livello valido si prende quello; senza nessuno la pendenza media del
    fondo dell'asta (i_fondo, negativa). Ogni sostituzione è segnalata.
=#
function fix_slope!(S, WSE, wet, nomi, i_fondo)
    avvisi = String[]
    nl, ns = size(S)
    orig = copy(S)
    for j in 1:ns, k in 1:nl
        (wet[k, j] && !(orig[k, j] < 0.0)) || continue
        ok(m) = wet[m, j] && orig[m, j] < 0.0
        b = findfirst(ok, k+1:nl); b = b === nothing ? nothing : k + b
        a = findlast(ok, 1:k-1)
        if a !== nothing && b !== nothing
            θ = WSE[a, j] < WSE[k, j] < WSE[b, j] ? (WSE[k, j] - WSE[a, j]) / (WSE[b, j] - WSE[a, j]) : (k - a) / (b - a)
            nuova, da = orig[a, j] + θ * (orig[b, j] - orig[a, j]), "interpolata fra le righe $a e $b"
        elseif a !== nothing || b !== nothing
            m = something(a, b)
            nuova, da = orig[m, j], "presa dalla riga $m"
        elseif i_fondo < 0.0
            nuova, da = i_fondo, "pendenza media del fondo"
        else
            stop_with("ERRORE: la sezione $(nomi[j]) non ha nessuna pendenza negativa e la pendenza media del fondo " *
                      "dell'asta non è negativa: controllare che s_m cresca verso valle")
        end
        push!(avvisi, @sprintf("%-6s riga %2d  WSE=%8.3f  S=%+.6f non negativa (contropendenza), sostituita con %+.6f (%s)",
            nomi[j], k, WSE[k, j], orig[k, j], nuova, da))
        S[k, j] = nuova
    end
    return avvisi
end

#= ELABORAZIONE DI UN'ASTA
    nomi: sezioni ordinate da monte verso valle (s_m crescente). Restituisce per ogni sezione la
    tabella completa, la geometria longitudinale e gli avvisi.
=#
function process_reach(nomi, s, dati, geo, z_argine)
    avvisi = String[]
    nl = nrow(dati[nomi[1]])
    all(nrow(dati[n]) == nl for n in nomi) || stop_with("ERRORE: i file delle sezioni non hanno tutti lo stesso numero di righe")
    WSE = reduce(hcat, [dati[n][!, COL_WSE] for n in nomi])
    Q   = reduce(hcat, [dati[n][!, COL_Q] for n in nomi])
    A   = reduce(hcat, [dati[n][!, COL_A] for n in nomi])
    wet = A .> 0.0

    # quota più bassa della sezione (geometria) e controllo con la Reference elevation di BASEMENT
    talweg = [geo[n].z_fondo for n in nomi]
    for (j, n) in enumerate(nomi)
        k1 = findfirst(wet[:, j])
        k1 === nothing && stop_with("ERRORE: la sezione $n è asciutta in tutti gli scalini")
        findfirst(!, wet[k1:end, j]) === nothing ||
            stop_with("ERRORE: la sezione $n torna asciutta dopo il primo scalino bagnato ($k1)")
        zr = unique(dati[n][wet[:, j], COL_ZREF])
        for z in zr
            abs(z - talweg[j]) <= tol_zref || push!(avvisi, @sprintf("%-6s Reference elevation %.3f diversa dalla quota minima della sezione %.3f (scarto %+.3f m)",
                n, z, talweg[j], z - talweg[j]))
        end
        WSE[.!wet[:, j], j] .= talweg[j]        # righe asciutte: BASEMENT scrive 0
    end
    # pendenza media del fondo sull'intera asta, negativa se il fondo scende verso valle
    i_media = (talweg[end] - talweg[1]) / (s[end] - s[1])
    i_media < 0 || push!(avvisi, @sprintf("%-6s il talweg sale da monte (%.2f) a valle (%.2f)", nomi[end], talweg[1], talweg[end]))

    S = free_surface_slope(WSE, wet, s)
    append!(avvisi, fix_slope!(S, WSE, wet, nomi, -abs(i_media)))

    # ΔQ con la sezione a monte, allo stesso scalino (0 nella prima e se una delle due è asciutta)
    ΔQ = zeros(size(Q))
    for j in 2:length(nomi), k in 1:nl
        (wet[k, j] && wet[k, j-1]) && (ΔQ[k, j] = Q[k, j] - Q[k, j-1])
    end

    # pendenza locale del fondo, negativa se scende verso valle; nell'ultima sezione la media dell'asta
    local_slope = vec(free_surface_slope(permutedims(talweg), trues(1, length(nomi)), s))
    local_slope[end] = i_media

    tabelle = Dict{String,DataFrame}()
    err_γ = 0.0
    scarti = Tuple{String,Vector{String}}[]      # (sezione, righe del report delle righe scartate)
    for (j, n) in enumerate(nomi)
        sz, zz = geo[n].s, geo[n].z
        k1 = findfirst(wet[:, j])
        η = WSE[:, j]
        Sj = S[:, j]
        # ultima sezione dell'asta: condizione di uscita del modello 1D con la pendenza media del fondo
        j == length(nomi) && (Sj = fill(-abs(i_media), nl))
        Ω, p, W = zeros(nl), zeros(nl), zeros(nl)
        Ks, γ, Qk = fill(NaN, nl), fill(NaN, nl), copy(Q[:, j])
        ricostruita = falses(nl)
        for k in k1:nl
            Ω[k], p[k], W[k] = engelund(sz, zz, η[k])
            Ω[k] > 0 || stop_with("ERRORE: $n scalino $k, WSE $(η[k]) non bagna la spezzata (Ω = 0)")
            RH = Ω[k] / p[k]
            γ[k] = Qk[k]^2 / (g * Ω[k]^2 * (-Sj[k]))
            Ks[k] = sqrt(Qk[k]^2 / (Ω[k]^2 * cbrt(RH)^4 * (-Sj[k])))
            err_γ = max(err_γ, abs(Ks[k]^2 * cbrt(RH)^4 / g / γ[k] - 1))
        end
        # righe asciutte: livello h_dry sopra il fondo nella prima, poi interpolato fino al primo
        # scalino bagnato; geometria esatta (Engelund); Ks interpolato da Ks_dry a quello del primo scalino
        for k in 1:k1-1
            θ = (k - 1) / (k1 - 1)
            η[k] = talweg[j] + h_dry + θ * (η[k1] - talweg[j] - h_dry)
            Ω[k], p[k], W[k] = engelund(sz, zz, η[k])
            Ks[k] = Ks_dry + θ * (Ks[k1] - Ks_dry)
            RH = Ω[k] / p[k]
            γ[k] = Ks[k]^2 * cbrt(RH)^4 / g
            Sj[k] = NaN; Qk[k] = Ks[k] * Ω[k] * cbrt(RH)^2 * sqrt(-Sj[k1])   # solo per i grafici
            ricostruita[k] = true
        end
        # livelli strettamente crescenti per il modello 1D
        tieni = [k == 1 || η[k] > maximum(η[1:k-1]) for k in 1:nl]
        for k in findall(.!tieni)
            push!(avvisi, @sprintf("%-6s riga %2d  WSE=%8.3f  Q=%7.3f  livello non crescente: riga scartata", n, k, η[k], Qk[k]))
        end
        any(.!tieni) && push!(scarti, (n, report_scarti(η, Q[:, j], wet[:, j], tieni)))
        RH = Ω ./ p
        t = DataFrame(; WSE = η, Q = Qk, Ω, p, W, RH, S = Sj, Ks, γ_den = γ, ΔQ = ΔQ[:, j],
                      ricostruita, A_BM = A[:, j])[tieni, :]
        t.β = ones(nrow(t))
        for c in ("Ω", "β", "γ_den", "W", "RH", "ΔQ")
            t[!, c*"_s"] = slope(t[!, c], t.WSE)
        end
        for k in findall(.!t.ricostruita)
            Ks_lim[1] <= t.Ks[k] <= Ks_lim[2] || push!(avvisi, @sprintf("%-6s WSE=%8.3f  Q=%7.3f  Ks=%.2f", n, t.WSE[k], t.Q[k], t.Ks[k]))
        end
        tabelle[n] = t
    end
    geometria = DataFrame("local_slope" => local_slope, "x_coord_[m]" => s, "talweg_[m]" => talweg,
        "argine_dx_[m]" => [z_argine[n*"_dx"] for n in nomi], "argine_sx_[m]" => [z_argine[n*"_sx"] for n in nomi])
    return tabelle, geometria, avvisi, err_γ, scarti
end

#= REPORT DELLE RIGHE SCARTATE DI UNA SEZIONE
    Per ogni gruppo di righe scartate mostra le 3 righe precedenti, le scartate e la successiva
    tenuta, con livello e portata BASEMENT, le variazioni rispetto alla riga prima e il motivo.
    Una riga è scartata se il suo livello non supera il massimo dei livelli precedenti (il modello 1D
    vuole WSE strettamente crescenti): si indica quale riga ha quel massimo e se la portata cresce
    (il livello scende o resta fermo mentre la portata aumenta: tipico di un cambio di regime della
    corrente) o diminuisce.
=#
function report_scarti(η, Q, wet, tieni)
    nl = length(η)
    out = String[]
    da_mostrare = falses(nl)
    for k in findall(.!tieni)
        da_mostrare[max(1, k - 3):k] .= true
        kn = findnext(tieni, k + 1); kn === nothing || (da_mostrare[kn] = true)
    end
    push!(out, "| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |")
    push!(out, "|--:|--:|--:|--:|--:|---|")
    prec = 0
    for k in findall(da_mostrare)
        prec != 0 && k > prec + 1 && push!(out, "| … | | | | | |")
        dη = k > 1 ? @sprintf("%+.3f", η[k] - η[k-1]) : ""
        dQ = k > 1 ? @sprintf("%+.3f", Q[k] - Q[k-1]) : ""
        if tieni[k]
            esito = wet[k] ? "tenuta" : "tenuta (asciutta in BASEMENT, ricostruita)"
            push!(out, @sprintf("| %d | %.3f | %.3f | %s | %s | %s |", k, η[k], wet[k] ? Q[k] : 0.0, dη, dQ, esito))
        else
            km = argmax(η[1:k-1])
            esito = @sprintf("**scartata**: WSE non supera il massimo precedente %.3f m (scalino %d, Q %.3f m³/s); %s",
                η[km], km, Q[km], Q[k] > Q[km] ? "la portata invece è maggiore" : "anche la portata non cresce")
            push!(out, @sprintf("| **%d** | **%.3f** | **%.3f** | %s | %s | %s |", k, η[k], Q[k], dη, dQ, esito))
        end
        prec = k
    end
    return out
end

#= GRAFICO DI UNA SEZIONE
    Sezione inclinata con i livelli degli scalini, poi tutte le grandezze in funzione del livello.
    Le righe asciutte ricostruite sono segnate con un cerchio vuoto.
=#
function plot_section(t, n, geo, path)
    r = t.ricostruita
    common = (legend = false, titlefontsize = 9, tickfontsize = 6, guidefontsize = 7, ylabel = "WSE [m]")
    function pannello(x, titolo, xlabel; extra = nothing)
        p = plot(; title = titolo, xlabel, common...)
        extra === nothing || plot!(p, extra...; color = :gray60, ls = :dash, lw = 1)
        plot!(p, x, t.WSE; color = :black, lw = 1.2, marker = :circle, ms = 2, msw = 0)
        any(r) && scatter!(p, x[r], t.WSE[r]; color = :white, markerstrokecolor = :red, ms = 3)
        return p
    end
    sez = plot(geo.s, geo.z; title = "$n  sezione inclinata", xlabel = "s dalla sponda sinistra [m]",
               color = :blue, lw = 1.5, marker = :circle, ms = 2, msw = 0, common..., ylabel = "z [m]")
    hline!(sez, t.WSE; color = :steelblue, alpha = 0.25, lw = 0.5)
    pannelli = [
        sez,
        pannello(t.Q, "Portata Q (BASEMENT)", "Q [m³/s]"),
        pannello(t.Ω, "Area Ω (nero), Ω BASEMENT (tratt.)", "Ω [m²]"; extra = (t.A_BM[.!r], t.WSE[.!r])),
        pannello(t.p, "Contorno bagnato p", "p [m]"),
        pannello(t.W, "Larghezza W", "W [m]"),
        pannello(t.RH, "Raggio idraulico RH = Ω/p", "RH [m]"),
        pannello(t.S, "Pendenza del pelo libero S (< 0 in discesa)", "S [-]"),
        pannello(t.Ks, "Ks equivalente", "Ks [m^(1/3)/s]"),
        pannello(t.γ_den, "γ_den = Q²/(g Ω² |S|)", "γ_den [m]"),
    ]
    fig = plot(pannelli...; layout = (3, 3), size = (1300, 1100), left_margin = 4mm, bottom_margin = 3mm,
               plot_title = "$n - Engelund (cerchi rossi: righe asciutte ricostruite)", plot_titlefontsize = 10)
    savefig(fig, path)
end

# report.md: tutte le righe scartate, sezione per sezione (vedi report_scarti), in Markdown
function scrivi_report(path, caso, scarti, avvisi, nsez)
    nrighe = count(a -> occursin("livello non crescente", a), avvisi)
    nscartate(righe) = count(r -> occursin("**scartata**", r), righe)
    tutte = reduce(vcat, last.(scarti); init = String[])
    nQ = count(r -> occursin("**scartata**", r) && occursin("portata invece è maggiore", r), tutte)
    open(path, "w") do io
        println(io, """
            # Righe scartate: `$caso`

            Generato da `src/main_engelund.jl` il $(Dates.format(now(), "yyyy-mm-dd HH:MM")).

            Il modello 1D vuole livelli (WSE) strettamente crescenti in ogni tabella. Una riga (scalino di
            portata BASEMENT) è **scartata** se il suo livello non supera il massimo dei livelli delle righe
            precedenti della stessa sezione. Livelli e portate sono quelli dei file BASEMENT; le righe
            asciutte iniziali sono ricostruite (non scartate) e qui hanno portata 0.

            Per ogni gruppo di righe scartate sono riportate le 3 righe precedenti e la successiva tenuta.
            ΔWSE e ΔQ sono le variazioni rispetto allo scalino precedente; `…` separa gruppi lontani.

            ## Riepilogo

            - Righe scartate: **$nrighe** in **$(length(scarti))** sezioni su $nsez
            - con portata maggiore di quella della riga di livello massimo (il livello non sale mentre la
              portata cresce): **$nQ**
            - con portata non maggiore: **$(nrighe - nQ)**

            | Sezione | Righe scartate |
            |---|--:|""")
        for (n, righe) in scarti
            println(io, "| [$n](#$(lowercase(n))) | $(nscartate(righe)) |")
        end
        println(io, "\n## Dettaglio per sezione")
        for (n, righe) in scarti
            k = nscartate(righe)
            println(io, "\n### $n\n\n", k, k == 1 ? " riga scartata" : " righe scartate", "\n")
            foreach(r -> println(io, r), righe)
        end
    end
    println("Report delle righe scartate: $path")
end

function main(caso)
    t0 = time()
    InputFolder = joinpath(ProjectFolder, "input", caso)
    OutputFolder = joinpath(ProjectFolder, "output", caso * "_EN")
    isdir(InputFolder) || stop_with("ERRORE: cartella $InputFolder inesistente")
    isfile(NodestringFile) || stop_with("ERRORE: $NodestringFile inesistente: lanciare prima src/nodestring_mapper.jl")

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

    # prefisso dei file delle sezioni: unico per tutte
    files = readdir(InputFolder)
    prefissi = Set(f[1:end-length(n)-4] for n in cp.nome for f in files if endswith(f, n * ".csv") && f != n * ".csv")
    length(prefissi) == 1 || stop_with("ERRORE: prefissi dei file delle sezioni non univoci: $(collect(prefissi))")
    prefisso = only(prefissi)
    mancanti = [n for n in cp.nome if !isfile(joinpath(InputFolder, prefisso * n * ".csv"))]
    isempty(mancanti) || stop_with("ERRORE: mancano i file delle sezioni $(join(mancanti, " "))")
    dati = Dict(n => read_csv(joinpath(InputFolder, prefisso * n * ".csv"), [COL_WSE, COL_Q, COL_A, COL_ZREF]) for n in cp.nome)
    println("Input:  $InputFolder ($(nrow(cp)) sezioni, file $(prefisso)<nome>.csv)")
    println("Geometria: $NodestringFile")
    println("Output: $OutputFolder")

    # aste: lettera del nome, in ordine alfabetico; sezioni ordinate per s_m
    cp.asta = first.(cp.nome, 1)
    tabella, geometria, topologia, avvisi = DataFrame[], DataFrame[], DataFrame[], String[]
    err_max = 0.0
    scarti = Tuple{String,Vector{String}}[]
    tabelle_tutte = Dict{String,DataFrame}()
    n0 = 0
    for asta in sort(unique(cp.asta))
        sez = sort(cp[cp.asta .== asta, :], :s_m)
        nomi, s = sez.nome, Float64.(sez.s_m)
        length(nomi) >= 2 || stop_with("ERRORE: l'asta $asta ha una sola sezione")
        allunique(s) || stop_with("ERRORE: l'asta $asta ha ascisse s_m ripetute")
        tabelle, geom, avv, err, sc = process_reach(nomi, s, dati, geo, z_argine)
        append!(scarti, sc)
        err_max = max(err_max, err)
        append!(avvisi, "[$asta] " .* avv)
        merge!(tabelle_tutte, tabelle)
        for (j, n) in enumerate(nomi)
            t = tabelle[n]
            push!(tabella, DataFrame("sezione" => fill(n0 + j, nrow(t)), "WSE" => t.WSE, "Ω" => t.Ω, "Ω_s" => t.Ω_s,
                "β" => t.β, "β_s" => t.β_s, "γ_den" => t.γ_den, "γ_den_s" => t.γ_den_s, "W" => t.W, "W_s" => t.W_s,
                "RH" => t.RH, "RH_s" => t.RH_s, "ΔQ" => t.ΔQ, "ΔQ_s" => t.ΔQ_s))
        end
        push!(geometria, insertcols(geom, 1, "section" => n0 .+ (1:length(nomi))))
        push!(topologia, DataFrame("section" => n0 .+ (1:length(nomi)), "nome" => nomi, "asta" => asta, "x_coord_[m]" => s))
        @printf("Asta %s: %d sezioni (%d-%d)\n", asta, length(nomi), n0 + 1, n0 + length(nomi))
        n0 += length(nomi)
    end

    mkpath(OutputFolder)
    CSV.write(joinpath(OutputFolder, "tabella_sezioni.csv"), reduce(vcat, tabella))
    CSV.write(joinpath(OutputFolder, "localslope_xcoord.csv"), reduce(vcat, geometria))
    CSV.write(joinpath(OutputFolder, "topologia_sezioni.csv"), reduce(vcat, topologia))
    open(joinpath(OutputFolder, "avvisi.txt"), "w") do io
        foreach(a -> println(io, a), avvisi)
    end
    scrivi_report(joinpath(OutputFolder, "report.md"), caso, scarti, avvisi, nrow(cp))
    @printf("Verifica γ_den = Ks² RH^(4/3)/g: scarto relativo massimo %.1e\n", err_max)
    err_max < 1e-10 || printstyled("ATTENZIONE: le due espressioni di γ_den non coincidono\n"; color = :red, bold = true)

    # riepilogo degli avvisi per tipo
    tipi = ["Reference elevation" => "Reference elevation diversa dalla quota minima",
            "contropendenza" => "pendenze non negative (contropendenze) sostituite",
            "livello non crescente" => "righe scartate (livello non crescente)",
            "Ks=" => "Ks fuori da $(Ks_lim)", "talweg sale" => "talweg che sale verso valle"]
    println("Avvisi: $(length(avvisi)) (tutti in avvisi.txt)")
    for (chiave, descr) in tipi
        c = count(a -> occursin(chiave, a), avvisi)
        c > 0 && @printf("  %5d  %s\n", c, descr)
    end
    for a in filter(a -> occursin("Reference elevation", a), avvisi)
        println("    ", a)
    end

    if Grafici
        cartella = joinpath(OutputFolder, "grafici")
        mkpath(cartella)
        for (k, n) in enumerate(cp.nome)
            plot_section(tabelle_tutte[n], n, geo[n], joinpath(cartella, n * ".svg"))
            k % 100 == 0 && println("  grafici: $k / $(nrow(cp))")
        end
        println("Grafici in $cartella")
    end
    @printf("Fatto in %.0f s\n", time() - t0)
end

length(ARGS) <= 1 || stop_with("Uso: julia --project=. src/main_engelund.jl [<caso>]")
main(isempty(ARGS) ? CasoDefault : ARGS[1])
