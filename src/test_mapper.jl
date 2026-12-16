#= TEST_MAPPER
    Controllo visivo della topologia prodotta da nodestring_mapper.jl. Sceglie 10 sezioni a caso
    (diverse a ogni lancio), più sempre tutte le sezioni divise da muri (es. B16470 nella mesh
    10_borgo20, muri in grigio), e le disegna leggendo SOLO output/nodestrings/nodestring_piatte_<mesh>.jld2 e
    output/nodestrings/nodestring_inclinate_<mesh>.jld2. Per ogni sezione tre riquadri:
    - pianta: triangoli di monte (pieni, colore = quota) e di valle (contorno), nodestring, nodi,
      primo nodo (sponda sinistra, cerchio) e freccia verso valle (normale media dei tratti);
    - profilo: quota z in funzione della progressiva s, a gradini, dei triangoli di monte (continua,
      quelli usati) e di valle (tratteggiata);
    - sezione inclinata: spezzata fra i punti di nodestring_inclinate (blu), con i due punti del
      fondo evidenziati, sopra i gradini di monte (grigio chiaro).
    Salva output/nodestrings/test_mapper_<mesh>.svg.

    Uso:  julia --project=. src/test_mapper.jl [<mesh>]
          <mesh>: etichetta (10, 10_20h) o nome della mesh (10_computational-mesh.2dm), come in
          nodestring_mapper.jl; senza argomento usa l'unica mesh presente in output/nodestrings/.
=#

using JLD2, Plots, Random, Printf

const N_SEZIONI = 10

function main(scelta)
    folder = joinpath(dirname(@__DIR__), "output", "nodestrings")
    if scelta === nothing
        tags = [f[length("nodestring_piatte_")+1:end-5] for f in readdir(folder)
                if startswith(f, "nodestring_piatte_") && endswith(f, ".jld2")]
        length(tags) == 1 || (println(stderr, "ERRORE: in $folder ci sono le mesh $(tags): indicarne una come argomento"); exit(1))
        tag = only(tags)
    else
        base = replace(basename(scelta), r"\.2dm$" => "")
        tag = rstrip(replace(base, r"computational-mesh$" => ""), ['_', '-', '.', ' '])
        isempty(tag) && (tag = base)
    end
    files = joinpath.(folder, ("nodestring_piatte_$tag.jld2", "nodestring_inclinate_$tag.jld2"))
    for f in files
        isfile(f) || (println(stderr, "ERRORE: $f inesistente, lanciare prima nodestring_mapper.jl"); exit(1))
    end
    d = load(files[1])
    S, T = d["sezioni"], d["tratti"]
    I = load(files[2], "sezioni")
    mesh = d["meta"]["mesh"]
    I.nome == S.nome || (println(stderr, "ERRORE: i due file non hanno le stesse sezioni, rilanciare nodestring_mapper.jl"); exit(1))

    # sezioni divise da muri (colonna "parti", assente nei file vecchi): sempre incluse
    divise = hasproperty(S, :parti) ? findall(p -> length(p) > 1, S.parti) : Int[]
    altre = setdiff(randperm(length(S.nome)), divise)
    scelte = sort([divise; altre[1:min(N_SEZIONI, length(altre))]])
    println("Sezioni: ", join(S.nome[scelte], " "))

    cmap = cgrad(:viridis)

    pannelli = Plots.Plot[]
    for j in scelte
        r = collect(S.righe[j])
        monte = filter(i -> T.lato[i] == 1, r)
        valle = filter(i -> T.lato[i] == -1, r)

        # scala di colore della singola sezione (triangoli di monte e di valle)
        zmin, zmax = extrema(T.z[r])
        zmax > zmin || (zmax = zmin + 1)
        col(z) = cmap[(z - zmin) / (zmax - zmin)]

        # --- pianta (coordinate relative al primo nodo per leggibilità)
        x0, y0 = S.x[j][1], S.y[j][1]
        p1 = plot(; aspect_ratio = :equal, legend = false, title = @sprintf("%s pianta  (z %.2f giallo … %.2f viola)", S.nome[j], zmax, zmin),
                  titlefontsize = 9, tickfontsize = 6, xlabel = "x - $(round(Int, x0)) [m]",
                  ylabel = "y - $(round(Int, y0)) [m]", guidefontsize = 7)
        tri(i) = ([T.x1[i], T.x2[i], T.x3[i], T.x1[i]] .- x0, [T.y1[i], T.y2[i], T.y3[i], T.y1[i]] .- y0)
        for i in valle
            plot!(p1, tri(i)...; color = :gray60, lw = 0.6)
        end
        for i in monte
            plot!(p1, tri(i)...; seriestype = :shape, fillcolor = col(T.z[i]), linecolor = :black, lw = 0.4)
        end
        # nodestring, una linea per parte (fra due parti c'è un muro, non un tratto)
        fine = hasproperty(S, :parti) ? cumsum(S.parti[j]) : [length(S.x[j])]
        for (a, b) in zip([1; fine[1:end-1] .+ 1], fine)
            plot!(p1, S.x[j][a:b] .- x0, S.y[j][a:b] .- y0; color = :red, lw = 2)
        end
        # muri fra le parti: dal nodo finale di una parte al primo della successiva
        for b in fine[1:end-1]
            plot!(p1, S.x[j][b:b+1] .- x0, S.y[j][b:b+1] .- y0; color = :gray30, lw = 4)
        end
        scatter!(p1, S.x[j] .- x0, S.y[j] .- y0; color = :red, ms = 2, msw = 0)
        scatter!(p1, [0.0], [0.0]; color = :white, markerstrokecolor = :red, ms = 5, msw = 1.5)
        # freccia verso valle dal punto medio della sezione, lunga 1/4 della sezione
        nx = sum(T.nx[monte] .* T.L[monte]); ny = sum(T.ny[monte] .* T.L[monte]); nn = hypot(nx, ny)
        k = length(S.x[j]) ÷ 2 + 1
        xm, ym = S.x[j][k] - x0, S.y[j][k] - y0
        a = S.lunghezza[j] / 4
        ux, uy = nx / nn, ny / nn
        xt, yt = xm + a * ux, ym + a * uy
        h = a / 4                                    # punta: due segmenti a ±25° dalla direzione
        for θ in (deg2rad(155), deg2rad(-155))
            plot!(p1, [xt, xt + h * (ux * cos(θ) - uy * sin(θ))], [yt, yt + h * (ux * sin(θ) + uy * cos(θ))];
                  color = :blue, lw = 1.5)
        end
        plot!(p1, [xm, xt], [ym, yt]; color = :blue, lw = 1.5)

        # --- profilo a gradini
        p2 = plot(; legend = false, title = @sprintf("%s profilo  (L = %.1f m, %d tratti)", S.nome[j],
                  S.lunghezza[j], S.n_tratti[j]), titlefontsize = 9, tickfontsize = 6,
                  xlabel = "s dalla sponda sinistra [m]", ylabel = "z [m]", guidefontsize = 7)
        gradini(ii) = (vec([T.s1[ii] T.s2[ii]]'), vec([T.z[ii] T.z[ii]]'))
        plot!(p2, gradini(valle)...; color = :gray50, ls = :dash, lw = 1)
        plot!(p2, gradini(monte)...; color = :black, lw = 1.5)
        vline!(p2, S.s[j]; color = :red, alpha = 0.25, lw = 0.5)
        for b in fine[1:end-1]                       # muri: fascia grigia fra le parti
            vspan!(p2, [S.s[j][b], S.s[j][b+1]]; color = :gray40, alpha = 0.5)
        end

        # --- sezione inclinata
        p3 = plot(; legend = false, title = @sprintf("%s inclinata  (%d punti%s)", S.nome[j], length(I.s[j]),
                  length(fine) > 1 ? ", $(length(fine) - 1) muri" : ""),
                  titlefontsize = 9, tickfontsize = 6, xlabel = "s dalla sponda sinistra [m]",
                  ylabel = "z [m]", guidefontsize = 7, xlims = (0, S.lunghezza[j]))
        plot!(p3, gradini(monte)...; color = :gray70, lw = 1)
        for b in fine[1:end-1]
            vspan!(p3, [S.s[j][b], S.s[j][b+1]]; color = :gray40, alpha = 0.5)
        end
        plot!(p3, I.s[j], I.z[j]; color = :blue, lw = 1.5)
        reali = I.elemento[j] .!= 0                  # i punti della sommità dei muri hanno elemento 0
        scatter!(p3, I.s[j][reali], I.z[j][reali]; color = :blue, ms = 3, msw = 0)
        f = findall(==(I.i_fondo[j]), I.tratto[j])
        scatter!(p3, I.s[j][f], I.z[j][f]; color = :orange, ms = 4, msw = 0)

        push!(pannelli, p1, p2, p3)
    end

    legenda = "pianta: triangoli di monte pieni (colore = quota), di valle grigi; nodestring rossa,\n" *
              "cerchio = primo nodo (sponda sx), freccia = verso valle.  profilo: monte nero, valle tratteggiato.\n" *
              "inclinata: spezzata blu fra i centri dei tratti, punti arancioni a 1/4 e 3/4 del tratto più basso; muri in grigio"
    fig = plot(pannelli...; layout = (length(scelte), 3), size = (1600, 330 * length(scelte) + 75),
               plot_title = "test_mapper - $mesh\n$legenda", plot_titlefontsize = 9,
               plot_titlevspan = 75 / (330 * length(scelte) + 75),
               left_margin = 5Plots.mm, bottom_margin = 3Plots.mm)
    out = joinpath(folder, "test_mapper_$tag.svg")
    savefig(fig, out)
    println("Scritto $out")
end

length(ARGS) <= 1 || (println(stderr, "Uso: julia --project=. src/test_mapper.jl [<mesh>]"); exit(1))
main(isempty(ARGS) ? nothing : ARGS[1])
