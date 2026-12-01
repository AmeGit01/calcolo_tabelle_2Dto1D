using CSV, DataFrames, Printf, Infiltrator

# ----------------------------
# Parametri principali
# ----------------------------
ks = 50.0
dH = 0.1

# ----------------------------
# Helper: colonne flessibili
# ----------------------------
function find_col(df::DataFrame, candidates...)
    for c in candidates
        csym = Symbol(c)
        if csym in names(df)
            return csym
        end
        for nm in names(df)
            if lowercase(String(nm)) == lowercase(String(c))
                return nm
            end
        end
    end
    error("Nessuna delle colonne trovate.")
end

# ----------------------------
# Lettura file
# ----------------------------
punti_file =  "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Geometria_Brenta\\input_engelund\\dx_70\\FIUME_BRENTA_geometria_punti_dx_70.csv" 
argini_file = "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Geometria_Brenta\\input_engelund\\dx_70\\FIUME_BRENTA_geometria_argini_dx_70.csv"

#punti_file =  "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Geometria_Brenta\\input_engelund\\Ponte_Zaccon\\FIUME_BRENTA_geometria_punti_PZaccon.csv"
#argini_file = "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Geometria_Brenta\\input_engelund\\Ponte_Zaccon\\FIUME_BRENTA_geometria_argini_PZaccon.csv"

punti = CSV.read(punti_file, DataFrame)
argini = CSV.read(argini_file, DataFrame)

rs_col     = find_col(punti, :RS, :rs, :section)
station_col = find_col(punti, :Station, :station, :Y)
elev_col    = find_col(punti, :Elevation, :elevation, :Z)

rs_col_a  = find_col(argini, :RS, :rs, :section)
left_col  = find_col(argini, :Levee_El_Left, :left, :argine_sx)
right_col = find_col(argini, :Levee_El_Right, :right, :argine_dx)





# ----------------------------
# Loop su tutte le sezioni (NO FUNZIONI)
# ----------------------------
RS_unique = sort(unique(punti[:, rs_col]))

outfile = "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Semi_Implicit_JULIA\\Input\\ks_50\\parametri_sezioni.txt"
open(outfile, "w") do io
    println(io, "section,w_depth_[m],Omega_[m^2],slope_Omega,Beta," *
                "slope_Beta,jden,slope_jden,width_[m],slope_width,Rh_[m],slope_Rh")

    for rs in RS_unique
        println("Processo sezione: ", rs)

        # --------------- 1) Estrazione dati sezione
        punti_sec  = filter(r -> r[rs_col] == rs, punti)
        argini_sec = filter(r -> r[rs_col_a] == rs, argini)

        if nrow(punti_sec) < 2 || nrow(argini_sec) == 0
            @warn "Sezione $rs saltata (dati insufficienti)"
            continue
        end

        # conversione a vettori
        station = Float64.(punti_sec[:, station_col])
        elev    = Float64.(punti_sec[:, elev_col])

        z_min = minimum(elev)
        #z_left  = Float64(argini_sec[1, left_col])
        #z_right = Float64(argini_sec[1, right_col])     ## Definisco z_max come il minimo tra i due argini
        #z_max = min(z_left, z_right)                    ## ora non la uso, uso z_max = 10 anche se non ha senso fisico 

        #Hmax = z_max - z_min
        #if Hmax <= 0
        #    continue
        #end

        # profondità massima 10 m
        depth_array = collect(0.0:dH:10.0)
        nH = length(depth_array)
        #@infiltrate

        # matrice output
        vals = zeros(Float64, nH, 12)

        # --------------- 2) Loop sulle profondità (stile Fortran)
        for n in 1:nH
            H = depth_array[n]
            H_abs = H + z_min

            # inizializzazione variabili
            Omega = 0.0
            Beta_num = 0.0
            den = 0.0
            P = 0.0
            Rh = 0.0
            width = 0.0

            if abs(H) > 1e-12
                # loop sui segmenti della sezione
                for i in 1:(length(station)-1)
                    HL = H_abs - elev[i]
                    HR = H_abs - elev[i+1]
                    yL = station[i]
                    yR = station[i+1]
                    #@show HL HR yL yR elev[i] elev[i+1] i
                    #@infiltrate
                    if (HL > 0.0) || (HR > 0.0)
                        dy = yR - yL
                        dH_seg = HR - HL
                        #@show dy dH_seg
                        #@infiltrate

                        # correzioni estremità non sommerse
                        if HL < 0.0
                            dy = dy * HR / dH_seg
                            #@show dy dH_seg HL HR
                            dH_seg = HR
                            HL = 0.0
                        end
                        if HR < 0.0
                            dy = -dy * HL / dH_seg
                            dH_seg = HL
                            HR = 0.0
                        end

                        # calcolo contributi
                        cos_phi   = dy / sqrt(dy^2 + dH_seg^2)
                        Omega    += 0.5*(HL + HR)*dy
                        Beta_num += ks^2 * (cos_phi^(4/3)) * (HL^(7/3) + HR^(7/3)) * dy*0.5
                        den      += ks   * (cos_phi^(2/3)) * (HL^(5/3) + HR^(5/3)) * dy*0.5
                        P        += sqrt(dy^2 + dH_seg^2) 
                        width    += abs(dy)

                        #@show HL HR dy dH_seg i Omega Beta_num den P width
                        #@infiltrate

                    end
                end
            end
            P > 0 ? Rh = Omega / P : 0.0
            #@infiltrate
            Beta = den > 0 ? (Omega * Beta_num / den^2) : 0.0
            jden = (Rh>0 && Omega!=0) ? (ks^2 * Rh^(4/3))/9.81 : 0.0

            #@show  Beta jden Rh
            #@infiltrate

            vals[n,1] = float(rs)
            vals[n,2] = H
            vals[n,3] = Omega
            vals[n,5] = Beta
            vals[n,7] = jden
            vals[n,9] = width
            vals[n,11] = Rh
            #@show vals[n,:]
            #@infiltrate
        end

        # --------------- 3) Calcolo slope
        for n in 2:nH
            dHn = vals[n,2] - vals[n-1,2]
            vals[n-1,4]  = (vals[n,3]  - vals[n-1,3])  / dHn
            vals[n-1,6]  = (vals[n,5]  - vals[n-1,5])  / dHn
            vals[n-1,8]  = (vals[n,7]  - vals[n-1,7])  / dHn
            vals[n-1,10] = (vals[n,9]  - vals[n-1,9])  / dHn
            vals[n-1,12] = (vals[n,11] - vals[n-1,11]) / dHn
        end
        vals[end,4]  = vals[end-1,4]
        vals[end,6]  = vals[end-1,6]
        vals[end,8]  = vals[end-1,8]
        vals[end,10] = vals[end-1,10]
        vals[end,12] = vals[end-1,12]

        # --------------- 4) Scrittura risultato a file
        for i in 1:nH
            println(io, @sprintf("%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f",
                vals[i,1], vals[i,2], vals[i,3], vals[i,4],
                vals[i,5], vals[i,6], vals[i,7], vals[i,8],
                vals[i,9], vals[i,10], vals[i,11], vals[i,12]))
        end
    end
end

println("Output scritto in: ", outfile)

# ============================
#  SECONDO FILE: local slope
# ============================

println("Creo file localslope_xcoord.csv ...")

# Identifico le colonne nel file argini
xcoord_col = find_col(argini, :x_coord, :Xcoord, :xcoord)
talweg_col = find_col(argini, :Min_Ch_El, :min_ch_el, :talweg)

# Estraggo solo le colonne utili
df_slope = argini[:, [rs_col_a, xcoord_col, talweg_col]]

# Ordino per RS crescente
sort!(df_slope, rs_col_a)

# Converto in vettori
RS_vec     = Float64.(df_slope[:, rs_col_a])
x_vec      = Float64.(df_slope[:, xcoord_col])
talweg_vec = Float64.(df_slope[:, talweg_col])

N = length(RS_vec)

# Preallocazione vettore pendenze
local_slope = zeros(Float64, N)

# Calcolo pendenze locali (differenza tra coppie adiacenti)
for i in 2:N
    dx = x_vec[i] - x_vec[i-1]
    dz = talweg_vec[i] - talweg_vec[i-1]

    if abs(dx) > 1e-12
        local_slope[i] = dz / dx
    else
        local_slope[i] = 0.0
    end
end

# Alla prima sezione assegno la stessa pendenza della seconda
local_slope[1] = local_slope[2]

# ============================
# Scrittura file CSV
# ============================
outfile2 = "C:\\Users\\Veronica\\Desktop\\TESI LAUREA MAGISTRALE\\Semi_Implicit_JULIA\\Input\\ks_50\\localslope_xcoord.txt"
open(outfile2, "w") do io
    println(io, "section,local_slope,x_coord_[m],talweg_[m]")
    for i in 1:N
        @printf(io, "%.1f,%.6f,%.2f,%.4f\n",
            RS_vec[i], local_slope[i], x_vec[i], talweg_vec[i])
    end
end

println("Creato file: ", outfile2)



