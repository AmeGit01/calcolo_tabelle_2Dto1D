#= TEST_MAPPER
    Controllo visivo della topologia prodotta da nodestring_mapper.jl. Sceglie 10 sezioni a caso
    (diverse a ogni lancio) e le disegna leggendo SOLO output/<caso>_EN/topologia_nodestring.jld2.
    Per ogni sezione due riquadri:
    - pianta: triangoli di monte (pieni, colore = quota) e di valle (contorno), nodestring, nodi,
      primo nodo (sponda sinistra, cerchio) e freccia verso valle (normale media dei tratti);
    - profilo: quota z in funzione della progressiva s, a gradini, dei triangoli di monte (continua,
      quelli usati) e di valle (tratteggiata).
    Salva output/<caso>_EN/test_mapper.svg.

    Uso:  julia --project=. src/test_mapper.jl [<caso>]        (predefinito Brenta_completo_40)
=#

using JLD2, Plots, Random, Printf

const N_SEZIONI = 10

function main(caso)
    folder = joinpath("output", caso * "_EN")
    file = joinpath(folder, "topologia_nodestring.jld2")
    isfile(file) || (println(stderr, "ERRORE: $file inesistente, lanciare prima nodestring_mapper.jl"); exit(1))
    d = load(file)
    S, T = d["sezioni"], d["tratti"]

    scelte = sort(randperm(length(S.nome))[1:min(N_SEZIONI, length(S.nome))])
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
        plot!(p1, S.x[j] .- x0, S.y[j] .- y0; color = :red, lw = 2)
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

        push!(pannelli, p1, p2)
    end

    legenda = "pianta: triangoli di monte pieni (colore = quota), di valle grigi; nodestring rossa,\n" *
              "cerchio = primo nodo (sponda sx), freccia = verso valle.  profilo: monte nero, valle tratteggiato"
    fig = plot(pannelli...; layout = (length(scelte), 2), size = (1100, 330 * length(scelte) + 60),
               plot_title = "test_mapper - $caso\n$legenda", plot_titlefontsize = 9,
               plot_titlevspan = 60 / (330 * length(scelte) + 60),
               left_margin = 5Plots.mm, bottom_margin = 3Plots.mm)
    out = joinpath(folder, "test_mapper.svg")
    savefig(fig, out)
    println("Scritto $out")
end

main(isempty(ARGS) ? "Brenta_completo_40" : ARGS[1])
