# Righe scartate: `Brenta_40_10h_borgo20`

Generato da `src/main_engelund.jl` il 2026-12-16 14:44.

Il modello 1D vuole livelli (WSE) strettamente crescenti in ogni tabella. Una riga (scalino di
portata BASEMENT) è **scartata** se il suo livello non supera il massimo dei livelli delle righe
precedenti della stessa sezione. Livelli e portate sono quelli dei file BASEMENT; le righe
asciutte iniziali sono ricostruite (non scartate) e qui hanno portata 0.

Per ogni gruppo di righe scartate sono riportate le 3 righe precedenti e la successiva tenuta.
ΔWSE e ΔQ sono le variazioni rispetto allo scalino precedente; `…` separa gruppi lontani.

## Riepilogo

- Righe scartate: **323** in **80** sezioni su 756
- con portata maggiore di quella della riga di livello massimo (il livello non sale mentre la
  portata cresce): **274**
- con portata non maggiore: **49**

| Sezione | Righe scartate |
|---|--:|
| [B01300](#b01300) | 5 |
| [B01900](#b01900) | 1 |
| [B01950](#b01950) | 2 |
| [B02150](#b02150) | 2 |
| [B03250](#b03250) | 1 |
| [B03900](#b03900) | 17 |
| [B03950](#b03950) | 2 |
| [B04000](#b04000) | 2 |
| [B04050](#b04050) | 1 |
| [B07050](#b07050) | 2 |
| [B12400](#b12400) | 12 |
| [B13050](#b13050) | 9 |
| [B13100](#b13100) | 4 |
| [B13150](#b13150) | 3 |
| [B13200](#b13200) | 1 |
| [B13250](#b13250) | 1 |
| [B13300](#b13300) | 8 |
| [B13350](#b13350) | 11 |
| [B13400](#b13400) | 9 |
| [B13500](#b13500) | 7 |
| [B13600](#b13600) | 12 |
| [B13800](#b13800) | 2 |
| [B13950](#b13950) | 1 |
| [B14050](#b14050) | 5 |
| [B14150](#b14150) | 10 |
| [B14200](#b14200) | 1 |
| [B14400](#b14400) | 4 |
| [B14450](#b14450) | 10 |
| [B16210](#b16210) | 5 |
| [B16230](#b16230) | 21 |
| [B16250](#b16250) | 11 |
| [B16270](#b16270) | 1 |
| [B16290](#b16290) | 1 |
| [B16310](#b16310) | 1 |
| [B16330](#b16330) | 1 |
| [B16350](#b16350) | 1 |
| [B16370](#b16370) | 1 |
| [B16390](#b16390) | 1 |
| [B16410](#b16410) | 4 |
| [B16430](#b16430) | 4 |
| [B16450](#b16450) | 9 |
| [B16470](#b16470) | 7 |
| [B16490](#b16490) | 7 |
| [B16510](#b16510) | 7 |
| [B16530](#b16530) | 6 |
| [B16550](#b16550) | 1 |
| [B16570](#b16570) | 1 |
| [B16630](#b16630) | 1 |
| [B16650](#b16650) | 1 |
| [B16710](#b16710) | 1 |
| [B16850](#b16850) | 11 |
| [B17400](#b17400) | 3 |
| [B17700](#b17700) | 1 |
| [B17750](#b17750) | 1 |
| [B17850](#b17850) | 4 |
| [B18250](#b18250) | 4 |
| [B18300](#b18300) | 1 |
| [B18950](#b18950) | 1 |
| [B19250](#b19250) | 2 |
| [B19450](#b19450) | 1 |
| [B19500](#b19500) | 4 |
| [B20000](#b20000) | 1 |
| [B20050](#b20050) | 1 |
| [B20250](#b20250) | 3 |
| [B21450](#b21450) | 1 |
| [B22450](#b22450) | 3 |
| [B24350](#b24350) | 1 |
| [B24850](#b24850) | 6 |
| [B26200](#b26200) | 1 |
| [B26350](#b26350) | 6 |
| [B26400](#b26400) | 5 |
| [B32300](#b32300) | 2 |
| [B33150](#b33150) | 7 |
| [B33200](#b33200) | 5 |
| [B33350](#b33350) | 1 |
| [B33650](#b33650) | 1 |
| [B33750](#b33750) | 1 |
| [V00100](#v00100) | 1 |
| [V02100](#v02100) | 1 |
| [V02700](#v02700) | 5 |

## Dettaglio per sezione

### B01300

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 445.247 | 7.964 | +0.000 | +0.306 | tenuta |
| 29 | 445.292 | 8.271 | +0.044 | +0.306 | tenuta |
| 30 | 445.327 | 8.577 | +0.035 | +0.306 | tenuta |
| **31** | **445.326** | **8.883** | -0.001 | +0.306 | **scartata**: WSE non supera il massimo precedente 445.327 m (scalino 30, Q 8.577 m³/s); la portata invece è maggiore |
| **32** | **445.327** | **9.190** | +0.001 | +0.307 | **scartata**: WSE non supera il massimo precedente 445.327 m (scalino 30, Q 8.577 m³/s); la portata invece è maggiore |
| **33** | **445.324** | **9.470** | -0.003 | +0.280 | **scartata**: WSE non supera il massimo precedente 445.327 m (scalino 30, Q 8.577 m³/s); la portata invece è maggiore |
| **34** | **445.325** | **9.802** | +0.001 | +0.333 | **scartata**: WSE non supera il massimo precedente 445.327 m (scalino 30, Q 8.577 m³/s); la portata invece è maggiore |
| **35** | **445.323** | **10.108** | -0.002 | +0.306 | **scartata**: WSE non supera il massimo precedente 445.327 m (scalino 30, Q 8.577 m³/s); la portata invece è maggiore |
| 36 | 445.416 | 10.416 | +0.093 | +0.307 | tenuta |

### B01900

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 26 | 443.846 | -5.177 | +0.010 | +0.070 | tenuta |
| 27 | 443.853 | -5.173 | +0.008 | +0.004 | tenuta |
| 28 | 443.861 | -4.814 | +0.007 | +0.358 | tenuta |
| **29** | **443.860** | **-2.438** | -0.000 | +2.376 | **scartata**: WSE non supera il massimo precedente 443.861 m (scalino 28, Q -4.814 m³/s); la portata invece è maggiore |
| 30 | 443.864 | -2.255 | +0.004 | +0.183 | tenuta |

### B01950

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 444.011 | 77.545 | +0.005 | +0.687 | tenuta |
| 38 | 444.015 | 78.866 | +0.004 | +1.321 | tenuta |
| 39 | 444.019 | 80.401 | +0.004 | +1.535 | tenuta |
| **40** | **444.017** | **81.537** | -0.002 | +1.135 | **scartata**: WSE non supera il massimo precedente 444.019 m (scalino 39, Q 80.401 m³/s); la portata invece è maggiore |
| **41** | **444.017** | **82.569** | -0.000 | +1.032 | **scartata**: WSE non supera il massimo precedente 444.019 m (scalino 39, Q 80.401 m³/s); la portata invece è maggiore |
| 42 | 444.022 | 83.569 | +0.005 | +1.000 | tenuta |

### B02150

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 2 | 439.517 | 1.222 | +0.305 | +1.222 | tenuta |
| 3 | 439.765 | 3.361 | +0.248 | +2.139 | tenuta |
| 4 | 439.980 | 5.873 | +0.215 | +2.512 | tenuta |
| **5** | **439.897** | **8.352** | -0.083 | +2.478 | **scartata**: WSE non supera il massimo precedente 439.980 m (scalino 4, Q 5.873 m³/s); la portata invece è maggiore |
| **6** | **439.979** | **10.775** | +0.083 | +2.423 | **scartata**: WSE non supera il massimo precedente 439.980 m (scalino 4, Q 5.873 m³/s); la portata invece è maggiore |
| 7 | 440.097 | 13.090 | +0.118 | +2.315 | tenuta |

### B03250

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 436.110 | 101.207 | +0.006 | +2.695 | tenuta |
| 33 | 436.114 | 103.759 | +0.004 | +2.552 | tenuta |
| 34 | 436.117 | 106.240 | +0.003 | +2.481 | tenuta |
| **35** | **436.115** | **108.724** | -0.002 | +2.484 | **scartata**: WSE non supera il massimo precedente 436.117 m (scalino 34, Q 106.240 m³/s); la portata invece è maggiore |
| 36 | 436.133 | 110.974 | +0.018 | +2.250 | tenuta |

### B03900

17 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 433.629 | 50.685 | +0.087 | +4.305 | tenuta |
| 14 | 433.712 | 55.033 | +0.083 | +4.348 | tenuta |
| 15 | 433.770 | 59.365 | +0.058 | +4.331 | tenuta |
| **16** | **433.678** | **63.804** | -0.092 | +4.439 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **17** | **433.245** | **67.942** | -0.432 | +4.138 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **18** | **433.260** | **70.792** | +0.014 | +2.849 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **19** | **433.241** | **72.927** | -0.019 | +2.135 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **20** | **433.260** | **74.687** | +0.020 | +1.760 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **21** | **433.305** | **76.196** | +0.045 | +1.510 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **22** | **433.335** | **77.594** | +0.029 | +1.398 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **23** | **433.396** | **78.917** | +0.061 | +1.323 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **24** | **433.465** | **80.213** | +0.069 | +1.296 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **25** | **433.537** | **81.565** | +0.072 | +1.352 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **26** | **433.424** | **82.912** | -0.113 | +1.347 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **27** | **433.483** | **84.209** | +0.059 | +1.297 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **28** | **433.545** | **85.513** | +0.063 | +1.304 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| **29** | **433.730** | **86.764** | +0.185 | +1.251 | **scartata**: WSE non supera il massimo precedente 433.770 m (scalino 15, Q 59.365 m³/s); la portata invece è maggiore |
| 30 | 433.924 | 87.978 | +0.194 | +1.214 | tenuta |
| … | | | | | |
| 36 | 434.300 | 96.517 | +0.012 | +1.672 | tenuta |
| 37 | 434.308 | 98.109 | +0.008 | +1.592 | tenuta |
| 38 | 434.312 | 99.780 | +0.005 | +1.672 | tenuta |
| **39** | **434.285** | **101.009** | -0.028 | +1.229 | **scartata**: WSE non supera il massimo precedente 434.312 m (scalino 38, Q 99.780 m³/s); la portata invece è maggiore |
| 40 | 434.343 | 103.947 | +0.058 | +2.937 | tenuta |
| **41** | **434.311** | **105.108** | -0.032 | +1.161 | **scartata**: WSE non supera il massimo precedente 434.343 m (scalino 40, Q 103.947 m³/s); la portata invece è maggiore |
| **42** | **432.705** | **104.774** | -1.606 | -0.334 | **scartata**: WSE non supera il massimo precedente 434.343 m (scalino 40, Q 103.947 m³/s); la portata invece è maggiore |

### B03950

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 434.386 | 102.027 | +0.023 | +1.430 | tenuta |
| 38 | 434.405 | 103.727 | +0.019 | +1.701 | tenuta |
| 39 | 434.429 | 106.688 | +0.024 | +2.961 | tenuta |
| **40** | **434.427** | **106.823** | -0.002 | +0.135 | **scartata**: WSE non supera il massimo precedente 434.429 m (scalino 39, Q 106.688 m³/s); la portata invece è maggiore |
| 41 | 434.467 | 108.681 | +0.040 | +1.858 | tenuta |
| **42** | **433.860** | **115.576** | -0.608 | +6.895 | **scartata**: WSE non supera il massimo precedente 434.467 m (scalino 41, Q 108.681 m³/s); la portata invece è maggiore |

### B04000

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 434.199 | 113.650 | +0.018 | +1.692 | tenuta |
| 38 | 434.216 | 115.531 | +0.017 | +1.882 | tenuta |
| 39 | 434.251 | 118.402 | +0.035 | +2.870 | tenuta |
| **40** | **434.249** | **119.097** | -0.002 | +0.695 | **scartata**: WSE non supera il massimo precedente 434.251 m (scalino 39, Q 118.402 m³/s); la portata invece è maggiore |
| 41 | 434.268 | 120.671 | +0.019 | +1.575 | tenuta |
| **42** | **434.224** | **129.126** | -0.044 | +8.455 | **scartata**: WSE non supera il massimo precedente 434.268 m (scalino 41, Q 120.671 m³/s); la portata invece è maggiore |

### B04050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 433.749 | 107.072 | +0.010 | +1.979 | tenuta |
| 40 | 433.752 | 108.402 | +0.003 | +1.331 | tenuta |
| 41 | 433.758 | 109.184 | +0.006 | +0.781 | tenuta |
| **42** | **433.732** | **118.080** | -0.027 | +8.897 | **scartata**: WSE non supera il massimo precedente 433.758 m (scalino 41, Q 109.184 m³/s); la portata invece è maggiore |

### B07050

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 27 | 426.800 | 65.053 | +0.033 | +1.486 | tenuta |
| 28 | 426.832 | 66.552 | +0.032 | +1.498 | tenuta |
| 29 | 426.866 | 68.051 | +0.033 | +1.500 | tenuta |
| **30** | **426.858** | **69.986** | -0.008 | +1.935 | **scartata**: WSE non supera il massimo precedente 426.866 m (scalino 29, Q 68.051 m³/s); la portata invece è maggiore |
| 31 | 426.868 | 71.593 | +0.010 | +1.607 | tenuta |
| 32 | 426.881 | 73.023 | +0.013 | +1.430 | tenuta |
| 33 | 426.893 | 74.381 | +0.013 | +1.357 | tenuta |
| 34 | 426.934 | 75.613 | +0.041 | +1.232 | tenuta |
| **35** | **426.914** | **76.795** | -0.020 | +1.182 | **scartata**: WSE non supera il massimo precedente 426.934 m (scalino 34, Q 75.613 m³/s); la portata invece è maggiore |
| 36 | 426.952 | 77.968 | +0.038 | +1.172 | tenuta |

### B12400

12 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 23 | 412.171 | 119.138 | +0.035 | +5.834 | tenuta |
| 24 | 412.196 | 124.998 | +0.025 | +5.860 | tenuta |
| 25 | 412.205 | 130.637 | +0.008 | +5.640 | tenuta |
| **26** | **412.198** | **136.257** | -0.007 | +5.620 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **27** | **412.159** | **141.906** | -0.039 | +5.649 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **28** | **412.063** | **147.493** | -0.095 | +5.587 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **29** | **411.903** | **153.155** | -0.161 | +5.662 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **30** | **411.901** | **158.927** | -0.002 | +5.771 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **31** | **411.922** | **164.602** | +0.021 | +5.676 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **32** | **411.950** | **170.220** | +0.027 | +5.618 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **33** | **411.988** | **175.695** | +0.038 | +5.475 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **34** | **412.032** | **181.022** | +0.044 | +5.327 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **35** | **412.073** | **186.492** | +0.040 | +5.470 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **36** | **412.111** | **191.417** | +0.038 | +4.925 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| **37** | **412.160** | **197.838** | +0.049 | +6.421 | **scartata**: WSE non supera il massimo precedente 412.205 m (scalino 25, Q 130.637 m³/s); la portata invece è maggiore |
| 38 | 412.207 | 203.718 | +0.047 | +5.880 | tenuta |

### B13050

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 8 | 406.413 | 33.975 | +0.136 | +6.083 | tenuta |
| 9 | 406.560 | 39.144 | +0.147 | +5.169 | tenuta |
| 10 | 406.724 | 45.495 | +0.164 | +6.351 | tenuta |
| **11** | **406.394** | **50.395** | -0.330 | +4.900 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **12** | **406.151** | **56.051** | -0.243 | +5.656 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **13** | **406.223** | **61.797** | +0.072 | +5.745 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **14** | **406.316** | **68.207** | +0.093 | +6.410 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **15** | **406.407** | **73.073** | +0.091 | +4.866 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **16** | **406.517** | **79.480** | +0.110 | +6.407 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **17** | **406.598** | **85.093** | +0.080 | +5.613 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| **18** | **406.700** | **90.658** | +0.102 | +5.566 | **scartata**: WSE non supera il massimo precedente 406.724 m (scalino 10, Q 45.495 m³/s); la portata invece è maggiore |
| 19 | 406.843 | 96.432 | +0.144 | +5.774 | tenuta |
| … | | | | | |
| 22 | 407.074 | 113.297 | +0.099 | +5.431 | tenuta |
| 23 | 407.135 | 119.145 | +0.061 | +5.849 | tenuta |
| 24 | 407.164 | 124.987 | +0.029 | +5.841 | tenuta |
| **25** | **407.135** | **130.636** | -0.029 | +5.649 | **scartata**: WSE non supera il massimo precedente 407.164 m (scalino 24, Q 124.987 m³/s); la portata invece è maggiore |
| 26 | 407.170 | 136.232 | +0.035 | +5.596 | tenuta |

### B13100

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 2 | 403.885 | 0.444 | +0.380 | +0.444 | tenuta |
| 3 | 404.231 | 5.683 | +0.346 | +5.239 | tenuta |
| 4 | 404.250 | 11.404 | +0.018 | +5.721 | tenuta |
| **5** | **404.178** | **16.995** | -0.071 | +5.591 | **scartata**: WSE non supera il massimo precedente 404.250 m (scalino 4, Q 11.404 m³/s); la portata invece è maggiore |
| **6** | **404.147** | **22.774** | -0.032 | +5.778 | **scartata**: WSE non supera il massimo precedente 404.250 m (scalino 4, Q 11.404 m³/s); la portata invece è maggiore |
| **7** | **404.210** | **28.167** | +0.064 | +5.394 | **scartata**: WSE non supera il massimo precedente 404.250 m (scalino 4, Q 11.404 m³/s); la portata invece è maggiore |
| 8 | 404.278 | 33.980 | +0.068 | +5.813 | tenuta |
| … | | | | | |
| 17 | 405.061 | 85.062 | +0.047 | +5.603 | tenuta |
| 18 | 405.107 | 90.639 | +0.046 | +5.577 | tenuta |
| 19 | 405.153 | 96.425 | +0.046 | +5.786 | tenuta |
| **20** | **405.072** | **102.353** | -0.081 | +5.927 | **scartata**: WSE non supera il massimo precedente 405.153 m (scalino 19, Q 96.425 m³/s); la portata invece è maggiore |
| 21 | 405.243 | 107.878 | +0.171 | +5.526 | tenuta |

### B13150

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 6 | 404.127 | 22.744 | +0.145 | +5.678 | tenuta |
| 7 | 404.263 | 28.004 | +0.135 | +5.261 | tenuta |
| 8 | 404.412 | 33.977 | +0.150 | +5.973 | tenuta |
| **9** | **404.351** | **39.185** | -0.061 | +5.208 | **scartata**: WSE non supera il massimo precedente 404.412 m (scalino 8, Q 33.977 m³/s); la portata invece è maggiore |
| **10** | **404.282** | **45.392** | -0.069 | +6.208 | **scartata**: WSE non supera il massimo precedente 404.412 m (scalino 8, Q 33.977 m³/s); la portata invece è maggiore |
| **11** | **404.348** | **50.381** | +0.066 | +4.989 | **scartata**: WSE non supera il massimo precedente 404.412 m (scalino 8, Q 33.977 m³/s); la portata invece è maggiore |
| 12 | 404.442 | 55.976 | +0.095 | +5.595 | tenuta |

### B13200

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 36 | 405.921 | 191.354 | +0.017 | +4.930 | tenuta |
| 37 | 405.922 | 197.754 | +0.001 | +6.399 | tenuta |
| 38 | 405.925 | 203.452 | +0.003 | +5.699 | tenuta |
| **39** | **405.921** | **208.115** | -0.004 | +4.663 | **scartata**: WSE non supera il massimo precedente 405.925 m (scalino 38, Q 203.452 m³/s); la portata invece è maggiore |
| 40 | 405.926 | 214.162 | +0.005 | +6.047 | tenuta |

### B13250

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 36 | 404.989 | 175.657 | +0.025 | +4.456 | tenuta |
| 37 | 405.035 | 181.425 | +0.046 | +5.769 | tenuta |
| 38 | 405.065 | 186.462 | +0.030 | +5.037 | tenuta |
| **39** | **405.042** | **190.522** | -0.023 | +4.060 | **scartata**: WSE non supera il massimo precedente 405.065 m (scalino 38, Q 186.462 m³/s); la portata invece è maggiore |
| 40 | 405.075 | 195.751 | +0.033 | +5.229 | tenuta |

### B13300

8 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 23 | 403.081 | 109.120 | +0.036 | +5.574 | tenuta |
| 24 | 403.114 | 114.674 | +0.033 | +5.554 | tenuta |
| 25 | 403.142 | 120.030 | +0.028 | +5.356 | tenuta |
| **26** | **403.016** | **125.095** | -0.126 | +5.065 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **27** | **402.995** | **130.557** | -0.021 | +5.462 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **28** | **402.995** | **135.870** | +0.001 | +5.313 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **29** | **403.022** | **140.962** | +0.026 | +5.093 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **30** | **403.048** | **146.243** | +0.027 | +5.281 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **31** | **403.075** | **151.341** | +0.027 | +5.098 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **32** | **403.105** | **156.462** | +0.030 | +5.121 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| **33** | **403.134** | **161.399** | +0.029 | +4.937 | **scartata**: WSE non supera il massimo precedente 403.142 m (scalino 25, Q 120.030 m³/s); la portata invece è maggiore |
| 34 | 403.165 | 166.247 | +0.030 | +4.848 | tenuta |

### B13350

11 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 10 | 400.568 | 41.388 | +0.114 | +5.779 | tenuta |
| 11 | 400.665 | 46.079 | +0.097 | +4.691 | tenuta |
| 12 | 400.780 | 51.289 | +0.115 | +5.210 | tenuta |
| **13** | **400.644** | **56.673** | -0.136 | +5.384 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **14** | **400.388** | **62.686** | -0.255 | +6.013 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **15** | **400.443** | **67.053** | +0.055 | +4.367 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **16** | **400.518** | **73.193** | +0.075 | +6.139 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **17** | **400.579** | **77.924** | +0.060 | +4.731 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **18** | **400.641** | **82.636** | +0.063 | +4.712 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| **19** | **400.740** | **87.829** | +0.099 | +5.193 | **scartata**: WSE non supera il massimo precedente 400.780 m (scalino 12, Q 51.289 m³/s); la portata invece è maggiore |
| 20 | 400.786 | 93.195 | +0.045 | +5.365 | tenuta |
| … | | | | | |
| 26 | 401.184 | 125.054 | +0.064 | +5.092 | tenuta |
| 27 | 401.260 | 130.557 | +0.076 | +5.503 | tenuta |
| 28 | 401.310 | 135.708 | +0.050 | +5.151 | tenuta |
| **29** | **401.260** | **140.962** | -0.050 | +5.254 | **scartata**: WSE non supera il massimo precedente 401.310 m (scalino 28, Q 135.708 m³/s); la portata invece è maggiore |
| **30** | **401.260** | **146.242** | +0.000 | +5.280 | **scartata**: WSE non supera il massimo precedente 401.310 m (scalino 28, Q 135.708 m³/s); la portata invece è maggiore |
| **31** | **401.306** | **151.343** | +0.046 | +5.101 | **scartata**: WSE non supera il massimo precedente 401.310 m (scalino 28, Q 135.708 m³/s); la portata invece è maggiore |
| 32 | 401.349 | 156.418 | +0.043 | +5.075 | tenuta |
| … | | | | | |
| 36 | 401.482 | 175.609 | +0.007 | +4.364 | tenuta |
| 37 | 401.526 | 181.296 | +0.043 | +5.687 | tenuta |
| 38 | 401.575 | 186.278 | +0.049 | +4.982 | tenuta |
| **39** | **401.572** | **190.291** | -0.003 | +4.013 | **scartata**: WSE non supera il massimo precedente 401.575 m (scalino 38, Q 186.278 m³/s); la portata invece è maggiore |
| 40 | 401.600 | 195.400 | +0.028 | +5.110 | tenuta |

### B13400

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 401.152 | 146.233 | +0.059 | +5.271 | tenuta |
| 31 | 401.178 | 151.335 | +0.026 | +5.101 | tenuta |
| 32 | 401.214 | 156.411 | +0.036 | +5.076 | tenuta |
| **33** | **401.114** | **161.391** | -0.101 | +4.980 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **34** | **400.888** | **166.248** | -0.226 | +4.857 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **35** | **400.964** | **171.260** | +0.076 | +5.012 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **36** | **401.146** | **175.617** | +0.182 | +4.356 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **37** | **401.181** | **181.311** | +0.035 | +5.695 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **38** | **401.207** | **186.411** | +0.026 | +5.100 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **39** | **401.194** | **190.484** | -0.013 | +4.073 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| **40** | **401.178** | **195.665** | -0.016 | +5.181 | **scartata**: WSE non supera il massimo precedente 401.214 m (scalino 32, Q 156.411 m³/s); la portata invece è maggiore |
| 41 | 401.269 | 199.946 | +0.090 | +4.280 | tenuta |
| **42** | **401.137** | **203.933** | -0.131 | +3.988 | **scartata**: WSE non supera il massimo precedente 401.269 m (scalino 41, Q 199.946 m³/s); la portata invece è maggiore |

### B13500

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 399.380 | 151.397 | +0.055 | +5.151 | tenuta |
| 32 | 399.402 | 156.401 | +0.022 | +5.004 | tenuta |
| 33 | 399.438 | 161.418 | +0.035 | +5.017 | tenuta |
| **34** | **399.417** | **166.260** | -0.021 | +4.842 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **35** | **399.297** | **171.275** | -0.120 | +5.015 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **36** | **399.314** | **175.663** | +0.017 | +4.388 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **37** | **399.341** | **181.433** | +0.026 | +5.770 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **38** | **399.367** | **186.460** | +0.026 | +5.028 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **39** | **399.389** | **190.528** | +0.023 | +4.068 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| **40** | **399.418** | **195.647** | +0.029 | +5.119 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 33, Q 161.418 m³/s); la portata invece è maggiore |
| 41 | 399.446 | 199.893 | +0.028 | +4.246 | tenuta |

### B13600

12 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 396.437 | 56.321 | +0.122 | +4.995 | tenuta |
| 14 | 396.531 | 62.694 | +0.094 | +6.373 | tenuta |
| 15 | 396.565 | 67.059 | +0.035 | +4.365 | tenuta |
| **16** | **396.540** | **73.140** | -0.025 | +6.081 | **scartata**: WSE non supera il massimo precedente 396.565 m (scalino 15, Q 67.059 m³/s); la portata invece è maggiore |
| **17** | **396.505** | **77.934** | -0.035 | +4.795 | **scartata**: WSE non supera il massimo precedente 396.565 m (scalino 15, Q 67.059 m³/s); la portata invece è maggiore |
| **18** | **396.519** | **82.640** | +0.014 | +4.706 | **scartata**: WSE non supera il massimo precedente 396.565 m (scalino 15, Q 67.059 m³/s); la portata invece è maggiore |
| **19** | **396.544** | **87.871** | +0.025 | +5.231 | **scartata**: WSE non supera il massimo precedente 396.565 m (scalino 15, Q 67.059 m³/s); la portata invece è maggiore |
| 20 | 396.599 | 93.192 | +0.055 | +5.320 | tenuta |
| … | | | | | |
| 24 | 396.722 | 114.677 | +0.032 | +5.559 | tenuta |
| 25 | 396.748 | 119.965 | +0.025 | +5.287 | tenuta |
| 26 | 396.749 | 125.192 | +0.001 | +5.227 | tenuta |
| **27** | **396.681** | **130.555** | -0.068 | +5.363 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **28** | **396.709** | **135.799** | +0.028 | +5.244 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **29** | **396.730** | **140.961** | +0.021 | +5.162 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **30** | **396.716** | **146.241** | -0.014 | +5.279 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **31** | **396.704** | **151.323** | -0.012 | +5.082 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **32** | **396.699** | **156.406** | -0.005 | +5.084 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **33** | **396.719** | **161.399** | +0.020 | +4.993 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| **34** | **396.745** | **166.343** | +0.026 | +4.943 | **scartata**: WSE non supera il massimo precedente 396.749 m (scalino 26, Q 125.192 m³/s); la portata invece è maggiore |
| 35 | 396.769 | 171.170 | +0.025 | +4.827 | tenuta |

### B13800

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 9 | 393.719 | 35.555 | +0.090 | +4.598 | tenuta |
| 10 | 393.831 | 41.385 | +0.111 | +5.830 | tenuta |
| 11 | 393.959 | 46.056 | +0.128 | +4.671 | tenuta |
| **12** | **393.914** | **51.324** | -0.045 | +5.268 | **scartata**: WSE non supera il massimo precedente 393.959 m (scalino 11, Q 46.056 m³/s); la portata invece è maggiore |
| **13** | **393.929** | **56.803** | +0.015 | +5.480 | **scartata**: WSE non supera il massimo precedente 393.959 m (scalino 11, Q 46.056 m³/s); la portata invece è maggiore |
| 14 | 394.000 | 62.692 | +0.071 | +5.888 | tenuta |

### B13950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 394.219 | 186.823 | +0.032 | +3.455 | tenuta |
| 40 | 394.251 | 191.380 | +0.032 | +4.557 | tenuta |
| 41 | 394.312 | 195.231 | +0.061 | +3.850 | tenuta |
| **42** | **394.298** | **199.083** | -0.014 | +3.852 | **scartata**: WSE non supera il massimo precedente 394.312 m (scalino 41, Q 195.231 m³/s); la portata invece è maggiore |

### B14050

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 19 | 392.116 | 87.865 | +0.040 | +5.228 | tenuta |
| 20 | 392.145 | 93.192 | +0.029 | +5.327 | tenuta |
| 21 | 392.165 | 98.367 | +0.020 | +5.175 | tenuta |
| **22** | **392.134** | **103.553** | -0.031 | +5.186 | **scartata**: WSE non supera il massimo precedente 392.165 m (scalino 21, Q 98.367 m³/s); la portata invece è maggiore |
| **23** | **392.041** | **109.126** | -0.092 | +5.573 | **scartata**: WSE non supera il massimo precedente 392.165 m (scalino 21, Q 98.367 m³/s); la portata invece è maggiore |
| **24** | **392.054** | **114.672** | +0.013 | +5.546 | **scartata**: WSE non supera il massimo precedente 392.165 m (scalino 21, Q 98.367 m³/s); la portata invece è maggiore |
| **25** | **392.104** | **119.980** | +0.050 | +5.308 | **scartata**: WSE non supera il massimo precedente 392.165 m (scalino 21, Q 98.367 m³/s); la portata invece è maggiore |
| **26** | **392.132** | **125.312** | +0.029 | +5.332 | **scartata**: WSE non supera il massimo precedente 392.165 m (scalino 21, Q 98.367 m³/s); la portata invece è maggiore |
| 27 | 392.180 | 130.553 | +0.047 | +5.241 | tenuta |

### B14150

10 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 392.164 | 144.162 | +0.038 | +4.857 | tenuta |
| 31 | 392.201 | 148.776 | +0.037 | +4.614 | tenuta |
| 32 | 392.230 | 153.123 | +0.029 | +4.347 | tenuta |
| **33** | **392.223** | **157.263** | -0.007 | +4.140 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **34** | **392.207** | **161.067** | -0.016 | +3.804 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **35** | **392.185** | **164.844** | -0.022 | +3.776 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **36** | **392.191** | **168.060** | +0.007 | +3.216 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **37** | **392.196** | **172.142** | +0.005 | +4.082 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **38** | **392.203** | **175.500** | +0.006 | +3.358 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **39** | **392.208** | **178.106** | +0.005 | +2.606 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **40** | **392.216** | **181.345** | +0.007 | +3.238 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **41** | **392.221** | **183.893** | +0.006 | +2.548 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |
| **42** | **392.225** | **186.154** | +0.003 | +2.261 | **scartata**: WSE non supera il massimo precedente 392.230 m (scalino 32, Q 153.123 m³/s); la portata invece è maggiore |

### B14200

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 391.817 | 168.857 | +0.009 | +2.119 | tenuta |
| 40 | 391.831 | 171.485 | +0.013 | +2.628 | tenuta |
| 41 | 391.840 | 173.589 | +0.010 | +2.104 | tenuta |
| **42** | **391.833** | **175.500** | -0.007 | +1.911 | **scartata**: WSE non supera il massimo precedente 391.840 m (scalino 41, Q 173.589 m³/s); la portata invece è maggiore |

### B14400

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 36 | 389.856 | 153.503 | +0.007 | +1.843 | tenuta |
| 37 | 389.862 | 155.787 | +0.006 | +2.284 | tenuta |
| 38 | 389.862 | 157.662 | +0.000 | +1.875 | tenuta |
| **39** | **389.858** | **159.055** | -0.004 | +1.393 | **scartata**: WSE non supera il massimo precedente 389.862 m (scalino 38, Q 157.662 m³/s); la portata invece è maggiore |
| **40** | **389.855** | **160.755** | -0.003 | +1.700 | **scartata**: WSE non supera il massimo precedente 389.862 m (scalino 38, Q 157.662 m³/s); la portata invece è maggiore |
| **41** | **389.858** | **162.159** | +0.003 | +1.404 | **scartata**: WSE non supera il massimo precedente 389.862 m (scalino 38, Q 157.662 m³/s); la portata invece è maggiore |
| **42** | **389.849** | **163.440** | -0.008 | +1.281 | **scartata**: WSE non supera il massimo precedente 389.862 m (scalino 38, Q 157.662 m³/s); la portata invece è maggiore |

### B14450

10 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 26 | 389.137 | 121.883 | +0.024 | +4.144 | tenuta |
| 27 | 389.153 | 125.731 | +0.016 | +3.848 | tenuta |
| 28 | 389.163 | 129.025 | +0.010 | +3.295 | tenuta |
| **29** | **389.160** | **132.023** | -0.003 | +2.998 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **30** | **389.145** | **134.852** | -0.016 | +2.829 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **31** | **389.133** | **137.432** | -0.012 | +2.580 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **32** | **389.137** | **139.726** | +0.004 | +2.294 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **33** | **389.147** | **141.923** | +0.010 | +2.196 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **34** | **389.149** | **143.847** | +0.002 | +1.924 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **35** | **389.152** | **145.656** | +0.003 | +1.808 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **36** | **389.154** | **147.239** | +0.002 | +1.584 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **37** | **389.156** | **149.224** | +0.002 | +1.985 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| **38** | **389.160** | **150.807** | +0.004 | +1.583 | **scartata**: WSE non supera il massimo precedente 389.163 m (scalino 28, Q 129.025 m³/s); la portata invece è maggiore |
| 39 | 389.166 | 151.968 | +0.006 | +1.161 | tenuta |

### B16210

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 384.106 | 119.205 | +0.035 | +2.425 | tenuta |
| 25 | 384.140 | 122.056 | +0.034 | +2.851 | tenuta |
| 26 | 384.161 | 124.338 | +0.021 | +2.282 | tenuta |
| **27** | **384.097** | **126.783** | -0.064 | +2.445 | **scartata**: WSE non supera il massimo precedente 384.161 m (scalino 26, Q 124.338 m³/s); la portata invece è maggiore |
| **28** | **384.116** | **128.858** | +0.019 | +2.075 | **scartata**: WSE non supera il massimo precedente 384.161 m (scalino 26, Q 124.338 m³/s); la portata invece è maggiore |
| **29** | **384.133** | **130.678** | +0.017 | +1.820 | **scartata**: WSE non supera il massimo precedente 384.161 m (scalino 26, Q 124.338 m³/s); la portata invece è maggiore |
| **30** | **384.147** | **132.157** | +0.014 | +1.479 | **scartata**: WSE non supera il massimo precedente 384.161 m (scalino 26, Q 124.338 m³/s); la portata invece è maggiore |
| **31** | **384.161** | **133.507** | +0.014 | +1.350 | **scartata**: WSE non supera il massimo precedente 384.161 m (scalino 26, Q 124.338 m³/s); la portata invece è maggiore |
| 32 | 384.173 | 134.861 | +0.012 | +1.354 | tenuta |

### B16230

21 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 384.131 | 87.473 | +0.079 | +5.496 | tenuta |
| 16 | 384.211 | 93.539 | +0.080 | +6.066 | tenuta |
| 17 | 384.278 | 98.339 | +0.067 | +4.800 | tenuta |
| **18** | **383.961** | **102.350** | -0.317 | +4.011 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **19** | **383.987** | **105.835** | +0.027 | +3.486 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **20** | **384.011** | **108.971** | +0.023 | +3.136 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **21** | **384.031** | **111.869** | +0.020 | +2.898 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **22** | **384.048** | **114.316** | +0.017 | +2.447 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **23** | **384.058** | **116.733** | +0.010 | +2.418 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **24** | **384.070** | **119.229** | +0.012 | +2.495 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **25** | **384.085** | **122.034** | +0.015 | +2.805 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **26** | **384.071** | **124.018** | -0.014 | +1.983 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **27** | **384.077** | **124.697** | +0.006 | +0.679 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **28** | **384.039** | **131.769** | -0.038 | +7.072 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **29** | **384.028** | **134.191** | -0.011 | +2.422 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **30** | **384.007** | **131.415** | -0.021 | -2.776 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **31** | **383.986** | **132.719** | -0.021 | +1.304 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **32** | **383.991** | **132.914** | +0.005 | +0.195 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **33** | **383.611** | **112.172** | -0.380 | -20.742 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **34** | **383.971** | **139.365** | +0.360 | +27.192 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **35** | **384.070** | **135.582** | +0.099 | -3.782 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **36** | **384.128** | **139.946** | +0.058 | +4.364 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **37** | **384.186** | **141.436** | +0.058 | +1.490 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| **38** | **384.228** | **141.970** | +0.042 | +0.534 | **scartata**: WSE non supera il massimo precedente 384.278 m (scalino 17, Q 98.339 m³/s); la portata invece è maggiore |
| 39 | 384.281 | 144.707 | +0.053 | +2.736 | tenuta |

### B16250

11 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 21 | 383.755 | 111.889 | +0.023 | +2.963 | tenuta |
| 22 | 383.774 | 114.368 | +0.018 | +2.479 | tenuta |
| 23 | 383.791 | 116.777 | +0.018 | +2.408 | tenuta |
| **24** | **383.783** | **119.205** | -0.008 | +2.429 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **25** | **383.742** | **122.058** | -0.041 | +2.853 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **26** | **383.702** | **124.351** | -0.041 | +2.293 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **27** | **383.676** | **126.782** | -0.025 | +2.431 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **28** | **383.646** | **128.860** | -0.030 | +2.077 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **29** | **383.628** | **130.682** | -0.018 | +1.823 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **30** | **383.713** | **132.159** | +0.085 | +1.477 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **31** | **383.693** | **133.493** | -0.020 | +1.333 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **32** | **383.654** | **135.010** | -0.039 | +1.517 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **33** | **381.257** | **135.180** | -2.397 | +0.170 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| **34** | **383.757** | **137.462** | +2.500 | +2.282 | **scartata**: WSE non supera il massimo precedente 383.791 m (scalino 23, Q 116.777 m³/s); la portata invece è maggiore |
| 35 | 383.936 | 138.636 | +0.178 | +1.174 | tenuta |

### B16270

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 384.113 | 134.082 | +0.039 | +2.115 | tenuta |
| 31 | 384.149 | 136.527 | +0.037 | +2.445 | tenuta |
| 32 | 384.183 | 139.440 | +0.033 | +2.913 | tenuta |
| **33** | **381.804** | **137.886** | -2.379 | -1.554 | **scartata**: WSE non supera il massimo precedente 384.183 m (scalino 32, Q 139.440 m³/s); anche la portata non cresce |
| 34 | 384.256 | 142.406 | +2.452 | +4.520 | tenuta |

### B16290

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 384.295 | 124.556 | +0.034 | +2.981 | tenuta |
| 31 | 384.329 | 127.455 | +0.034 | +2.899 | tenuta |
| 32 | 384.362 | 130.529 | +0.032 | +3.074 | tenuta |
| **33** | **381.694** | **144.242** | -2.668 | +13.713 | **scartata**: WSE non supera il massimo precedente 384.362 m (scalino 32, Q 130.529 m³/s); la portata invece è maggiore |
| 34 | 384.427 | 134.717 | +2.733 | -9.525 | tenuta |

### B16310

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 384.109 | 109.428 | +0.034 | +2.248 | tenuta |
| 31 | 384.142 | 111.601 | +0.033 | +2.173 | tenuta |
| 32 | 384.172 | 113.909 | +0.030 | +2.308 | tenuta |
| **33** | **382.300** | **148.514** | -1.872 | +34.605 | **scartata**: WSE non supera il massimo precedente 384.172 m (scalino 32, Q 113.909 m³/s); la portata invece è maggiore |
| 34 | 384.238 | 117.290 | +1.938 | -31.224 | tenuta |

### B16330

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 384.138 | 106.686 | +0.041 | +1.875 | tenuta |
| 31 | 384.177 | 108.495 | +0.039 | +1.809 | tenuta |
| 32 | 384.214 | 110.407 | +0.037 | +1.912 | tenuta |
| **33** | **382.320** | **155.397** | -1.894 | +44.990 | **scartata**: WSE non supera il massimo precedente 384.214 m (scalino 32, Q 110.407 m³/s); la portata invece è maggiore |
| 34 | 384.287 | 113.386 | +1.966 | -42.011 | tenuta |

### B16350

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 383.797 | 120.652 | +0.045 | +2.083 | tenuta |
| 31 | 383.840 | 122.697 | +0.043 | +2.045 | tenuta |
| 32 | 383.882 | 124.790 | +0.042 | +2.093 | tenuta |
| **33** | **383.199** | **164.548** | -0.684 | +39.758 | **scartata**: WSE non supera il massimo precedente 383.882 m (scalino 32, Q 124.790 m³/s); la portata invece è maggiore |
| 34 | 383.960 | 128.273 | +0.761 | -36.275 | tenuta |

### B16370

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 383.381 | 125.467 | +0.044 | +2.396 | tenuta |
| 31 | 383.424 | 127.824 | +0.043 | +2.357 | tenuta |
| 32 | 383.467 | 130.245 | +0.043 | +2.421 | tenuta |
| **33** | **381.765** | **165.382** | -1.701 | +35.137 | **scartata**: WSE non supera il massimo precedente 383.467 m (scalino 32, Q 130.245 m³/s); la portata invece è maggiore |
| 34 | 383.545 | 134.294 | +1.780 | -31.088 | tenuta |

### B16390

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 383.319 | 134.953 | +0.027 | +2.835 | tenuta |
| 31 | 383.345 | 137.791 | +0.025 | +2.838 | tenuta |
| 32 | 383.372 | 140.672 | +0.028 | +2.880 | tenuta |
| **33** | **383.108** | **174.196** | -0.264 | +33.524 | **scartata**: WSE non supera il massimo precedente 383.372 m (scalino 32, Q 140.672 m³/s); la portata invece è maggiore |
| 34 | 383.421 | 145.551 | +0.313 | -28.646 | tenuta |

### B16410

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 383.323 | 136.066 | +0.034 | +2.742 | tenuta |
| 32 | 383.357 | 138.837 | +0.034 | +2.772 | tenuta |
| 33 | 383.521 | 176.097 | +0.164 | +37.260 | tenuta |
| **34** | **383.422** | **143.726** | -0.099 | -32.371 | **scartata**: WSE non supera il massimo precedente 383.521 m (scalino 33, Q 176.097 m³/s); anche la portata non cresce |
| **35** | **383.452** | **145.781** | +0.030 | +2.054 | **scartata**: WSE non supera il massimo precedente 383.521 m (scalino 33, Q 176.097 m³/s); anche la portata non cresce |
| **36** | **383.481** | **147.661** | +0.029 | +1.880 | **scartata**: WSE non supera il massimo precedente 383.521 m (scalino 33, Q 176.097 m³/s); anche la portata non cresce |
| **37** | **383.515** | **150.358** | +0.034 | +2.697 | **scartata**: WSE non supera il massimo precedente 383.521 m (scalino 33, Q 176.097 m³/s); anche la portata non cresce |
| 38 | 383.546 | 153.118 | +0.031 | +2.760 | tenuta |

### B16430

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 383.303 | 131.881 | +0.037 | +2.511 | tenuta |
| 32 | 383.338 | 134.469 | +0.035 | +2.588 | tenuta |
| 33 | 383.518 | 174.693 | +0.180 | +40.224 | tenuta |
| **34** | **383.406** | **139.211** | -0.112 | -35.482 | **scartata**: WSE non supera il massimo precedente 383.518 m (scalino 33, Q 174.693 m³/s); anche la portata non cresce |
| **35** | **383.438** | **141.152** | +0.032 | +1.941 | **scartata**: WSE non supera il massimo precedente 383.518 m (scalino 33, Q 174.693 m³/s); anche la portata non cresce |
| **36** | **383.469** | **142.934** | +0.031 | +1.782 | **scartata**: WSE non supera il massimo precedente 383.518 m (scalino 33, Q 174.693 m³/s); anche la portata non cresce |
| **37** | **383.504** | **145.574** | +0.035 | +2.639 | **scartata**: WSE non supera il massimo precedente 383.518 m (scalino 33, Q 174.693 m³/s); anche la portata non cresce |
| 38 | 383.535 | 148.260 | +0.031 | +2.686 | tenuta |

### B16450

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 383.484 | 122.933 | +0.039 | +2.518 | tenuta |
| 32 | 383.521 | 125.424 | +0.037 | +2.491 | tenuta |
| 33 | 383.865 | 150.068 | +0.344 | +24.644 | tenuta |
| **34** | **383.594** | **130.248** | -0.271 | -19.819 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **35** | **383.626** | **132.342** | +0.032 | +2.094 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **36** | **383.656** | **134.347** | +0.030 | +2.005 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **37** | **383.694** | **136.848** | +0.038 | +2.501 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **38** | **383.730** | **139.168** | +0.035 | +2.320 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **39** | **383.760** | **141.103** | +0.030 | +1.935 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **40** | **383.798** | **143.784** | +0.039 | +2.681 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **41** | **383.827** | **145.982** | +0.029 | +2.198 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |
| **42** | **383.859** | **148.354** | +0.032 | +2.372 | **scartata**: WSE non supera il massimo precedente 383.865 m (scalino 33, Q 150.068 m³/s); anche la portata non cresce |

### B16470

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 382.238 | 118.357 | +0.065 | +2.262 | tenuta |
| 32 | 382.286 | 120.798 | +0.049 | +2.441 | tenuta |
| 33 | 382.533 | 143.334 | +0.246 | +22.536 | tenuta |
| **34** | **382.365** | **125.237** | -0.167 | -18.097 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **35** | **382.394** | **127.140** | +0.029 | +1.903 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **36** | **382.419** | **128.967** | +0.025 | +1.827 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **37** | **382.447** | **131.212** | +0.028 | +2.245 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **38** | **382.468** | **133.309** | +0.021 | +2.097 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **39** | **382.481** | **135.014** | +0.013 | +1.705 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| **40** | **382.506** | **137.410** | +0.025 | +2.396 | **scartata**: WSE non supera il massimo precedente 382.533 m (scalino 33, Q 143.334 m³/s); anche la portata non cresce |
| 41 | 382.537 | 139.422 | +0.031 | +2.011 | tenuta |

### B16490

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 382.006 | 118.619 | +0.055 | +2.569 | tenuta |
| 32 | 382.042 | 121.033 | +0.037 | +2.414 | tenuta |
| 33 | 382.261 | 141.227 | +0.219 | +20.193 | tenuta |
| **34** | **382.111** | **125.400** | -0.150 | -15.827 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **35** | **382.137** | **127.294** | +0.026 | +1.895 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **36** | **382.161** | **129.091** | +0.024 | +1.797 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **37** | **382.189** | **131.232** | +0.028 | +2.140 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **38** | **382.212** | **133.203** | +0.024 | +1.971 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **39** | **382.229** | **134.818** | +0.017 | +1.615 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| **40** | **382.250** | **136.958** | +0.021 | +2.141 | **scartata**: WSE non supera il massimo precedente 382.261 m (scalino 33, Q 141.227 m³/s); anche la portata non cresce |
| 41 | 382.267 | 138.828 | +0.017 | +1.869 | tenuta |

### B16510

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 381.899 | 127.378 | +0.045 | +2.902 | tenuta |
| 32 | 381.937 | 129.978 | +0.038 | +2.600 | tenuta |
| 33 | 382.155 | 149.139 | +0.217 | +19.161 | tenuta |
| **34** | **382.004** | **134.569** | -0.151 | -14.571 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **35** | **382.029** | **136.529** | +0.026 | +1.961 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **36** | **382.053** | **138.371** | +0.024 | +1.842 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **37** | **382.084** | **140.554** | +0.030 | +2.183 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **38** | **382.108** | **142.523** | +0.024 | +1.968 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **39** | **382.126** | **144.133** | +0.019 | +1.610 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| **40** | **382.150** | **146.237** | +0.023 | +2.104 | **scartata**: WSE non supera il massimo precedente 382.155 m (scalino 33, Q 149.139 m³/s); anche la portata non cresce |
| 41 | 382.169 | 148.015 | +0.020 | +1.778 | tenuta |

### B16530

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 381.494 | 135.086 | +0.044 | +3.378 | tenuta |
| 32 | 381.523 | 138.154 | +0.029 | +3.069 | tenuta |
| 33 | 381.680 | 158.854 | +0.158 | +20.700 | tenuta |
| **34** | **381.570** | **143.643** | -0.111 | -15.212 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| **35** | **381.594** | **145.975** | +0.025 | +2.333 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| **36** | **381.616** | **148.195** | +0.022 | +2.220 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| **37** | **381.642** | **150.793** | +0.026 | +2.597 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| **38** | **381.668** | **153.140** | +0.025 | +2.347 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| **39** | **381.680** | **155.056** | +0.013 | +1.917 | **scartata**: WSE non supera il massimo precedente 381.680 m (scalino 33, Q 158.854 m³/s); anche la portata non cresce |
| 40 | 381.687 | 157.497 | +0.007 | +2.441 | tenuta |

### B16550

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 381.217 | 135.024 | +0.033 | +3.399 | tenuta |
| 32 | 381.247 | 138.040 | +0.031 | +3.015 | tenuta |
| 33 | 381.320 | 157.854 | +0.073 | +19.814 | tenuta |
| **34** | **381.313** | **143.407** | -0.008 | -14.447 | **scartata**: WSE non supera il massimo precedente 381.320 m (scalino 33, Q 157.854 m³/s); anche la portata non cresce |
| 35 | 381.326 | 145.736 | +0.014 | +2.329 | tenuta |

### B16570

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 379.453 | 132.484 | +0.057 | +3.164 | tenuta |
| 31 | 379.496 | 135.838 | +0.043 | +3.354 | tenuta |
| 32 | 379.628 | 138.904 | +0.132 | +3.067 | tenuta |
| **33** | **379.062** | **155.067** | -0.566 | +16.163 | **scartata**: WSE non supera il massimo precedente 379.628 m (scalino 32, Q 138.904 m³/s); la portata invece è maggiore |
| 34 | 379.678 | 144.186 | +0.616 | -10.881 | tenuta |

### B16630

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 380.845 | 145.892 | +0.043 | +3.706 | tenuta |
| 32 | 380.882 | 149.324 | +0.037 | +3.432 | tenuta |
| 33 | 380.952 | 164.793 | +0.070 | +15.469 | tenuta |
| **34** | **380.948** | **155.437** | -0.004 | -9.356 | **scartata**: WSE non supera il massimo precedente 380.952 m (scalino 33, Q 164.793 m³/s); anche la portata non cresce |
| 35 | 380.978 | 158.177 | +0.030 | +2.740 | tenuta |

### B16650

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 380.763 | 149.908 | +0.038 | +3.672 | tenuta |
| 32 | 380.795 | 153.470 | +0.033 | +3.562 | tenuta |
| 33 | 380.860 | 167.808 | +0.065 | +14.338 | tenuta |
| **34** | **380.856** | **159.644** | -0.004 | -8.164 | **scartata**: WSE non supera il massimo precedente 380.860 m (scalino 33, Q 167.808 m³/s); anche la portata non cresce |
| 35 | 380.884 | 162.397 | +0.028 | +2.753 | tenuta |

### B16710

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 380.490 | 148.239 | +0.038 | +3.211 | tenuta |
| 31 | 380.529 | 151.250 | +0.040 | +3.011 | tenuta |
| 32 | 380.562 | 154.379 | +0.033 | +3.129 | tenuta |
| **33** | **380.546** | **167.785** | -0.017 | +13.405 | **scartata**: WSE non supera il massimo precedente 380.562 m (scalino 32, Q 154.379 m³/s); la portata invece è maggiore |
| 34 | 380.626 | 159.195 | +0.081 | -8.590 | tenuta |

### B16850

11 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 20 | 378.685 | 122.148 | +0.044 | +6.617 | tenuta |
| 21 | 378.716 | 128.960 | +0.031 | +6.812 | tenuta |
| 22 | 378.756 | 135.265 | +0.039 | +6.305 | tenuta |
| **23** | **378.674** | **142.007** | -0.082 | +6.742 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **24** | **378.609** | **148.773** | -0.065 | +6.766 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **25** | **378.451** | **156.862** | -0.158 | +8.089 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **26** | **378.477** | **163.598** | +0.026 | +6.736 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **27** | **378.498** | **170.440** | +0.021 | +6.842 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **28** | **378.528** | **176.806** | +0.030 | +6.366 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **29** | **378.553** | **181.814** | +0.026 | +5.008 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **30** | **378.574** | **185.816** | +0.021 | +4.003 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **31** | **378.596** | **189.858** | +0.021 | +4.042 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **32** | **378.615** | **193.282** | +0.020 | +3.424 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| **33** | **378.685** | **199.495** | +0.070 | +6.212 | **scartata**: WSE non supera il massimo precedente 378.756 m (scalino 22, Q 135.265 m³/s); la portata invece è maggiore |
| 34 | 378.945 | 199.537 | +0.260 | +0.042 | tenuta |

### B17400

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 375.164 | 148.522 | +0.022 | +6.552 | tenuta |
| 25 | 375.191 | 156.823 | +0.027 | +8.301 | tenuta |
| 26 | 375.208 | 163.627 | +0.017 | +6.804 | tenuta |
| **27** | **375.189** | **170.437** | -0.019 | +6.810 | **scartata**: WSE non supera il massimo precedente 375.208 m (scalino 26, Q 163.627 m³/s); la portata invece è maggiore |
| **28** | **375.176** | **177.094** | -0.013 | +6.657 | **scartata**: WSE non supera il massimo precedente 375.208 m (scalino 26, Q 163.627 m³/s); la portata invece è maggiore |
| **29** | **375.196** | **183.914** | +0.019 | +6.819 | **scartata**: WSE non supera il massimo precedente 375.208 m (scalino 26, Q 163.627 m³/s); la portata invece è maggiore |
| 30 | 375.214 | 190.803 | +0.019 | +6.889 | tenuta |

### B17700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 374.994 | 204.413 | +0.042 | +6.656 | tenuta |
| 33 | 375.036 | 210.945 | +0.042 | +6.532 | tenuta |
| 34 | 375.074 | 217.165 | +0.039 | +6.220 | tenuta |
| **35** | **375.073** | **223.485** | -0.001 | +6.320 | **scartata**: WSE non supera il massimo precedente 375.074 m (scalino 34, Q 217.165 m³/s); la portata invece è maggiore |
| 36 | 375.106 | 229.492 | +0.033 | +6.008 | tenuta |

### B17750

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 372.332 | 173.505 | +0.129 | +6.114 | tenuta |
| 29 | 372.362 | 179.744 | +0.030 | +6.238 | tenuta |
| 30 | 372.393 | 185.945 | +0.030 | +6.202 | tenuta |
| **31** | **372.387** | **192.048** | -0.006 | +6.103 | **scartata**: WSE non supera il massimo precedente 372.393 m (scalino 30, Q 185.945 m³/s); la portata invece è maggiore |
| 32 | 372.413 | 197.993 | +0.026 | +5.945 | tenuta |

### B17850

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 4 | 369.994 | 15.159 | +0.080 | +7.586 | tenuta |
| 5 | 370.089 | 22.691 | +0.096 | +7.532 | tenuta |
| 6 | 370.169 | 30.161 | +0.080 | +7.469 | tenuta |
| **7** | **370.146** | **37.144** | -0.023 | +6.983 | **scartata**: WSE non supera il massimo precedente 370.169 m (scalino 6, Q 30.161 m³/s); la portata invece è maggiore |
| 8 | 370.286 | 44.991 | +0.140 | +7.847 | tenuta |
| **9** | **370.245** | **52.111** | -0.041 | +7.120 | **scartata**: WSE non supera il massimo precedente 370.286 m (scalino 8, Q 44.991 m³/s); la portata invece è maggiore |
| 10 | 370.304 | 60.524 | +0.059 | +8.414 | tenuta |
| **11** | **370.276** | **66.833** | -0.028 | +6.308 | **scartata**: WSE non supera il massimo precedente 370.304 m (scalino 10, Q 60.524 m³/s); la portata invece è maggiore |
| 12 | 370.319 | 74.559 | +0.043 | +7.726 | tenuta |
| … | | | | | |
| 27 | 370.793 | 181.118 | +0.023 | +6.572 | tenuta |
| 28 | 370.816 | 187.627 | +0.022 | +6.509 | tenuta |
| 29 | 370.838 | 194.121 | +0.022 | +6.494 | tenuta |
| **30** | **370.833** | **200.784** | -0.005 | +6.664 | **scartata**: WSE non supera il massimo precedente 370.838 m (scalino 29, Q 194.121 m³/s); la portata invece è maggiore |
| 31 | 370.854 | 207.398 | +0.021 | +6.613 | tenuta |

### B18250

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 5 | 362.778 | 26.315 | +0.151 | +8.739 | tenuta |
| 6 | 362.907 | 34.987 | +0.129 | +8.672 | tenuta |
| 7 | 362.925 | 43.282 | +0.018 | +8.295 | tenuta |
| **8** | **362.807** | **52.291** | -0.117 | +9.009 | **scartata**: WSE non supera il massimo precedente 362.925 m (scalino 7, Q 43.282 m³/s); la portata invece è maggiore |
| **9** | **362.817** | **60.528** | +0.010 | +8.237 | **scartata**: WSE non supera il massimo precedente 362.925 m (scalino 7, Q 43.282 m³/s); la portata invece è maggiore |
| **10** | **362.867** | **70.156** | +0.049 | +9.628 | **scartata**: WSE non supera il massimo precedente 362.925 m (scalino 7, Q 43.282 m³/s); la portata invece è maggiore |
| **11** | **362.906** | **77.728** | +0.039 | +7.572 | **scartata**: WSE non supera il massimo precedente 362.925 m (scalino 7, Q 43.282 m³/s); la portata invece è maggiore |
| 12 | 362.959 | 86.638 | +0.053 | +8.910 | tenuta |

### B18300

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 364.124 | 305.853 | +0.039 | +9.636 | tenuta |
| 38 | 364.159 | 314.754 | +0.035 | +8.901 | tenuta |
| 39 | 364.176 | 322.497 | +0.017 | +7.744 | tenuta |
| **40** | **364.164** | **332.467** | -0.013 | +9.969 | **scartata**: WSE non supera il massimo precedente 364.176 m (scalino 39, Q 322.497 m³/s); la portata invece è maggiore |
| 41 | 364.204 | 341.321 | +0.041 | +8.854 | tenuta |

### B18950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 357.258 | 308.399 | +0.026 | +6.628 | tenuta |
| 40 | 357.286 | 316.927 | +0.028 | +8.528 | tenuta |
| 41 | 357.298 | 324.413 | +0.012 | +7.486 | tenuta |
| **42** | **357.271** | **331.878** | -0.027 | +7.466 | **scartata**: WSE non supera il massimo precedente 357.298 m (scalino 41, Q 324.413 m³/s); la portata invece è maggiore |

### B19250

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 7 | 352.070 | 43.258 | +0.114 | +8.270 | tenuta |
| 8 | 352.196 | 52.292 | +0.126 | +9.034 | tenuta |
| 9 | 352.281 | 60.513 | +0.084 | +8.222 | tenuta |
| **10** | **352.236** | **70.145** | -0.045 | +9.632 | **scartata**: WSE non supera il massimo precedente 352.281 m (scalino 9, Q 60.513 m³/s); la portata invece è maggiore |
| **11** | **352.279** | **77.728** | +0.043 | +7.583 | **scartata**: WSE non supera il massimo precedente 352.281 m (scalino 9, Q 60.513 m³/s); la portata invece è maggiore |
| 12 | 352.342 | 86.582 | +0.063 | +8.853 | tenuta |

### B19450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 351.364 | 254.032 | +0.054 | +8.756 | tenuta |
| 32 | 351.417 | 262.650 | +0.053 | +8.618 | tenuta |
| 33 | 351.474 | 271.273 | +0.057 | +8.623 | tenuta |
| **34** | **351.464** | **279.570** | -0.009 | +8.297 | **scartata**: WSE non supera il massimo precedente 351.474 m (scalino 33, Q 271.273 m³/s); la portata invece è maggiore |
| 35 | 351.508 | 288.018 | +0.044 | +8.447 | tenuta |

### B19500

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 349.954 | 113.184 | +0.042 | +7.852 | tenuta |
| 16 | 349.994 | 122.777 | +0.040 | +9.594 | tenuta |
| 17 | 350.010 | 131.552 | +0.016 | +8.774 | tenuta |
| **18** | **350.004** | **140.067** | -0.006 | +8.515 | **scartata**: WSE non supera il massimo precedente 350.010 m (scalino 17, Q 131.552 m³/s); la portata invece è maggiore |
| **19** | **349.965** | **148.613** | -0.039 | +8.547 | **scartata**: WSE non supera il massimo precedente 350.010 m (scalino 17, Q 131.552 m³/s); la portata invece è maggiore |
| **20** | **349.966** | **157.157** | +0.001 | +8.544 | **scartata**: WSE non supera il massimo precedente 350.010 m (scalino 17, Q 131.552 m³/s); la portata invece è maggiore |
| **21** | **349.978** | **165.938** | +0.012 | +8.781 | **scartata**: WSE non supera il massimo precedente 350.010 m (scalino 17, Q 131.552 m³/s); la portata invece è maggiore |
| 22 | 350.017 | 174.159 | +0.040 | +8.221 | tenuta |

### B20000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 8 | 343.543 | 52.289 | +0.128 | +9.037 | tenuta |
| 9 | 343.633 | 60.514 | +0.090 | +8.226 | tenuta |
| 10 | 343.694 | 70.169 | +0.062 | +9.655 | tenuta |
| **11** | **343.687** | **77.727** | -0.008 | +7.558 | **scartata**: WSE non supera il massimo precedente 343.694 m (scalino 10, Q 70.169 m³/s); la portata invece è maggiore |
| 12 | 343.729 | 86.533 | +0.042 | +8.806 | tenuta |

### B20050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 343.440 | 95.576 | +0.092 | +9.027 | tenuta |
| 14 | 343.506 | 105.320 | +0.066 | +9.743 | tenuta |
| 15 | 343.538 | 113.186 | +0.033 | +7.866 | tenuta |
| **16** | **343.535** | **122.773** | -0.003 | +9.588 | **scartata**: WSE non supera il massimo precedente 343.538 m (scalino 15, Q 113.186 m³/s); la portata invece è maggiore |
| 17 | 343.547 | 131.538 | +0.012 | +8.765 | tenuta |

### B20250

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 342.570 | 288.005 | +0.039 | +8.432 | tenuta |
| 36 | 342.612 | 296.148 | +0.042 | +8.143 | tenuta |
| 37 | 342.656 | 305.510 | +0.044 | +9.362 | tenuta |
| **38** | **342.606** | **313.949** | -0.049 | +8.439 | **scartata**: WSE non supera il massimo precedente 342.656 m (scalino 37, Q 305.510 m³/s); la portata invece è maggiore |
| **39** | **342.605** | **321.091** | -0.001 | +7.142 | **scartata**: WSE non supera il massimo precedente 342.656 m (scalino 37, Q 305.510 m³/s); la portata invece è maggiore |
| **40** | **342.640** | **330.334** | +0.035 | +9.243 | **scartata**: WSE non supera il massimo precedente 342.656 m (scalino 37, Q 305.510 m³/s); la portata invece è maggiore |
| 41 | 342.672 | 338.379 | +0.032 | +8.044 | tenuta |

### B21450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 327.626 | 134.606 | +0.079 | +12.680 | tenuta |
| 14 | 327.719 | 147.898 | +0.093 | +13.292 | tenuta |
| 15 | 327.785 | 159.301 | +0.066 | +11.403 | tenuta |
| **16** | **327.769** | **172.434** | -0.016 | +13.133 | **scartata**: WSE non supera il massimo precedente 327.785 m (scalino 15, Q 159.301 m³/s); la portata invece è maggiore |
| 17 | 327.805 | 184.768 | +0.036 | +12.334 | tenuta |

### B22450

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 12 | 316.249 | 129.580 | +0.088 | +13.068 | tenuta |
| 13 | 316.290 | 143.022 | +0.041 | +13.442 | tenuta |
| 14 | 316.290 | 157.094 | +0.000 | +14.072 | tenuta |
| **15** | **316.282** | **169.267** | -0.008 | +12.173 | **scartata**: WSE non supera il massimo precedente 316.290 m (scalino 14, Q 157.094 m³/s); la portata invece è maggiore |
| **16** | **316.272** | **183.157** | -0.010 | +13.890 | **scartata**: WSE non supera il massimo precedente 316.290 m (scalino 14, Q 157.094 m³/s); la portata invece è maggiore |
| **17** | **316.278** | **196.272** | +0.007 | +13.115 | **scartata**: WSE non supera il massimo precedente 316.290 m (scalino 14, Q 157.094 m³/s); la portata invece è maggiore |
| 18 | 316.323 | 209.079 | +0.044 | +12.807 | tenuta |

### B24350

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 301.458 | 504.289 | +0.013 | +10.333 | tenuta |
| 40 | 301.468 | 516.247 | +0.010 | +11.957 | tenuta |
| 41 | 301.470 | 526.570 | +0.003 | +10.324 | tenuta |
| **42** | **301.464** | **536.320** | -0.007 | +9.750 | **scartata**: WSE non supera il massimo precedente 301.470 m (scalino 41, Q 526.570 m³/s); la portata invece è maggiore |

### B24850

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 297.279 | 432.433 | +0.029 | +11.710 | tenuta |
| 35 | 297.309 | 443.531 | +0.031 | +11.098 | tenuta |
| 36 | 297.324 | 453.127 | +0.015 | +9.596 | tenuta |
| **37** | **297.301** | **462.615** | -0.023 | +9.488 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |
| **38** | **297.268** | **470.395** | -0.033 | +7.780 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |
| **39** | **297.213** | **476.823** | -0.055 | +6.428 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |
| **40** | **297.110** | **483.874** | -0.102 | +7.052 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |
| **41** | **297.090** | **489.705** | -0.021 | +5.831 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |
| **42** | **297.074** | **494.913** | -0.016 | +5.207 | **scartata**: WSE non supera il massimo precedente 297.324 m (scalino 36, Q 453.127 m³/s); la portata invece è maggiore |

### B26200

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 22 | 283.550 | 278.258 | +0.047 | +13.159 | tenuta |
| 23 | 283.597 | 291.651 | +0.047 | +13.393 | tenuta |
| 24 | 283.633 | 304.574 | +0.036 | +12.923 | tenuta |
| **25** | **283.605** | **318.425** | -0.027 | +13.850 | **scartata**: WSE non supera il massimo precedente 283.633 m (scalino 24, Q 304.574 m³/s); la portata invece è maggiore |
| 26 | 283.648 | 330.926 | +0.043 | +12.501 | tenuta |

### B26350

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 282.429 | 312.104 | +0.040 | +9.260 | tenuta |
| 29 | 282.466 | 321.367 | +0.037 | +9.263 | tenuta |
| 30 | 282.491 | 330.499 | +0.024 | +9.132 | tenuta |
| **31** | **282.474** | **339.373** | -0.016 | +8.874 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| **32** | **282.461** | **347.821** | -0.013 | +8.447 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| **33** | **282.462** | **356.122** | +0.001 | +8.302 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| **34** | **282.440** | **363.873** | -0.022 | +7.750 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| **35** | **282.463** | **371.199** | +0.023 | +7.326 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| **36** | **282.485** | **377.678** | +0.021 | +6.479 | **scartata**: WSE non supera il massimo precedente 282.491 m (scalino 30, Q 330.499 m³/s); la portata invece è maggiore |
| 37 | 282.505 | 383.935 | +0.021 | +6.258 | tenuta |

### B26400

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 22 | 281.575 | 248.680 | +0.042 | +9.325 | tenuta |
| 23 | 281.610 | 257.523 | +0.035 | +8.844 | tenuta |
| 24 | 281.632 | 266.107 | +0.022 | +8.584 | tenuta |
| **25** | **281.625** | **274.942** | -0.007 | +8.835 | **scartata**: WSE non supera il massimo precedente 281.632 m (scalino 24, Q 266.107 m³/s); la portata invece è maggiore |
| 26 | 281.637 | 282.911 | +0.012 | +7.969 | tenuta |
| 27 | 281.705 | 290.713 | +0.068 | +7.802 | tenuta |
| 28 | 281.717 | 297.996 | +0.012 | +7.283 | tenuta |
| **29** | **281.703** | **305.170** | -0.015 | +7.174 | **scartata**: WSE non supera il massimo precedente 281.717 m (scalino 28, Q 297.996 m³/s); la portata invece è maggiore |
| **30** | **281.695** | **312.486** | -0.008 | +7.316 | **scartata**: WSE non supera il massimo precedente 281.717 m (scalino 28, Q 297.996 m³/s); la portata invece è maggiore |
| **31** | **281.701** | **319.353** | +0.006 | +6.866 | **scartata**: WSE non supera il massimo precedente 281.717 m (scalino 28, Q 297.996 m³/s); la portata invece è maggiore |
| **32** | **281.713** | **326.030** | +0.012 | +6.677 | **scartata**: WSE non supera il massimo precedente 281.717 m (scalino 28, Q 297.996 m³/s); la portata invece è maggiore |
| 33 | 281.726 | 332.431 | +0.013 | +6.401 | tenuta |

### B32300

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 16 | 245.622 | 215.458 | +0.156 | +16.067 | tenuta |
| 17 | 245.659 | 231.015 | +0.037 | +15.557 | tenuta |
| 18 | 245.837 | 246.016 | +0.178 | +15.002 | tenuta |
| **19** | **245.822** | **261.216** | -0.015 | +15.199 | **scartata**: WSE non supera il massimo precedente 245.837 m (scalino 18, Q 246.016 m³/s); la portata invece è maggiore |
| 20 | 245.899 | 276.455 | +0.077 | +15.239 | tenuta |
| 21 | 246.053 | 291.791 | +0.154 | +15.336 | tenuta |
| **22** | **246.049** | **306.260** | -0.004 | +14.468 | **scartata**: WSE non supera il massimo precedente 246.053 m (scalino 21, Q 291.791 m³/s); la portata invece è maggiore |
| 23 | 246.132 | 320.941 | +0.082 | +14.681 | tenuta |

### B33150

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 16 | 240.823 | 248.912 | +0.052 | +18.355 | tenuta |
| 17 | 240.867 | 266.729 | +0.044 | +17.817 | tenuta |
| 18 | 240.905 | 284.613 | +0.038 | +17.884 | tenuta |
| **19** | **240.903** | **302.289** | -0.002 | +17.676 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **20** | **240.904** | **317.062** | +0.002 | +14.773 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **21** | **240.862** | **333.273** | -0.042 | +16.211 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **22** | **240.863** | **350.532** | +0.001 | +17.259 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **23** | **240.864** | **367.188** | +0.001 | +16.655 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **24** | **240.855** | **384.624** | -0.009 | +17.436 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| **25** | **240.884** | **402.972** | +0.028 | +18.349 | **scartata**: WSE non supera il massimo precedente 240.905 m (scalino 18, Q 284.613 m³/s); la portata invece è maggiore |
| 26 | 240.913 | 419.923 | +0.029 | +16.951 | tenuta |

### B33200

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 25 | 240.855 | 404.488 | +0.004 | +20.787 | tenuta |
| 26 | 240.937 | 421.532 | +0.082 | +17.044 | tenuta |
| 27 | 240.986 | 438.429 | +0.049 | +16.897 | tenuta |
| **28** | **240.980** | **455.115** | -0.006 | +16.686 | **scartata**: WSE non supera il massimo precedente 240.986 m (scalino 27, Q 438.429 m³/s); la portata invece è maggiore |
| **29** | **240.985** | **471.477** | +0.005 | +16.361 | **scartata**: WSE non supera il massimo precedente 240.986 m (scalino 27, Q 438.429 m³/s); la portata invece è maggiore |
| **30** | **240.962** | **487.320** | -0.023 | +15.844 | **scartata**: WSE non supera il massimo precedente 240.986 m (scalino 27, Q 438.429 m³/s); la portata invece è maggiore |
| **31** | **240.969** | **502.638** | +0.007 | +15.318 | **scartata**: WSE non supera il massimo precedente 240.986 m (scalino 27, Q 438.429 m³/s); la portata invece è maggiore |
| **32** | **240.981** | **514.357** | +0.013 | +11.718 | **scartata**: WSE non supera il massimo precedente 240.986 m (scalino 27, Q 438.429 m³/s); la portata invece è maggiore |
| 33 | 240.998 | 526.418 | +0.016 | +12.062 | tenuta |

### B33350

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 241.140 | 514.890 | +0.071 | +16.661 | tenuta |
| 32 | 241.194 | 527.623 | +0.053 | +12.732 | tenuta |
| 33 | 241.246 | 540.811 | +0.053 | +13.189 | tenuta |
| **34** | **241.246** | **540.830** | -0.000 | +0.018 | **scartata**: WSE non supera il massimo precedente 241.246 m (scalino 33, Q 540.811 m³/s); la portata invece è maggiore |
| 35 | 241.272 | 547.257 | +0.025 | +6.427 | tenuta |

### B33650

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 239.667 | 514.882 | +0.061 | +16.665 | tenuta |
| 32 | 239.711 | 527.622 | +0.044 | +12.740 | tenuta |
| 33 | 239.756 | 540.829 | +0.045 | +13.207 | tenuta |
| **34** | **239.756** | **540.809** | -0.000 | -0.020 | **scartata**: WSE non supera il massimo precedente 239.756 m (scalino 33, Q 540.829 m³/s); anche la portata non cresce |
| 35 | 239.777 | 547.227 | +0.022 | +6.418 | tenuta |

### B33750

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 239.160 | 514.341 | +0.056 | +16.257 | tenuta |
| 32 | 239.200 | 526.574 | +0.040 | +12.234 | tenuta |
| 33 | 239.240 | 539.116 | +0.040 | +12.542 | tenuta |
| **34** | **239.240** | **539.127** | -0.000 | +0.011 | **scartata**: WSE non supera il massimo precedente 239.240 m (scalino 33, Q 539.116 m³/s); la portata invece è maggiore |
| 35 | 239.261 | 545.264 | +0.021 | +6.137 | tenuta |

### V00100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 2 | 400.761 | 0.000 | +0.079 | +0.000 | tenuta (asciutta in BASEMENT, ricostruita) |
| 3 | 400.840 | 0.411 | +0.079 | +0.411 | tenuta |
| 4 | 400.847 | 1.039 | +0.008 | +0.628 | tenuta |
| **5** | **400.842** | **1.656** | -0.005 | +0.617 | **scartata**: WSE non supera il massimo precedente 400.847 m (scalino 4, Q 1.039 m³/s); la portata invece è maggiore |
| 6 | 400.851 | 2.223 | +0.009 | +0.567 | tenuta |

### V02100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 388.349 | 23.835 | +0.017 | +0.531 | tenuta |
| 31 | 388.354 | 24.401 | +0.005 | +0.566 | tenuta |
| 32 | 388.362 | 24.717 | +0.008 | +0.315 | tenuta |
| **33** | **388.361** | **25.049** | -0.001 | +0.333 | **scartata**: WSE non supera il massimo precedente 388.362 m (scalino 32, Q 24.717 m³/s); la portata invece è maggiore |
| 34 | 388.367 | 25.385 | +0.005 | +0.336 | tenuta |

### V02700

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 4 | 384.889 | 1.933 | +0.059 | +1.076 | tenuta |
| 5 | 384.928 | 2.940 | +0.039 | +1.007 | tenuta |
| 6 | 384.961 | 3.840 | +0.032 | +0.901 | tenuta |
| **7** | **384.795** | **4.708** | -0.166 | +0.868 | **scartata**: WSE non supera il massimo precedente 384.961 m (scalino 6, Q 3.840 m³/s); la portata invece è maggiore |
| **8** | **384.817** | **5.337** | +0.022 | +0.629 | **scartata**: WSE non supera il massimo precedente 384.961 m (scalino 6, Q 3.840 m³/s); la portata invece è maggiore |
| **9** | **384.847** | **6.138** | +0.031 | +0.801 | **scartata**: WSE non supera il massimo precedente 384.961 m (scalino 6, Q 3.840 m³/s); la portata invece è maggiore |
| **10** | **384.859** | **7.327** | +0.011 | +1.189 | **scartata**: WSE non supera il massimo precedente 384.961 m (scalino 6, Q 3.840 m³/s); la portata invece è maggiore |
| 11 | 384.975 | 7.995 | +0.116 | +0.669 | tenuta |
| **12** | **384.932** | **8.735** | -0.042 | +0.740 | **scartata**: WSE non supera il massimo precedente 384.975 m (scalino 11, Q 7.995 m³/s); la portata invece è maggiore |
| 13 | 385.064 | 9.598 | +0.132 | +0.863 | tenuta |
