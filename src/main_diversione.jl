# Usa sempre l'ambiente Julia del progetto (Project.toml), anche se lo script è lanciato senza --project=.
import Pkg
let progetto = normpath(joinpath(@__DIR__, ".."))
    normpath(dirname(Base.active_project())) == progetto || Pkg.activate(progetto; io=devnull)
end
using Printf, CSV, DataFrames, Plots, Plots.Measures

#= SCALA DI DEFLUSSO DELLA DIVERSIONE BRENTA NUOVO / BRENTA VECCHIO
    Il Brenta è a canale singolo fino alla sezione B13200, dove si divide nel Brenta nuovo (B13250, il
    canale principale) e nel Brenta vecchio (V00050, prima sezione disponibile dell'asta V). Nel
    modello 1D le due aste sono risolte in modo indipendente: il Brenta nuovo ha una portata uscente
    verso il Brenta vecchio, che qui è ricavata dalla simulazione 2D a scalini.
    Per ogni salvataggio della simulazione (una riga dei file delle sezioni) legge la portata in arrivo
    da monte (B13200) e quella che va nel Brenta vecchio (V00050), e scrive la scala di deflusso
    portata-portata in output/<cartella di output>/scala_diversione.csv, con il grafico
    scala_diversione.png e il grafico della frazione Q_brenta_vecchio / Q_monte,
    scala_diversione_vecchio.png (Q monte fino a Qmax_vecchio), nella stessa cartella.

    Uso:  julia --project=. src/main_diversione.jl [<cartella di input> [<cartella di output>]]
          <cartella di input>   sottocartella di input/ (predefinita: Brenta_caldonazzo_borgo)
          <cartella di output>  sottocartella di output/ in cui scrivere (es. Brenta_completo_40_EN);
                                se manca ha lo stesso nome della cartella di input
=#
const InputDefault = "Brenta_caldonazzo_borgo"
const SezMonte = "B13200"      # ultima sezione a canale singolo, a monte della divergenza
const SezNuovo = "B13250"      # prima sezione del Brenta nuovo, usata solo per il bilancio
const SezVecchio = "V00000"    # prima sezione del Brenta vecchio con risultati (V00000 non c'è)
# scarto massimo del bilancio Q_monte - Q_nuovo - Q_vecchio, relativo a Q_monte, oltre il quale si avvisa
const Bilancio_lim = 0.02
const Qmax_vecchio = 150.0     # [m³/s], Q monte massima nel grafico del solo Brenta vecchio
const Format = ".csv"
const ProjectFolder = normpath(joinpath(@__DIR__, ".."))

length(ARGS) <= 2 || error("Uso: julia --project=. src/main_diversione.jl [<cartella di input> [<cartella di output>]]")
const InputName = isempty(ARGS) ? InputDefault : basename(rstrip(ARGS[1], '/'))
# un percorso (es. output/Brenta_completo_40_EN/) viene ridotto al nome della cartella
const OutputName = length(ARGS) >= 2 ? basename(rstrip(ARGS[2], '/')) : InputName
isempty(OutputName) && error("Cartella di output vuota")
const InputFolder = joinpath(ProjectFolder, "input", InputName)
const OutputFolder = joinpath(ProjectFolder, "output", OutputName)

#= GRAFICO DELLA SCALA DI DEFLUSSO (scala_diversione.png), quattro riquadri:
    - Q Brenta vecchio e Q Brenta nuovo (e la loro somma) in funzione di Q monte;
    - quota verso il Brenta vecchio [%] in funzione di Q monte;
    - residuo del bilancio Q monte - Q nuovo - Q vecchio, con la fascia ±Bilancio_lim·Q monte;
    - le tre portate per salvataggio, con i salvataggi scartati (Q monte non crescente) segnati.
=#
function plot_scala(scala, Q_monte, Q_nuovo, Q_vecchio, tieni)
    c_monte, c_vecchio, c_nuovo = "#5b4636", "#1f77b4", "#d62728"
    qm = scala[!, "Q_monte_[m3/s]"]
    qv, qn = scala[!, "Q_brenta_vecchio_[m3/s]"], scala[!, "Q_brenta_nuovo_[m3/s]"]
    comune = (marker = :circle, ms = 3, msw = 0, titlefontsize = 10, guidefontsize = 8, tickfontsize = 7)
    p1 = plot(qm, qv; c = c_vecchio, label = "Q Brenta vecchio ($SezVecchio)", xlabel = "Q monte [m³/s]",
              ylabel = "Q [m³/s]", title = "Scala di deflusso della diversione", legend = :topleft, comune...)
    plot!(p1, qm, qn; c = c_nuovo, label = "Q Brenta nuovo ($SezNuovo)", comune...)
    plot!(p1, qm, qv .+ qn; c = :gray50, ls = :dash, lw = 1, label = "Q nuovo + Q vecchio")
    plot!(p1, qm, qm; c = c_monte, lw = 0.8, label = "Q monte ($SezMonte)")
    pos = qm .> 0
    p2 = plot(qm[pos], 100 .* scala[pos, "frazione_brenta_vecchio_[-]"]; c = c_vecchio, label = "",
              xlabel = "Q monte [m³/s]", ylabel = "quota verso il Brenta vecchio [%]", title = "Ripartizione", comune...)
    p3 = plot(qm, scala[!, "residuo_bilancio_[m3/s]"]; c = c_monte, label = "residuo", xlabel = "Q monte [m³/s]",
              ylabel = "Q monte - Q nuovo - Q vecchio [m³/s]", title = "Bilancio", legend = :topleft, comune...)
    plot!(p3, qm, Bilancio_lim .* qm; c = :gray60, ls = :dash, lw = 1, label = "±$(round(Int, 100Bilancio_lim)) % di Q monte")
    plot!(p3, qm, -Bilancio_lim .* qm; c = :gray60, ls = :dash, lw = 1, label = "")
    hline!(p3, [0]; c = :black, lw = 0.5, label = "")
    k = eachindex(Q_monte)
    p4 = plot(k, Q_monte; c = c_monte, label = "Q monte", xlabel = "salvataggio", ylabel = "Q [m³/s]",
              title = "Portate per salvataggio", legend = :topleft, comune...)
    plot!(p4, k, Q_vecchio; c = c_vecchio, label = "Q Brenta vecchio", comune...)
    plot!(p4, k, Q_nuovo; c = c_nuovo, label = "Q Brenta nuovo", comune...)
    any(.!tieni) && scatter!(p4, findall(.!tieni), Q_monte[.!tieni]; c = :white, markerstrokecolor = :black,
                             ms = 6, label = "scartato (Q monte non crescente)")
    plot(p1, p2, p3, p4; layout = (2, 2), size = (1300, 950), left_margin = 6mm, bottom_margin = 5mm,
         plot_title = "Diversione: input $InputName", plot_titlefontsize = 11)
end

# Grafico del solo Brenta vecchio: frazione Q_brenta_vecchio / Q_monte in funzione di Q monte,
# fino a Qmax_vecchio (esclusi i salvataggi con Q monte = 0, dove la frazione non è definita)
function plot_vecchio(scala)
    qm, fr = scala[!, "Q_monte_[m3/s]"], scala[!, "frazione_brenta_vecchio_[-]"]
    k = (qm .> 0) .& (qm .<= Qmax_vecchio)
    plot(qm[k], fr[k]; c = "#1f77b4", marker = :circle, ms = 3, msw = 0, legend = false,
         xlabel = "Q monte ($SezMonte) [m³/s]", ylabel = "Q Brenta vecchio / Q monte [-]", xlims = (0, Qmax_vecchio),
         ylims = (0, 1.05 * maximum(fr[k])),
         title = "Ripartizione verso il Brenta vecchio ($SezVecchio) - input $InputName", titlefontsize = 10,
         size = (800, 550), left_margin = 5mm, bottom_margin = 5mm)
end

# Portate di una sezione, una per salvataggio, dal file <prefisso><nome>.csv della cartella di input
function read_discharge(nome)
    trovati = filter(f -> endswith(f, nome*Format), readdir(InputFolder))
    length(trovati) == 1 || error("In $InputFolder serve un solo file *$nome$Format, trovati $(length(trovati))")
    data = CSV.read(joinpath(InputFolder, only(trovati)), DataFrame)
    "Discharge [m3/s]" in names(data) || error("Nel file $(only(trovati)) manca la colonna \"Discharge [m3/s]\"")
    return Float64.(data[!, "Discharge [m3/s]"])
end

function main(; dosave::Bool=true)
    Q_monte, Q_nuovo, Q_vecchio = read_discharge.((SezMonte, SezNuovo, SezVecchio))
    length(Q_monte) == length(Q_nuovo) == length(Q_vecchio) ||
        error("Le sezioni $SezMonte, $SezNuovo e $SezVecchio hanno un numero di salvataggi diverso")

    residuo = Q_monte .- Q_nuovo .- Q_vecchio
    avvisi = String[]
    for k in eachindex(Q_monte)
        Q_monte[k] > 0 && abs(residuo[k]) > Bilancio_lim * Q_monte[k] && push!(avvisi,
            @sprintf("salvataggio %3d  Q_monte=%8.3f  bilancio non chiuso: Q_monte - Q_nuovo - Q_vecchio = %.3f", k, Q_monte[k], residuo[k]))
    end

    # la scala di deflusso deve avere Q_monte crescente: scarta i salvataggi in cui non cresce
    tieni = [k == 1 || Q_monte[k] > maximum(Q_monte[1:k-1]) for k in eachindex(Q_monte)]
    for k in findall(.!tieni)
        push!(avvisi, @sprintf("salvataggio %3d  Q_monte=%8.3f  portata non crescente: riga scartata", k, Q_monte[k]))
    end

    frazione = [q > 0 ? v / q : 0.0 for (q, v) in zip(Q_monte, Q_vecchio)]
    scala = DataFrame("salvataggio" => findall(tieni),
        "Q_monte_[m3/s]" => Q_monte[tieni], "Q_brenta_vecchio_[m3/s]" => Q_vecchio[tieni],
        "Q_brenta_nuovo_[m3/s]" => Q_nuovo[tieni], "frazione_brenta_vecchio_[-]" => frazione[tieni],
        "residuo_bilancio_[m3/s]" => residuo[tieni])

    println("Diversione: monte $SezMonte, Brenta nuovo $SezNuovo, Brenta vecchio $SezVecchio")
    @printf("%5s %12s %12s %12s %10s %10s\n", "salv.", "Q_monte", "Q_vecchio", "Q_nuovo", "frazione", "residuo")
    for r in eachrow(scala)
        @printf("%5d %12.3f %12.3f %12.3f %10.4f %10.3f\n", r[1], r[2], r[3], r[4], r[5], r[6])
    end
    println("\nControlli: $(length(avvisi)) avvisi")
    foreach(println, avvisi)

    if dosave
        mkpath(OutputFolder)
        path = joinpath(OutputFolder, "scala_diversione"*Format)
        CSV.write(path, scala)
        println("Scala di deflusso scritta in $path")
        path_png = joinpath(OutputFolder, "scala_diversione.png")
        savefig(plot_scala(scala, Q_monte, Q_nuovo, Q_vecchio, tieni), path_png)
        println("Grafico scritto in $path_png")
        path_v = joinpath(OutputFolder, "scala_diversione_vecchio.png")
        savefig(plot_vecchio(scala), path_v)
        println("Grafico scritto in $path_v")
    end
    return scala
end

main()
