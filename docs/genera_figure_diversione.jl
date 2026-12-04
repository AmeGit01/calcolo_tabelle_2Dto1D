# Usa sempre l'ambiente Julia del progetto (Project.toml)
import Pkg
let progetto = normpath(joinpath(@__DIR__, ".."))
    normpath(dirname(Base.active_project())) == progetto || Pkg.activate(progetto; io=devnull)
end
using Printf, CSV, DataFrames, Plots, Plots.Measures, JLD2

#= FIGURE DEL REPORT docs/report_diversione.tex
    Rigenera tutte le figure del report sulla scala di deflusso della diversione Brenta nuovo /
    Brenta vecchio, in docs/figures/, ciascuna in PDF (per il .tex) e in SVG (per presentazioni).
    Usa la stessa logica di src/main_diversione.jl (sezioni B13200, B13250, V00000) e scrive anche
    docs/figures/scala_diversione_40.csv e la tabella LaTeX docs/figures/tabella_scala.tex.

    Uso:  julia --project=. docs/genera_figure_diversione.jl [<caso> [<nodestring>]]
          predefiniti: Brenta_completo_40, nodestring_inclinate_10.jld2
=#
const Caso = length(ARGS) >= 1 ? ARGS[1] : "Brenta_completo_40"
const CasoConfronto = "Brenta_completo_40_20h"   # stessa simulazione con scalini di 20 h (controllo del moto permanente)
const FileNS = length(ARGS) >= 2 ? ARGS[2] : "nodestring_inclinate_10.jld2"
const SezMonte, SezNuovo, SezVecchio = "B13200", "B13250", "V00000"
const Qmax_vecchio = 150.0
const SBM = (a = 0.0913, b = 0.1233, Qmin = 50.0, Qmax = 140.0)   # curva del Servizio Bacini Montani
const Root = normpath(joinpath(@__DIR__, ".."))
const InputFolder = joinpath(Root, "input", Caso)
const FigFolder = joinpath(@__DIR__, "figures")
const c_monte, c_vecchio, c_nuovo, c_sbm = "#5b4636", "#1f77b4", "#d62728", "#222222"

gr()
default(titlefontsize = 11, guidefontsize = 10, tickfontsize = 9,
        legendfontsize = 8, framestyle = :box, grid = true, gridalpha = 0.25, dpi = 150)

function salva(p, nome)
    for ext in (".pdf", ".svg")
        savefig(p, joinpath(FigFolder, nome * ext))
    end
    println("  figures/$nome.pdf / .svg")
end

leggi(nome, cartella = InputFolder) = CSV.read(joinpath(cartella, only(filter(f -> endswith(f, "_$nome.csv"), readdir(cartella)))), DataFrame)

function main()
    mkpath(FigFolder)
    dm, dn, dv = leggi(SezMonte), leggi(SezNuovo), leggi(SezVecchio)
    Qm, Qn, Qv = (Float64.(d[!, "Discharge [m3/s]"]) for d in (dm, dn, dv))
    tieni = [k == 1 || Qm[k] > maximum(Qm[1:k-1]) for k in eachindex(Qm)]
    @assert all(tieni) "Q monte non crescente: rivedere le figure"
    k = 2:length(Qm)                         # escluso l'istante iniziale (asciutto)
    fr = Qv[k] ./ Qm[k]
    res = Qm .- Qn .- Qv

    # --- dati della scala, CSV e tabella LaTeX
    scala = DataFrame("scalino" => k .- 1, "Q_monte_[m3/s]" => Qm[k], "Q_brenta_vecchio_[m3/s]" => Qv[k],
                      "Q_brenta_nuovo_[m3/s]" => Qn[k], "frazione_brenta_vecchio_[-]" => fr,
                      "residuo_bilancio_[m3/s]" => res[k])
    CSV.write(joinpath(FigFolder, "scala_diversione_40.csv"), scala)
    open(joinpath(FigFolder, "tabella_scala.tex"), "w") do io
        println(io, "% generata da docs/genera_figure_diversione.jl, non modificare a mano")
        for r in eachrow(scala)
            @printf(io, "%d & %.1f & %.2f & %.1f & %.3f & %.2f \\\\\n", r[1], r[2], r[3], r[4], r[5], r[6])
        end
    end

    # --- 1. scala di deflusso portata-portata
    comune = (marker = :circle, ms = 3, msw = 0)
    p = plot(Qm, Qn; c = c_nuovo, label = "Q Brenta nuovo ($SezNuovo)", comune...,
             xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "Q [m³/s]", legend = :topleft,
             size = (700, 480), left_margin = 3mm, bottom_margin = 3mm)
    plot!(p, Qm, Qv; c = c_vecchio, label = "Q Brenta vecchio ($SezVecchio)", comune...)
    plot!(p, Qm, Qm; c = c_monte, lw = 0.8, ls = :dash, label = "Q monte (bisettrice)")
    salva(p, "scala_portate")

    # --- 2. solo Brenta vecchio, Q monte <= 150, con la curva del Servizio Bacini Montani
    j = Qm[k] .<= Qmax_vecchio
    p = plot(Qm[k][j], fr[j]; c = c_vecchio, comune..., lw = 1.5,
             label = "Simulazione BASEMENT 2D ($Caso)",
             xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "Q Brenta vecchio / Q monte [-]",
             xlims = (0, Qmax_vecchio), legend = :topright, size = (700, 480),
             left_margin = 3mm, bottom_margin = 3mm)
    xs = range(SBM.Qmin, SBM.Qmax; length = 200)
    ys = SBM.a .* xs .^ SBM.b
    plot!(p, xs, ys; c = c_sbm, lw = 2, ls = :dash,
          label = "Curva di deflusso Servizio Bacini Montani - y = 0.0913 * x^0.1233")
    ylims!(p, (0, 1.12 * max(maximum(fr[j]), maximum(ys))))
    salva(p, "scala_diversione_vecchio")

    # --- 3. ripartizione su tutto il campo di portate
    p = plot(Qm[k], 100 .* fr; c = c_vecchio, comune..., label = "",
             xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "quota verso il Brenta vecchio [%]",
             ylims = (0, 1.1 * 100 * maximum(fr)), size = (700, 420), left_margin = 3mm, bottom_margin = 3mm)
    salva(p, "ripartizione_percentuale")

    # --- 4. bilancio
    p = plot(Qm[k], res[k]; c = c_monte, comune..., label = "Q monte - Q nuovo - Q vecchio",
             xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "residuo [m³/s]", legend = :topleft,
             size = (700, 420), left_margin = 3mm, bottom_margin = 3mm)
    plot!(p, Qm, 0.02 .* Qm; c = :gray55, ls = :dash, label = "±2 % di Q monte")
    plot!(p, Qm, -0.02 .* Qm; c = :gray55, ls = :dash, label = "")
    hline!(p, [0]; c = :black, lw = 0.5, label = "")
    salva(p, "bilancio")

    # --- 5. portate per scalino (gradini della simulazione)
    t = 10 .* (0:length(Qm)-1)               # un salvataggio ogni 36000 s = 10 h
    p = plot(t, Qm; c = c_monte, comune..., label = "Q monte ($SezMonte)", xlabel = "tempo [h]",
             ylabel = "Q [m³/s]", legend = :topleft, size = (700, 420), left_margin = 3mm, bottom_margin = 3mm)
    plot!(p, t, Qn; c = c_nuovo, comune..., label = "Q Brenta nuovo ($SezNuovo)")
    plot!(p, t, Qv; c = c_vecchio, comune..., label = "Q Brenta vecchio ($SezVecchio)")
    salva(p, "portate_scalini")

    # --- 5b. confronto scalini di 10 h e di 20 h
    cart2 = joinpath(Root, "input", CasoConfronto)
    if isdir(cart2)
        Qm2, Qv2, Qn2 = (Float64.(leggi(n, cart2)[!, "Discharge [m3/s]"]) for n in (SezMonte, SezVecchio, SezNuovo))
        k2 = 2:length(Qm2)
        p = plot(Qm[k], fr; c = c_vecchio, comune..., label = "scalini di 10 h ($Caso)",
                 xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "Q Brenta vecchio / Q monte [-]",
                 ylims = (0, 1.1 * maximum(fr)), legend = :topright, size = (700, 480), left_margin = 3mm, bottom_margin = 3mm)
        plot!(p, Qm2[k2], Qv2[k2] ./ Qm2[k2]; c = :darkorange, marker = :utriangle, ms = 3, msw = 0, ls = :dash,
              label = "scalini di 20 h ($CasoConfronto)")
        salva(p, "confronto_10h_20h")
        open(joinpath(FigFolder, "confronto_10h_20h.txt"), "w") do io
            for j in k
                @printf(io, "%d %.3f %.3f %.3f %.3f %.4f %.4f\n", j - 1, Qm[j], Qm2[j], Qv[j], Qv2[j], Qv[j] / Qm[j], Qv2[j] / Qm2[j])
            end
        end
    end

    # --- 6. planimetria della diversione e 7. sezioni trasversali
    S = jldopen(f -> f["sezioni"], joinpath(Root, "output", "nodestrings", FileNS))
    vicine = [n for n in S.nome if (startswith(n, "B") && 12900 <= parse(Int, n[2:end]) <= 13550) ||
                                    (startswith(n, "V") && parse(Int, n[2:end]) <= 300)]
    ix = [findfirst(==(n), S.nome) for n in vicine]
    x0 = minimum(minimum(S.x[i]) for i in ix); y0 = minimum(minimum(S.y[i]) for i in ix)
    p = plot(; aspect_ratio = :equal, xlabel = "x - $(round(Int, x0)) [m] (ETRS89 / UTM 32N)",
             ylabel = "y - $(round(Int, y0)) [m]", legend = :bottomright, size = (700, 600),
             left_margin = 3mm, bottom_margin = 3mm)
    for (asta, c) in (("B", :gray40), ("V", :gray40))
        ii = filter(i -> S.asta[i] == asta, ix)
        xc = [S.x[i][S.i_fondo[i]] - x0 for i in ii]; yc = [S.y[i][S.i_fondo[i]] - y0 for i in ii]
        plot!(p, xc, yc; c = c, lw = 0.8, ls = :dot, label = asta == "B" ? "talweg" : "")
    end
    for i in ix
        plot!(p, S.x[i] .- x0, S.y[i] .- y0; c = startswith(S.nome[i], "V") ? :lightblue : :mistyrose3, lw = 1, label = "")
    end
    for (n, c, lab) in ((SezMonte, c_monte, "monte"), (SezNuovo, c_nuovo, "Brenta nuovo"), (SezVecchio, c_vecchio, "Brenta vecchio"))
        i = findfirst(==(n), S.nome)
        plot!(p, S.x[i] .- x0, S.y[i] .- y0; c = c, lw = 3, label = "$n ($lab)")
        annotate!(p, S.x[i][end] - x0, S.y[i][end] - y0, text(" $n", 8, c, :left))
    end
    for n in ("B13000", "B13400", "V00200")
        i = findfirst(==(n), S.nome)
        i === nothing || annotate!(p, S.x[i][end] - x0, S.y[i][end] - y0, text(" $n", 7, :gray30, :left))
    end
    salva(p, "planimetria_diversione")

    sc = [findfirst(>=(q), Qm) for q in (20.0, 50.0, 100.0, 150.0, 200.0)]
    sc = unique(filter(!isnothing, sc))
    pal = ["#1b9e77", "#d95f02", "#7570b3", "#e7298a", "#66a61e"][end-length(sc)+1:end]
    pannelli = map(((SezMonte, dm), (SezNuovo, dn), (SezVecchio, dv))) do (n, d)
        i = findfirst(==(n), S.nome)
        q = plot(S.s[i], S.z[i]; c = :black, lw = 1.5, fill = (minimum(S.z[i]) - 0.5, 0.15, :sienna),
                 marker = :circle, ms = 2, label = "fondo", legend = n == SezVecchio ? :top : false, xlabel = "s [m] (da sponda sx)",
                 ylabel = "quota [m s.l.m.]", title = n)
        for (m, kk) in enumerate(sc)
            η = d[kk, "Mean wse [m]"]
            plot!(q, [S.s[i][1], S.s[i][end]], [η, η]; c = pal[m], lw = 1.8,
                  label = @sprintf("Q monte = %.0f m³/s", Qm[kk]))
        end
        q
    end
    p = plot(pannelli...; layout = (1, 3), size = (1350, 450), left_margin = 5mm, bottom_margin = 6mm,
             legendfontsize = 7)
    salva(p, "sezioni_diversione")

    @printf("frazione: %.3f (Q=%.1f) ... %.3f (Q=%.1f); residuo max %.2f m³/s (%.2f %%)\n",
            fr[1], Qm[2], fr[end], Qm[end], maximum(abs, res), 100 * maximum(abs.(res[k]) ./ Qm[k]))
end

main()
