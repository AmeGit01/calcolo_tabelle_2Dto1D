# Righe scartate: `Brenta_completo_40`

Generato da `src/main_engelund.jl` il 2026-12-03 19:01.

Il modello 1D vuole livelli (WSE) strettamente crescenti in ogni tabella. Una riga (scalino di
portata BASEMENT) è **scartata** se il suo livello non supera il massimo dei livelli delle righe
precedenti della stessa sezione. Livelli e portate sono quelli dei file BASEMENT; le righe
asciutte iniziali sono ricostruite (non scartate) e qui hanno portata 0.

Per ogni gruppo di righe scartate sono riportate le 3 righe precedenti e la successiva tenuta.
ΔWSE e ΔQ sono le variazioni rispetto allo scalino precedente; `…` separa gruppi lontani.

## Riepilogo

- Righe scartate: **208** in **69** sezioni su 738
- con portata maggiore di quella della riga di livello massimo (il livello non sale mentre la
  portata cresce): **190**
- con portata non maggiore: **18**

| Sezione | Righe scartate |
|---|--:|
| [B01300](#b01300) | 1 |
| [B01450](#b01450) | 1 |
| [B01500](#b01500) | 1 |
| [B01600](#b01600) | 2 |
| [B01950](#b01950) | 1 |
| [B02000](#b02000) | 1 |
| [B02050](#b02050) | 1 |
| [B02100](#b02100) | 1 |
| [B02150](#b02150) | 1 |
| [B03700](#b03700) | 1 |
| [B03850](#b03850) | 1 |
| [B03900](#b03900) | 21 |
| [B03950](#b03950) | 1 |
| [B04000](#b04000) | 1 |
| [B05850](#b05850) | 1 |
| [B07050](#b07050) | 7 |
| [B12400](#b12400) | 5 |
| [B13050](#b13050) | 2 |
| [B13100](#b13100) | 9 |
| [B13400](#b13400) | 1 |
| [B13500](#b13500) | 6 |
| [B13600](#b13600) | 7 |
| [B13750](#b13750) | 2 |
| [B13800](#b13800) | 2 |
| [B14100](#b14100) | 2 |
| [B14200](#b14200) | 9 |
| [B14300](#b14300) | 1 |
| [B14550](#b14550) | 1 |
| [B16050](#b16050) | 1 |
| [B16600](#b16600) | 8 |
| [B16850](#b16850) | 2 |
| [B17700](#b17700) | 1 |
| [B17750](#b17750) | 5 |
| [B17800](#b17800) | 3 |
| [B17850](#b17850) | 12 |
| [B18250](#b18250) | 5 |
| [B18700](#b18700) | 4 |
| [B18800](#b18800) | 1 |
| [B20100](#b20100) | 1 |
| [B20600](#b20600) | 5 |
| [B20950](#b20950) | 1 |
| [B22450](#b22450) | 15 |
| [B23150](#b23150) | 7 |
| [B24000](#b24000) | 1 |
| [B24550](#b24550) | 2 |
| [B24850](#b24850) | 7 |
| [B25450](#b25450) | 1 |
| [B25750](#b25750) | 1 |
| [B26200](#b26200) | 2 |
| [B29250](#b29250) | 3 |
| [B33150](#b33150) | 9 |
| [B33200](#b33200) | 2 |
| [B33250](#b33250) | 1 |
| [B33300](#b33300) | 1 |
| [B33350](#b33350) | 1 |
| [B33400](#b33400) | 1 |
| [B33450](#b33450) | 1 |
| [B33500](#b33500) | 1 |
| [B33550](#b33550) | 1 |
| [B33600](#b33600) | 1 |
| [B33650](#b33650) | 1 |
| [B33700](#b33700) | 1 |
| [B33750](#b33750) | 1 |
| [B33800](#b33800) | 1 |
| [V00400](#v00400) | 1 |
| [V00800](#v00800) | 1 |
| [V02050](#v02050) | 1 |
| [V02350](#v02350) | 3 |
| [V02850](#v02850) | 1 |

## Dettaglio per sezione

### B01300

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 445.351 | 10.111 | +0.027 | +0.308 | tenuta |
| 36 | 445.378 | 10.415 | +0.027 | +0.304 | tenuta |
| 37 | 445.408 | 10.676 | +0.030 | +0.261 | tenuta |
| **38** | **445.404** | **11.010** | -0.004 | +0.335 | **scartata**: WSE non supera il massimo precedente 445.408 m (scalino 37, Q 10.676 m³/s); la portata invece è maggiore |
| 39 | 445.422 | 11.385 | +0.018 | +0.374 | tenuta |

### B01450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 444.046 | 6.739 | +0.018 | +0.308 | tenuta |
| 25 | 444.071 | 7.045 | +0.025 | +0.306 | tenuta |
| 26 | 444.116 | 7.354 | +0.045 | +0.308 | tenuta |
| **27** | **444.110** | **7.660** | -0.006 | +0.306 | **scartata**: WSE non supera il massimo precedente 444.116 m (scalino 26, Q 7.354 m³/s); la portata invece è maggiore |
| 28 | 444.124 | 7.965 | +0.014 | +0.305 | tenuta |

### B01500

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 443.969 | 8.888 | +0.006 | +0.311 | tenuta |
| 32 | 443.984 | 9.182 | +0.015 | +0.294 | tenuta |
| 33 | 443.996 | 9.494 | +0.011 | +0.312 | tenuta |
| **34** | **443.994** | **9.803** | -0.002 | +0.309 | **scartata**: WSE non supera il massimo precedente 443.996 m (scalino 33, Q 9.494 m³/s); la portata invece è maggiore |
| 35 | 444.005 | 10.106 | +0.011 | +0.303 | tenuta |

### B01600

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 443.926 | 8.599 | +0.007 | +0.322 | tenuta |
| 31 | 443.931 | 8.892 | +0.004 | +0.293 | tenuta |
| 32 | 443.937 | 9.211 | +0.006 | +0.319 | tenuta |
| **33** | **443.930** | **9.522** | -0.006 | +0.312 | **scartata**: WSE non supera il massimo precedente 443.937 m (scalino 32, Q 9.211 m³/s); la portata invece è maggiore |
| **34** | **443.932** | **9.773** | +0.001 | +0.250 | **scartata**: WSE non supera il massimo precedente 443.937 m (scalino 32, Q 9.211 m³/s); la portata invece è maggiore |
| 35 | 443.937 | 10.078 | +0.005 | +0.305 | tenuta |

### B01950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.792 | 59.262 | +0.020 | +1.180 | tenuta |
| 25 | 443.813 | 60.301 | +0.021 | +1.039 | tenuta |
| 26 | 443.831 | 61.500 | +0.018 | +1.199 | tenuta |
| **27** | **443.826** | **60.924** | -0.005 | -0.576 | **scartata**: WSE non supera il massimo precedente 443.831 m (scalino 26, Q 61.500 m³/s); anche la portata non cresce |
| 28 | 443.846 | 62.174 | +0.020 | +1.250 | tenuta |

### B02000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.497 | 59.232 | +0.017 | +1.071 | tenuta |
| 25 | 443.515 | 60.199 | +0.017 | +0.967 | tenuta |
| 26 | 443.524 | 61.174 | +0.010 | +0.975 | tenuta |
| **27** | **443.521** | **60.996** | -0.003 | -0.178 | **scartata**: WSE non supera il massimo precedente 443.524 m (scalino 26, Q 61.174 m³/s); anche la portata non cresce |
| 28 | 443.537 | 61.840 | +0.015 | +0.844 | tenuta |

### B02050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.077 | 58.677 | +0.023 | +0.904 | tenuta |
| 25 | 443.099 | 59.504 | +0.022 | +0.827 | tenuta |
| 26 | 443.121 | 60.308 | +0.022 | +0.804 | tenuta |
| **27** | **443.118** | **60.152** | -0.003 | -0.156 | **scartata**: WSE non supera il massimo precedente 443.121 m (scalino 26, Q 60.308 m³/s); anche la portata non cresce |
| 28 | 443.134 | 60.867 | +0.016 | +0.715 | tenuta |

### B02100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 442.675 | 58.738 | +0.018 | +0.966 | tenuta |
| 25 | 442.691 | 59.631 | +0.016 | +0.893 | tenuta |
| 26 | 442.705 | 60.460 | +0.015 | +0.829 | tenuta |
| **27** | **442.703** | **60.309** | -0.002 | -0.152 | **scartata**: WSE non supera il massimo precedente 442.705 m (scalino 26, Q 60.460 m³/s); anche la portata non cresce |
| 28 | 442.724 | 61.027 | +0.021 | +0.718 | tenuta |

### B02150

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 5 | 439.759 | 3.564 | +0.208 | +1.867 | tenuta |
| 6 | 439.945 | 5.620 | +0.186 | +2.057 | tenuta |
| 7 | 439.986 | 7.756 | +0.041 | +2.136 | tenuta |
| **8** | **439.926** | **10.041** | -0.060 | +2.285 | **scartata**: WSE non supera il massimo precedente 439.986 m (scalino 7, Q 7.756 m³/s); la portata invece è maggiore |
| 9 | 440.017 | 12.342 | +0.091 | +2.300 | tenuta |

### B03700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 5 | 432.940 | 14.647 | +0.221 | +4.845 | tenuta |
| 6 | 433.146 | 19.163 | +0.206 | +4.516 | tenuta |
| 7 | 433.527 | 23.496 | +0.381 | +4.333 | tenuta |
| **8** | **433.485** | **27.543** | -0.042 | +4.047 | **scartata**: WSE non supera il massimo precedente 433.527 m (scalino 7, Q 23.496 m³/s); la portata invece è maggiore |
| 9 | 433.612 | 31.617 | +0.127 | +4.074 | tenuta |

### B03850

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 435.137 | 92.343 | +0.015 | +1.064 | tenuta |
| 40 | 435.151 | 93.312 | +0.014 | +0.968 | tenuta |
| 41 | 435.171 | 94.353 | +0.020 | +1.041 | tenuta |
| **42** | **435.171** | **96.269** | -0.000 | +1.916 | **scartata**: WSE non supera il massimo precedente 435.171 m (scalino 41, Q 94.353 m³/s); la portata invece è maggiore |

### B03900

21 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 433.859 | 59.861 | +0.051 | +4.331 | tenuta |
| 16 | 433.879 | 64.174 | +0.020 | +4.312 | tenuta |
| 17 | 433.944 | 67.933 | +0.065 | +3.759 | tenuta |
| **18** | **433.921** | **70.864** | -0.023 | +2.931 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **19** | **433.916** | **72.549** | -0.005 | +1.684 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **20** | **433.920** | **74.565** | +0.003 | +2.016 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **21** | **433.896** | **76.041** | -0.024 | +1.476 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **22** | **433.849** | **77.497** | -0.046 | +1.456 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **23** | **433.814** | **78.804** | -0.035 | +1.307 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **24** | **433.782** | **80.012** | -0.032 | +1.208 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **25** | **433.752** | **81.343** | -0.030 | +1.331 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **26** | **433.708** | **82.675** | -0.044 | +1.333 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **27** | **433.682** | **83.964** | -0.026 | +1.289 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **28** | **433.744** | **85.268** | +0.062 | +1.305 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **29** | **433.740** | **86.493** | -0.004 | +1.225 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **30** | **433.745** | **87.705** | +0.006 | +1.212 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **31** | **433.792** | **88.863** | +0.047 | +1.158 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **32** | **433.817** | **90.046** | +0.025 | +1.182 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **33** | **433.857** | **91.219** | +0.040 | +1.174 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **34** | **433.881** | **92.702** | +0.024 | +1.483 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **35** | **433.896** | **94.179** | +0.015 | +1.476 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **36** | **433.909** | **95.729** | +0.013 | +1.550 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| **37** | **433.939** | **97.226** | +0.031 | +1.497 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.933 m³/s); la portata invece è maggiore |
| 38 | 433.971 | 98.700 | +0.031 | +1.474 | tenuta |
| 39 | 434.021 | 100.110 | +0.050 | +1.411 | tenuta |
| 40 | 434.070 | 101.440 | +0.049 | +1.330 | tenuta |
| 41 | 434.128 | 102.838 | +0.058 | +1.398 | tenuta |
| **42** | **432.311** | **105.133** | -1.817 | +2.295 | **scartata**: WSE non supera il massimo precedente 434.128 m (scalino 41, Q 102.838 m³/s); la portata invece è maggiore |

### B03950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 434.321 | 101.658 | +0.026 | +1.668 | tenuta |
| 40 | 434.344 | 103.225 | +0.022 | +1.567 | tenuta |
| 41 | 434.369 | 104.842 | +0.026 | +1.617 | tenuta |
| **42** | **433.202** | **107.947** | -1.168 | +3.105 | **scartata**: WSE non supera il massimo precedente 434.369 m (scalino 41, Q 104.842 m³/s); la portata invece è maggiore |

### B04000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 434.101 | 107.411 | +0.018 | +1.901 | tenuta |
| 40 | 434.120 | 109.196 | +0.019 | +1.785 | tenuta |
| 41 | 434.138 | 111.030 | +0.018 | +1.834 | tenuta |
| **42** | **434.121** | **114.612** | -0.017 | +3.582 | **scartata**: WSE non supera il massimo precedente 434.138 m (scalino 41, Q 111.030 m³/s); la portata invece è maggiore |

### B05850

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 429.186 | 54.983 | +0.014 | +1.134 | tenuta |
| 16 | 429.199 | 56.118 | +0.013 | +1.135 | tenuta |
| 17 | 429.216 | 57.625 | +0.017 | +1.506 | tenuta |
| **18** | **429.214** | **59.144** | -0.002 | +1.520 | **scartata**: WSE non supera il massimo precedente 429.216 m (scalino 17, Q 57.625 m³/s); la portata invece è maggiore |
| 19 | 429.227 | 60.483 | +0.013 | +1.339 | tenuta |

### B07050

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 23 | 426.821 | 64.251 | +0.043 | +1.883 | tenuta |
| 24 | 426.857 | 65.837 | +0.036 | +1.586 | tenuta |
| 25 | 426.889 | 67.452 | +0.032 | +1.615 | tenuta |
| **26** | **426.888** | **69.196** | -0.001 | +1.744 | **scartata**: WSE non supera il massimo precedente 426.889 m (scalino 25, Q 67.452 m³/s); la portata invece è maggiore |
| 27 | 426.906 | 70.918 | +0.018 | +1.722 | tenuta |
| … | | | | | |
| 34 | 427.024 | 79.604 | +0.007 | +1.069 | tenuta |
| 35 | 427.029 | 80.790 | +0.005 | +1.186 | tenuta |
| 36 | 427.031 | 81.969 | +0.003 | +1.179 | tenuta |
| **37** | **427.012** | **83.733** | -0.020 | +1.764 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |
| **38** | **427.007** | **85.037** | -0.004 | +1.305 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |
| **39** | **427.009** | **86.146** | +0.002 | +1.108 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |
| **40** | **427.012** | **87.198** | +0.003 | +1.052 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |
| **41** | **427.015** | **88.224** | +0.003 | +1.026 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |
| **42** | **427.023** | **89.142** | +0.007 | +0.919 | **scartata**: WSE non supera il massimo precedente 427.031 m (scalino 36, Q 81.969 m³/s); la portata invece è maggiore |

### B12400

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 412.614 | 186.122 | +0.011 | +5.287 | tenuta |
| 36 | 412.630 | 191.440 | +0.017 | +5.317 | tenuta |
| 37 | 412.650 | 197.415 | +0.020 | +5.976 | tenuta |
| **38** | **412.613** | **203.302** | -0.037 | +5.887 | **scartata**: WSE non supera il massimo precedente 412.650 m (scalino 37, Q 197.415 m³/s); la portata invece è maggiore |
| **39** | **412.512** | **209.119** | -0.101 | +5.817 | **scartata**: WSE non supera il massimo precedente 412.650 m (scalino 37, Q 197.415 m³/s); la portata invece è maggiore |
| **40** | **412.409** | **214.542** | -0.104 | +5.423 | **scartata**: WSE non supera il massimo precedente 412.650 m (scalino 37, Q 197.415 m³/s); la portata invece è maggiore |
| **41** | **412.342** | **220.592** | -0.067 | +6.050 | **scartata**: WSE non supera il massimo precedente 412.650 m (scalino 37, Q 197.415 m³/s); la portata invece è maggiore |
| **42** | **412.329** | **226.110** | -0.013 | +5.518 | **scartata**: WSE non supera il massimo precedente 412.650 m (scalino 37, Q 197.415 m³/s); la portata invece è maggiore |

### B13050

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 21 | 407.827 | 107.436 | +0.054 | +5.559 | tenuta |
| 22 | 407.881 | 113.373 | +0.055 | +5.937 | tenuta |
| 23 | 407.920 | 118.836 | +0.039 | +5.463 | tenuta |
| **24** | **407.899** | **124.451** | -0.021 | +5.615 | **scartata**: WSE non supera il massimo precedente 407.920 m (scalino 23, Q 118.836 m³/s); la portata invece è maggiore |
| 25 | 407.941 | 130.413 | +0.041 | +5.961 | tenuta |
| … | | | | | |
| 35 | 408.361 | 186.077 | +0.033 | +5.270 | tenuta |
| 36 | 408.398 | 191.349 | +0.037 | +5.272 | tenuta |
| 37 | 408.406 | 197.250 | +0.008 | +5.901 | tenuta |
| **38** | **408.384** | **203.048** | -0.022 | +5.798 | **scartata**: WSE non supera il massimo precedente 408.406 m (scalino 37, Q 197.250 m³/s); la portata invece è maggiore |
| 39 | 408.413 | 208.723 | +0.028 | +5.675 | tenuta |

### B13100

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 2 | 404.110 | 2.037 | +0.923 | +2.037 | tenuta |
| 3 | 404.286 | 5.683 | +0.176 | +3.646 | tenuta |
| 4 | 404.450 | 11.374 | +0.164 | +5.691 | tenuta |
| **5** | **404.414** | **17.055** | -0.035 | +5.681 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **6** | **404.404** | **22.575** | -0.010 | +5.520 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **7** | **404.356** | **28.432** | -0.048 | +5.857 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **8** | **404.378** | **33.923** | +0.022 | +5.491 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **9** | **404.360** | **39.245** | -0.018 | +5.323 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **10** | **404.285** | **45.463** | -0.076 | +6.218 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **11** | **404.282** | **50.412** | -0.003 | +4.949 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **12** | **404.336** | **55.427** | +0.054 | +5.016 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| **13** | **404.407** | **61.987** | +0.071 | +6.560 | **scartata**: WSE non supera il massimo precedente 404.450 m (scalino 4, Q 11.374 m³/s); la portata invece è maggiore |
| 14 | 404.461 | 66.984 | +0.054 | +4.996 | tenuta |

### B13400

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 38 | 401.532 | 182.776 | +0.045 | +4.966 | tenuta |
| 39 | 401.570 | 186.243 | +0.038 | +3.466 | tenuta |
| 40 | 401.678 | 189.139 | +0.108 | +2.896 | tenuta |
| **41** | **401.648** | **192.497** | -0.029 | +3.358 | **scartata**: WSE non supera il massimo precedente 401.678 m (scalino 40, Q 189.139 m³/s); la portata invece è maggiore |
| 42 | 401.735 | 195.644 | +0.086 | +3.146 | tenuta |

### B13500

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 399.327 | 133.333 | +0.068 | +5.420 | tenuta |
| 29 | 399.386 | 138.737 | +0.059 | +5.404 | tenuta |
| 30 | 399.438 | 143.782 | +0.052 | +5.046 | tenuta |
| **31** | **399.190** | **149.520** | -0.248 | +5.737 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| **32** | **399.220** | **154.847** | +0.030 | +5.327 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| **33** | **399.250** | **160.156** | +0.030 | +5.309 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| **34** | **399.280** | **165.286** | +0.029 | +5.130 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| **35** | **399.310** | **170.248** | +0.030 | +4.962 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| **36** | **399.337** | **174.042** | +0.027 | +3.794 | **scartata**: WSE non supera il massimo precedente 399.438 m (scalino 30, Q 143.782 m³/s); la portata invece è maggiore |
| 37 | 399.444 | 178.462 | +0.106 | +4.420 | tenuta |

### B13600

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 397.067 | 143.777 | +0.041 | +5.040 | tenuta |
| 31 | 397.085 | 149.536 | +0.018 | +5.759 | tenuta |
| 32 | 397.113 | 154.834 | +0.029 | +5.298 | tenuta |
| **33** | **397.112** | **160.165** | -0.002 | +5.330 | **scartata**: WSE non supera il massimo precedente 397.113 m (scalino 32, Q 154.834 m³/s); la portata invece è maggiore |
| 34 | 397.115 | 165.238 | +0.003 | +5.074 | tenuta |
| 35 | 397.262 | 170.220 | +0.147 | +4.982 | tenuta |
| 36 | 397.269 | 174.070 | +0.007 | +3.850 | tenuta |
| **37** | **397.147** | **178.280** | -0.122 | +4.210 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |
| **38** | **397.132** | **182.516** | -0.015 | +4.235 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |
| **39** | **397.075** | **186.396** | -0.057 | +3.880 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |
| **40** | **397.028** | **189.266** | -0.047 | +2.870 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |
| **41** | **396.973** | **192.648** | -0.055 | +3.382 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |
| **42** | **396.978** | **195.595** | +0.005 | +2.948 | **scartata**: WSE non supera il massimo precedente 397.269 m (scalino 36, Q 174.070 m³/s); la portata invece è maggiore |

### B13750

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 396.403 | 165.239 | +0.035 | +4.952 | tenuta |
| 35 | 396.434 | 170.136 | +0.031 | +4.897 | tenuta |
| 36 | 396.452 | 173.878 | +0.018 | +3.742 | tenuta |
| **37** | **396.414** | **178.289** | -0.038 | +4.411 | **scartata**: WSE non supera il massimo precedente 396.452 m (scalino 36, Q 173.878 m³/s); la portata invece è maggiore |
| **38** | **396.436** | **182.358** | +0.021 | +4.069 | **scartata**: WSE non supera il massimo precedente 396.452 m (scalino 36, Q 173.878 m³/s); la portata invece è maggiore |
| 39 | 396.459 | 186.234 | +0.023 | +3.876 | tenuta |

### B13800

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 395.367 | 163.798 | +0.034 | +4.483 | tenuta |
| 35 | 395.395 | 168.113 | +0.029 | +4.315 | tenuta |
| 36 | 395.414 | 171.725 | +0.019 | +3.612 | tenuta |
| **37** | **395.391** | **176.411** | -0.023 | +4.686 | **scartata**: WSE non supera il massimo precedente 395.414 m (scalino 36, Q 171.725 m³/s); la portata invece è maggiore |
| **38** | **395.413** | **180.088** | +0.021 | +3.678 | **scartata**: WSE non supera il massimo precedente 395.414 m (scalino 36, Q 171.725 m³/s); la portata invece è maggiore |
| 39 | 395.432 | 183.385 | +0.020 | +3.297 | tenuta |

### B14100

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 389.670 | 4.834 | +0.236 | +3.175 | tenuta |
| 4 | 389.868 | 9.927 | +0.198 | +5.093 | tenuta |
| 5 | 389.941 | 14.969 | +0.073 | +5.042 | tenuta |
| **6** | **389.859** | **19.750** | -0.082 | +4.781 | **scartata**: WSE non supera il massimo precedente 389.941 m (scalino 5, Q 14.969 m³/s); la portata invece è maggiore |
| **7** | **389.893** | **24.675** | +0.034 | +4.925 | **scartata**: WSE non supera il massimo precedente 389.941 m (scalino 5, Q 14.969 m³/s); la portata invece è maggiore |
| 8 | 389.988 | 29.524 | +0.095 | +4.850 | tenuta |

### B14200

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 27 | 391.750 | 126.212 | +0.025 | +5.303 | tenuta |
| 28 | 391.760 | 130.920 | +0.010 | +4.709 | tenuta |
| 29 | 391.765 | 135.395 | +0.005 | +4.475 | tenuta |
| **30** | **391.757** | **139.403** | -0.008 | +4.008 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| **31** | **391.729** | **143.839** | -0.028 | +4.435 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| **32** | **391.737** | **147.620** | +0.008 | +3.782 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| **33** | **391.743** | **151.065** | +0.007 | +3.445 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| **34** | **391.750** | **154.158** | +0.007 | +3.093 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| **35** | **391.758** | **156.974** | +0.008 | +2.816 | **scartata**: WSE non supera il massimo precedente 391.765 m (scalino 29, Q 135.395 m³/s); la portata invece è maggiore |
| 36 | 391.766 | 159.419 | +0.008 | +2.445 | tenuta |
| 37 | 391.775 | 161.880 | +0.009 | +2.461 | tenuta |
| 38 | 391.785 | 164.124 | +0.010 | +2.244 | tenuta |
| 39 | 391.789 | 166.221 | +0.004 | +2.097 | tenuta |
| **40** | **391.782** | **167.702** | -0.006 | +1.480 | **scartata**: WSE non supera il massimo precedente 391.789 m (scalino 39, Q 166.221 m³/s); la portata invece è maggiore |
| **41** | **391.775** | **169.388** | -0.007 | +1.686 | **scartata**: WSE non supera il massimo precedente 391.789 m (scalino 39, Q 166.221 m³/s); la portata invece è maggiore |
| **42** | **391.768** | **170.823** | -0.008 | +1.434 | **scartata**: WSE non supera il massimo precedente 391.789 m (scalino 39, Q 166.221 m³/s); la portata invece è maggiore |

### B14300

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 390.662 | 151.627 | +0.021 | +2.883 | tenuta |
| 35 | 390.673 | 154.216 | +0.011 | +2.589 | tenuta |
| 36 | 390.709 | 156.458 | +0.036 | +2.243 | tenuta |
| **37** | **390.702** | **158.699** | -0.007 | +2.241 | **scartata**: WSE non supera il massimo precedente 390.709 m (scalino 36, Q 156.458 m³/s); la portata invece è maggiore |
| 38 | 390.711 | 160.681 | +0.009 | +1.982 | tenuta |

### B14550

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 38 | 388.943 | 136.152 | +0.004 | +0.790 | tenuta |
| 39 | 388.947 | 136.928 | +0.004 | +0.776 | tenuta |
| 40 | 388.952 | 137.436 | +0.005 | +0.508 | tenuta |
| **41** | **388.951** | **138.095** | -0.001 | +0.659 | **scartata**: WSE non supera il massimo precedente 388.952 m (scalino 40, Q 137.436 m³/s); la portata invece è maggiore |
| 42 | 388.954 | 138.636 | +0.003 | +0.541 | tenuta |

### B16050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 381.776 | 5.529 | +0.172 | +3.621 | tenuta |
| 4 | 381.969 | 11.304 | +0.193 | +5.775 | tenuta |
| 5 | 381.998 | 17.003 | +0.029 | +5.700 | tenuta |
| **6** | **381.955** | **22.517** | -0.044 | +5.514 | **scartata**: WSE non supera il massimo precedente 381.998 m (scalino 5, Q 17.003 m³/s); la portata invece è maggiore |
| 7 | 382.041 | 28.095 | +0.086 | +5.579 | tenuta |

### B16600

8 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 14 | 379.232 | 80.418 | +0.117 | +6.448 | tenuta |
| 15 | 379.374 | 88.514 | +0.141 | +8.096 | tenuta |
| 16 | 379.484 | 95.011 | +0.110 | +6.496 | tenuta |
| **17** | **379.303** | **102.123** | -0.180 | +7.112 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **18** | **377.977** | **108.861** | -1.327 | +6.739 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **19** | **378.018** | **114.620** | +0.041 | +5.759 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **20** | **378.070** | **122.010** | +0.052 | +7.390 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **21** | **378.105** | **126.903** | +0.035 | +4.893 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **22** | **378.150** | **133.196** | +0.045 | +6.293 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **23** | **378.184** | **137.847** | +0.034 | +4.650 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| **24** | **378.215** | **142.034** | +0.031 | +4.188 | **scartata**: WSE non supera il massimo precedente 379.484 m (scalino 16, Q 95.011 m³/s); la portata invece è maggiore |
| 25 | 380.361 | 146.651 | +2.146 | +4.617 | tenuta |

### B16850

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 379.183 | 177.109 | +0.028 | +6.621 | tenuta |
| 29 | 379.204 | 183.926 | +0.021 | +6.817 | tenuta |
| 30 | 379.216 | 189.986 | +0.011 | +6.060 | tenuta |
| **31** | **379.172** | **197.093** | -0.044 | +7.108 | **scartata**: WSE non supera il massimo precedente 379.216 m (scalino 30, Q 189.986 m³/s); la portata invece è maggiore |
| **32** | **379.181** | **203.481** | +0.009 | +6.388 | **scartata**: WSE non supera il massimo precedente 379.216 m (scalino 30, Q 189.986 m³/s); la portata invece è maggiore |
| 33 | 379.229 | 210.446 | +0.048 | +6.965 | tenuta |

### B17700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 375.093 | 197.362 | +0.040 | +7.129 | tenuta |
| 32 | 375.099 | 203.733 | +0.006 | +6.371 | tenuta |
| 33 | 375.168 | 210.727 | +0.070 | +6.994 | tenuta |
| **34** | **375.162** | **216.882** | -0.007 | +6.155 | **scartata**: WSE non supera il massimo precedente 375.168 m (scalino 33, Q 210.727 m³/s); la portata invece è maggiore |
| 35 | 375.193 | 222.991 | +0.031 | +6.109 | tenuta |

### B17750

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 5 | 371.754 | 20.476 | +0.134 | +6.800 | tenuta |
| 6 | 371.861 | 27.183 | +0.107 | +6.706 | tenuta |
| 7 | 371.919 | 33.997 | +0.058 | +6.815 | tenuta |
| **8** | **371.889** | **40.499** | -0.029 | +6.501 | **scartata**: WSE non supera il massimo precedente 371.919 m (scalino 7, Q 33.997 m³/s); la portata invece è maggiore |
| **9** | **371.762** | **47.312** | -0.127 | +6.813 | **scartata**: WSE non supera il massimo precedente 371.919 m (scalino 7, Q 33.997 m³/s); la portata invece è maggiore |
| **10** | **371.794** | **54.654** | +0.032 | +7.342 | **scartata**: WSE non supera il massimo precedente 371.919 m (scalino 7, Q 33.997 m³/s); la portata invece è maggiore |
| **11** | **371.833** | **61.127** | +0.039 | +6.473 | **scartata**: WSE non supera il massimo precedente 371.919 m (scalino 7, Q 33.997 m³/s); la portata invece è maggiore |
| 12 | 371.924 | 66.972 | +0.091 | +5.845 | tenuta |
| … | | | | | |
| 18 | 372.111 | 108.850 | +0.028 | +6.722 | tenuta |
| 19 | 372.137 | 114.580 | +0.026 | +5.730 | tenuta |
| 20 | 372.168 | 121.406 | +0.031 | +6.827 | tenuta |
| **21** | **372.152** | **128.343** | -0.016 | +6.936 | **scartata**: WSE non supera il massimo precedente 372.168 m (scalino 20, Q 121.406 m³/s); la portata invece è maggiore |
| 22 | 372.249 | 135.133 | +0.097 | +6.790 | tenuta |

### B17800

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 18 | 372.060 | 120.704 | +0.052 | +7.470 | tenuta |
| 19 | 372.105 | 127.173 | +0.045 | +6.469 | tenuta |
| 20 | 372.134 | 134.812 | +0.029 | +7.640 | tenuta |
| **21** | **372.080** | **142.420** | -0.054 | +7.607 | **scartata**: WSE non supera il massimo precedente 372.134 m (scalino 20, Q 134.812 m³/s); la portata invece è maggiore |
| **22** | **372.101** | **149.926** | +0.021 | +7.507 | **scartata**: WSE non supera il massimo precedente 372.134 m (scalino 20, Q 134.812 m³/s); la portata invece è maggiore |
| **23** | **372.125** | **156.881** | +0.024 | +6.955 | **scartata**: WSE non supera il massimo precedente 372.134 m (scalino 20, Q 134.812 m³/s); la portata invece è maggiore |
| 24 | 372.152 | 163.616 | +0.026 | +6.735 | tenuta |

### B17850

12 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 369.920 | 7.583 | +0.256 | +4.788 | tenuta |
| 4 | 370.201 | 15.164 | +0.282 | +7.582 | tenuta |
| 5 | 370.409 | 22.704 | +0.208 | +7.540 | tenuta |
| **6** | **370.295** | **30.141** | -0.114 | +7.437 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **7** | **370.370** | **37.710** | +0.076 | +7.569 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **8** | **370.291** | **44.827** | -0.080 | +7.117 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **9** | **370.209** | **52.514** | -0.081 | +7.687 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **10** | **370.157** | **60.577** | -0.052 | +8.063 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **11** | **370.196** | **67.801** | +0.039 | +7.225 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **12** | **370.228** | **74.364** | +0.032 | +6.563 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **13** | **370.268** | **82.102** | +0.040 | +7.738 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **14** | **370.299** | **89.317** | +0.032 | +7.216 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **15** | **370.333** | **98.148** | +0.033 | +8.831 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **16** | **370.357** | **105.217** | +0.024 | +7.069 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| **17** | **370.385** | **112.628** | +0.028 | +7.411 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.704 m³/s); la portata invece è maggiore |
| 18 | 370.417 | 119.491 | +0.032 | +6.863 | tenuta |

### B18250

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 9 | 363.269 | 60.933 | +0.090 | +8.760 | tenuta |
| 10 | 363.339 | 70.217 | +0.070 | +9.284 | tenuta |
| 11 | 363.373 | 78.651 | +0.034 | +8.434 | tenuta |
| **12** | **363.358** | **86.368** | -0.016 | +7.718 | **scartata**: WSE non supera il massimo precedente 363.373 m (scalino 11, Q 78.651 m³/s); la portata invece è maggiore |
| **13** | **363.282** | **95.357** | -0.076 | +8.988 | **scartata**: WSE non supera il massimo precedente 363.373 m (scalino 11, Q 78.651 m³/s); la portata invece è maggiore |
| **14** | **363.249** | **103.775** | -0.033 | +8.418 | **scartata**: WSE non supera il massimo precedente 363.373 m (scalino 11, Q 78.651 m³/s); la portata invece è maggiore |
| **15** | **363.296** | **113.803** | +0.047 | +10.029 | **scartata**: WSE non supera il massimo precedente 363.373 m (scalino 11, Q 78.651 m³/s); la portata invece è maggiore |
| **16** | **363.342** | **122.235** | +0.047 | +8.432 | **scartata**: WSE non supera il massimo precedente 363.373 m (scalino 11, Q 78.651 m³/s); la portata invece è maggiore |
| 17 | 363.391 | 131.306 | +0.048 | +9.071 | tenuta |

### B18700

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 4 | 357.776 | 17.562 | +0.167 | +8.781 | tenuta |
| 5 | 357.832 | 26.319 | +0.056 | +8.757 | tenuta |
| 6 | 357.865 | 34.971 | +0.033 | +8.652 | tenuta |
| **7** | **357.862** | **43.758** | -0.004 | +8.787 | **scartata**: WSE non supera il massimo precedente 357.865 m (scalino 6, Q 34.971 m³/s); la portata invece è maggiore |
| 8 | 357.905 | 52.220 | +0.044 | +8.461 | tenuta |
| … | | | | | |
| 12 | 358.111 | 86.406 | +0.021 | +7.757 | tenuta |
| 13 | 358.120 | 95.370 | +0.009 | +8.965 | tenuta |
| 14 | 358.130 | 103.774 | +0.010 | +8.403 | tenuta |
| **15** | **358.093** | **113.820** | -0.037 | +10.047 | **scartata**: WSE non supera il massimo precedente 358.130 m (scalino 14, Q 103.774 m³/s); la portata invece è maggiore |
| 16 | 358.323 | 122.241 | +0.231 | +8.421 | tenuta |
| … | | | | | |
| 38 | 359.995 | 298.193 | +0.029 | +6.933 | tenuta |
| 39 | 360.018 | 304.965 | +0.023 | +6.773 | tenuta |
| 40 | 360.027 | 311.341 | +0.009 | +6.376 | tenuta |
| **41** | **360.026** | **318.132** | -0.001 | +6.791 | **scartata**: WSE non supera il massimo precedente 360.027 m (scalino 40, Q 311.341 m³/s); la portata invece è maggiore |
| **42** | **360.021** | **324.714** | -0.005 | +6.582 | **scartata**: WSE non supera il massimo precedente 360.027 m (scalino 40, Q 311.341 m³/s); la portata invece è maggiore |

### B18800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 14 | 357.351 | 103.575 | +0.037 | +8.214 | tenuta |
| 15 | 357.399 | 113.798 | +0.049 | +10.223 | tenuta |
| 16 | 357.429 | 122.229 | +0.030 | +8.431 | tenuta |
| **17** | **357.404** | **131.298** | -0.025 | +9.069 | **scartata**: WSE non supera il massimo precedente 357.429 m (scalino 16, Q 122.229 m³/s); la portata invece è maggiore |
| 18 | 357.457 | 139.978 | +0.053 | +8.679 | tenuta |

### B20100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 343.863 | 227.486 | +0.023 | +8.426 | tenuta |
| 29 | 343.864 | 236.446 | +0.000 | +8.961 | tenuta |
| 30 | 343.868 | 244.360 | +0.004 | +7.914 | tenuta |
| **31** | **343.866** | **253.347** | -0.001 | +8.986 | **scartata**: WSE non supera il massimo precedente 343.868 m (scalino 30, Q 244.360 m³/s); la portata invece è maggiore |
| 32 | 343.877 | 261.813 | +0.010 | +8.466 | tenuta |

### B20600

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 339.287 | 273.196 | +0.012 | +7.301 | tenuta |
| 36 | 339.291 | 280.962 | +0.003 | +7.766 | tenuta |
| 37 | 339.293 | 289.388 | +0.002 | +8.426 | tenuta |
| **38** | **339.237** | **297.533** | -0.056 | +8.145 | **scartata**: WSE non supera il massimo precedente 339.293 m (scalino 37, Q 289.388 m³/s); la portata invece è maggiore |
| **39** | **339.230** | **305.540** | -0.007 | +8.007 | **scartata**: WSE non supera il massimo precedente 339.293 m (scalino 37, Q 289.388 m³/s); la portata invece è maggiore |
| **40** | **339.237** | **312.917** | +0.007 | +7.377 | **scartata**: WSE non supera il massimo precedente 339.293 m (scalino 37, Q 289.388 m³/s); la portata invece è maggiore |
| **41** | **339.258** | **320.412** | +0.021 | +7.494 | **scartata**: WSE non supera il massimo precedente 339.293 m (scalino 37, Q 289.388 m³/s); la portata invece è maggiore |
| **42** | **339.283** | **327.582** | +0.025 | +7.171 | **scartata**: WSE non supera il massimo precedente 339.293 m (scalino 37, Q 289.388 m³/s); la portata invece è maggiore |

### B20950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 14 | 334.164 | 103.762 | +0.068 | +8.412 | tenuta |
| 15 | 334.240 | 113.811 | +0.076 | +10.049 | tenuta |
| 16 | 334.272 | 122.347 | +0.032 | +8.535 | tenuta |
| **17** | **334.266** | **131.280** | -0.006 | +8.933 | **scartata**: WSE non supera il massimo precedente 334.272 m (scalino 16, Q 122.347 m³/s); la portata invece è maggiore |
| 18 | 334.310 | 139.966 | +0.044 | +8.686 | tenuta |

### B22450

15 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 25 | 317.682 | 294.816 | +0.055 | +13.086 | tenuta |
| 26 | 317.727 | 306.430 | +0.045 | +11.613 | tenuta |
| 27 | 317.775 | 318.287 | +0.047 | +11.857 | tenuta |
| **28** | **317.758** | **329.560** | -0.017 | +11.273 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **29** | **317.485** | **341.151** | -0.273 | +11.592 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **30** | **317.483** | **351.894** | -0.002 | +10.742 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **31** | **317.542** | **363.404** | +0.059 | +11.511 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **32** | **317.570** | **374.247** | +0.028 | +10.843 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **33** | **317.609** | **385.486** | +0.039 | +11.238 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **34** | **317.647** | **396.268** | +0.038 | +10.782 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **35** | **317.687** | **406.753** | +0.040 | +10.485 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **36** | **317.729** | **417.603** | +0.042 | +10.850 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **37** | **317.717** | **429.389** | -0.012 | +11.786 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **38** | **317.713** | **440.433** | -0.003 | +11.044 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **39** | **317.713** | **451.806** | -0.000 | +11.373 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **40** | **317.711** | **462.449** | -0.002 | +10.642 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **41** | **317.643** | **473.866** | -0.068 | +11.417 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |
| **42** | **317.554** | **484.895** | -0.089 | +11.029 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.287 m³/s); la portata invece è maggiore |

### B23150

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 6 | 309.488 | 55.886 | +0.158 | +13.880 | tenuta |
| 7 | 309.612 | 69.875 | +0.124 | +13.989 | tenuta |
| 8 | 309.627 | 83.532 | +0.015 | +13.658 | tenuta |
| **9** | **309.597** | **97.544** | -0.030 | +14.012 | **scartata**: WSE non supera il massimo precedente 309.627 m (scalino 8, Q 83.532 m³/s); la portata invece è maggiore |
| 10 | 309.676 | 112.022 | +0.079 | +14.478 | tenuta |
| … | | | | | |
| 20 | 310.803 | 247.670 | +0.014 | +13.376 | tenuta |
| 21 | 310.815 | 260.845 | +0.012 | +13.175 | tenuta |
| 22 | 310.818 | 273.752 | +0.004 | +12.908 | tenuta |
| **23** | **310.803** | **285.946** | -0.015 | +12.193 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| **24** | **310.776** | **298.092** | -0.027 | +12.146 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| **25** | **310.761** | **311.543** | -0.015 | +13.451 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| **26** | **310.790** | **323.673** | +0.030 | +12.131 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| **27** | **310.817** | **335.926** | +0.027 | +12.252 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| **28** | **310.811** | **347.501** | -0.007 | +11.575 | **scartata**: WSE non supera il massimo precedente 310.818 m (scalino 22, Q 273.752 m³/s); la portata invece è maggiore |
| 29 | 310.849 | 359.336 | +0.038 | +11.836 | tenuta |

### B24000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 303.749 | 471.819 | +0.035 | +13.325 | tenuta |
| 38 | 303.775 | 484.422 | +0.025 | +12.603 | tenuta |
| 39 | 303.792 | 497.526 | +0.017 | +13.104 | tenuta |
| **40** | **303.774** | **509.740** | -0.017 | +12.215 | **scartata**: WSE non supera il massimo precedente 303.792 m (scalino 39, Q 497.526 m³/s); la portata invece è maggiore |
| 41 | 303.802 | 522.418 | +0.028 | +12.678 | tenuta |

### B24550

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 297.814 | 152.855 | +0.106 | +14.191 | tenuta |
| 14 | 297.902 | 166.497 | +0.088 | +13.642 | tenuta |
| 15 | 297.961 | 181.757 | +0.059 | +15.260 | tenuta |
| **16** | **297.951** | **195.390** | -0.010 | +13.632 | **scartata**: WSE non supera il massimo precedente 297.961 m (scalino 15, Q 181.757 m³/s); la portata invece è maggiore |
| 17 | 298.019 | 209.661 | +0.068 | +14.271 | tenuta |
| … | | | | | |
| 38 | 299.185 | 486.772 | +0.012 | +10.419 | tenuta |
| 39 | 299.209 | 496.751 | +0.024 | +9.979 | tenuta |
| 40 | 299.219 | 505.318 | +0.010 | +8.567 | tenuta |
| **41** | **299.217** | **513.812** | -0.002 | +8.495 | **scartata**: WSE non supera il massimo precedente 299.219 m (scalino 40, Q 505.318 m³/s); la portata invece è maggiore |
| 42 | 299.236 | 521.311 | +0.019 | +7.499 | tenuta |

### B24850

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 33 | 297.219 | 419.206 | +0.024 | +12.231 | tenuta |
| 34 | 297.242 | 430.881 | +0.023 | +11.675 | tenuta |
| 35 | 297.256 | 442.153 | +0.014 | +11.272 | tenuta |
| **36** | **297.255** | **452.945** | -0.001 | +10.792 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **37** | **297.245** | **463.229** | -0.010 | +10.284 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **38** | **297.220** | **471.739** | -0.025 | +8.510 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **39** | **297.180** | **479.751** | -0.040 | +8.011 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **40** | **297.150** | **486.633** | -0.030 | +6.882 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **41** | **297.136** | **493.015** | -0.015 | +6.383 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |
| **42** | **297.130** | **498.591** | -0.006 | +5.576 | **scartata**: WSE non supera il massimo precedente 297.256 m (scalino 35, Q 442.153 m³/s); la portata invece è maggiore |

### B25450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 7 | 291.376 | 69.876 | +0.106 | +13.995 | tenuta |
| 8 | 291.458 | 83.534 | +0.081 | +13.657 | tenuta |
| 9 | 291.514 | 97.526 | +0.057 | +13.992 | tenuta |
| **10** | **291.514** | **111.988** | -0.000 | +14.462 | **scartata**: WSE non supera il massimo precedente 291.514 m (scalino 9, Q 97.526 m³/s); la portata invece è maggiore |
| 11 | 291.566 | 125.687 | +0.052 | +13.699 | tenuta |

### B25750

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 19 | 287.064 | 236.283 | +0.047 | +12.736 | tenuta |
| 20 | 287.122 | 250.560 | +0.058 | +14.277 | tenuta |
| 21 | 287.159 | 264.665 | +0.037 | +14.105 | tenuta |
| **22** | **287.152** | **278.647** | -0.008 | +13.982 | **scartata**: WSE non supera il massimo precedente 287.159 m (scalino 21, Q 264.665 m³/s); la portata invece è maggiore |
| 23 | 287.189 | 291.919 | +0.038 | +13.272 | tenuta |

### B26200

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 19 | 283.830 | 236.146 | +0.047 | +12.605 | tenuta |
| 20 | 283.866 | 250.549 | +0.037 | +14.403 | tenuta |
| 21 | 283.895 | 264.668 | +0.029 | +14.119 | tenuta |
| **22** | **283.889** | **278.643** | -0.006 | +13.975 | **scartata**: WSE non supera il massimo precedente 283.895 m (scalino 21, Q 264.668 m³/s); la portata invece è maggiore |
| **23** | **283.877** | **291.917** | -0.012 | +13.274 | **scartata**: WSE non supera il massimo precedente 283.895 m (scalino 21, Q 264.668 m³/s); la portata invece è maggiore |
| 24 | 283.911 | 304.949 | +0.034 | +13.032 | tenuta |

### B29250

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 27 | 258.423 | 356.382 | +0.020 | +14.651 | tenuta |
| 28 | 258.440 | 370.546 | +0.017 | +14.164 | tenuta |
| 29 | 258.457 | 384.923 | +0.016 | +14.377 | tenuta |
| **30** | **258.401** | **398.912** | -0.056 | +13.989 | **scartata**: WSE non supera il massimo precedente 258.457 m (scalino 29, Q 384.923 m³/s); la portata invece è maggiore |
| **31** | **258.420** | **413.362** | +0.020 | +14.450 | **scartata**: WSE non supera il massimo precedente 258.457 m (scalino 29, Q 384.923 m³/s); la portata invece è maggiore |
| **32** | **258.439** | **427.592** | +0.019 | +14.230 | **scartata**: WSE non supera il massimo precedente 258.457 m (scalino 29, Q 384.923 m³/s); la portata invece è maggiore |
| 33 | 258.459 | 442.123 | +0.019 | +14.531 | tenuta |

### B33150

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 18 | 240.980 | 284.495 | +0.040 | +18.030 | tenuta |
| 19 | 241.009 | 301.031 | +0.029 | +16.536 | tenuta |
| 20 | 241.028 | 319.536 | +0.019 | +18.505 | tenuta |
| **21** | **241.023** | **337.348** | -0.005 | +17.812 | **scartata**: WSE non supera il massimo precedente 241.028 m (scalino 20, Q 319.536 m³/s); la portata invece è maggiore |
| 22 | 241.048 | 355.655 | +0.024 | +18.307 | tenuta |
| **23** | **240.874** | **368.110** | -0.174 | +12.454 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **24** | **240.865** | **385.245** | -0.009 | +17.136 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **25** | **240.870** | **402.599** | +0.005 | +17.354 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **26** | **240.906** | **420.404** | +0.036 | +17.806 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **27** | **240.942** | **437.802** | +0.035 | +17.398 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **28** | **240.978** | **454.872** | +0.036 | +17.070 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| **29** | **241.014** | **472.108** | +0.036 | +17.236 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 355.655 m³/s); la portata invece è maggiore |
| 30 | 241.048 | 488.795 | +0.034 | +16.687 | tenuta |
| … | | | | | |
| 32 | 241.111 | 519.766 | +0.028 | +13.888 | tenuta |
| 33 | 241.139 | 533.613 | +0.028 | +13.847 | tenuta |
| 34 | 241.162 | 545.083 | +0.023 | +11.470 | tenuta |
| **35** | **241.154** | **541.220** | -0.008 | -3.863 | **scartata**: WSE non supera il massimo precedente 241.162 m (scalino 34, Q 545.083 m³/s); anche la portata non cresce |
| 36 | 241.174 | 551.118 | +0.020 | +9.898 | tenuta |

### B33200

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.551 | 512.456 | +0.049 | +13.370 | tenuta |
| 33 | 241.600 | 525.629 | +0.049 | +13.173 | tenuta |
| 34 | 241.638 | 536.456 | +0.038 | +10.827 | tenuta |
| **35** | **241.625** | **532.774** | -0.013 | -3.682 | **scartata**: WSE non supera il massimo precedente 241.638 m (scalino 34, Q 536.456 m³/s); anche la portata non cresce |
| 36 | 241.658 | 542.344 | +0.033 | +9.570 | tenuta |
| … | | | | | |
| 39 | 241.740 | 568.932 | +0.026 | +8.595 | tenuta |
| 40 | 241.769 | 577.086 | +0.028 | +8.153 | tenuta |
| 41 | 241.779 | 580.959 | +0.010 | +3.874 | tenuta |
| **42** | **241.778** | **582.115** | -0.001 | +1.156 | **scartata**: WSE non supera il massimo precedente 241.779 m (scalino 41, Q 580.959 m³/s); la portata invece è maggiore |

### B33250

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.557 | 529.538 | +0.056 | +14.362 | tenuta |
| 33 | 241.613 | 544.146 | +0.056 | +14.609 | tenuta |
| 34 | 241.657 | 555.702 | +0.045 | +11.556 | tenuta |
| **35** | **241.642** | **551.701** | -0.015 | -4.001 | **scartata**: WSE non supera il massimo precedente 241.657 m (scalino 34, Q 555.702 m³/s); anche la portata non cresce |
| 36 | 241.680 | 561.952 | +0.038 | +10.250 | tenuta |

### B33300

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.432 | 529.529 | +0.061 | +14.360 | tenuta |
| 33 | 241.492 | 544.189 | +0.060 | +14.660 | tenuta |
| 34 | 241.538 | 555.700 | +0.046 | +11.511 | tenuta |
| **35** | **241.523** | **551.699** | -0.015 | -4.001 | **scartata**: WSE non supera il massimo precedente 241.538 m (scalino 34, Q 555.700 m³/s); anche la portata non cresce |
| 36 | 241.564 | 561.962 | +0.041 | +10.263 | tenuta |

### B33350

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.362 | 529.422 | +0.063 | +14.256 | tenuta |
| 33 | 241.424 | 543.855 | +0.062 | +14.433 | tenuta |
| 34 | 241.474 | 555.381 | +0.050 | +11.526 | tenuta |
| **35** | **241.457** | **551.419** | -0.017 | -3.962 | **scartata**: WSE non supera il massimo precedente 241.474 m (scalino 34, Q 555.381 m³/s); anche la portata non cresce |
| 36 | 241.501 | 561.587 | +0.044 | +10.168 | tenuta |

### B33400

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.201 | 529.534 | +0.064 | +14.367 | tenuta |
| 33 | 241.273 | 543.845 | +0.072 | +14.311 | tenuta |
| 34 | 241.325 | 555.695 | +0.053 | +11.850 | tenuta |
| **35** | **241.308** | **551.701** | -0.018 | -3.994 | **scartata**: WSE non supera il massimo precedente 241.325 m (scalino 34, Q 555.695 m³/s); anche la portata non cresce |
| 36 | 241.353 | 561.955 | +0.045 | +10.254 | tenuta |

### B33450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.693 | 529.526 | +0.037 | +14.354 | tenuta |
| 33 | 239.730 | 543.661 | +0.037 | +14.134 | tenuta |
| 34 | 239.763 | 555.695 | +0.032 | +12.034 | tenuta |
| **35** | **239.752** | **551.709** | -0.011 | -3.986 | **scartata**: WSE non supera il massimo precedente 239.763 m (scalino 34, Q 555.695 m³/s); anche la portata non cresce |
| 36 | 239.780 | 561.963 | +0.028 | +10.254 | tenuta |

### B33500

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 240.063 | 529.525 | +0.032 | +14.360 | tenuta |
| 33 | 240.094 | 543.549 | +0.031 | +14.024 | tenuta |
| 34 | 240.122 | 555.698 | +0.028 | +12.149 | tenuta |
| **35** | **240.113** | **551.697** | -0.009 | -4.001 | **scartata**: WSE non supera il massimo precedente 240.122 m (scalino 34, Q 555.698 m³/s); anche la portata non cresce |
| 36 | 240.134 | 561.968 | +0.021 | +10.271 | tenuta |

### B33550

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 240.135 | 521.849 | +0.045 | +14.071 | tenuta |
| 33 | 240.179 | 535.643 | +0.043 | +13.794 | tenuta |
| 34 | 240.214 | 547.492 | +0.035 | +11.849 | tenuta |
| **35** | **240.202** | **543.568** | -0.011 | -3.924 | **scartata**: WSE non supera il massimo precedente 240.214 m (scalino 34, Q 547.492 m³/s); anche la portata non cresce |
| 36 | 240.232 | 553.619 | +0.030 | +10.051 | tenuta |

### B33600

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.934 | 529.527 | +0.049 | +14.363 | tenuta |
| 33 | 239.982 | 543.768 | +0.048 | +14.240 | tenuta |
| 34 | 240.021 | 555.692 | +0.039 | +11.925 | tenuta |
| **35** | **240.008** | **551.693** | -0.013 | -3.999 | **scartata**: WSE non supera il massimo precedente 240.021 m (scalino 34, Q 555.692 m³/s); anche la portata non cresce |
| 36 | 240.048 | 561.959 | +0.039 | +10.266 | tenuta |

### B33650

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.756 | 529.582 | +0.054 | +14.335 | tenuta |
| 33 | 239.808 | 543.969 | +0.053 | +14.388 | tenuta |
| 34 | 239.850 | 555.696 | +0.042 | +11.727 | tenuta |
| **35** | **239.836** | **551.716** | -0.014 | -3.980 | **scartata**: WSE non supera il massimo precedente 239.850 m (scalino 34, Q 555.696 m³/s); anche la portata non cresce |
| 36 | 239.871 | 561.929 | +0.035 | +10.213 | tenuta |

### B33700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.521 | 529.423 | +0.054 | +14.262 | tenuta |
| 33 | 239.574 | 543.707 | +0.053 | +14.285 | tenuta |
| 34 | 239.616 | 555.017 | +0.042 | +11.309 | tenuta |
| **35** | **239.602** | **551.154** | -0.014 | -3.862 | **scartata**: WSE non supera il massimo precedente 239.616 m (scalino 34, Q 555.017 m³/s); anche la portata non cresce |
| 36 | 239.639 | 561.026 | +0.037 | +9.871 | tenuta |

### B33750

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.236 | 529.423 | +0.046 | +14.263 | tenuta |
| 33 | 239.282 | 543.692 | +0.046 | +14.269 | tenuta |
| 34 | 239.319 | 555.014 | +0.036 | +11.322 | tenuta |
| **35** | **239.306** | **551.142** | -0.012 | -3.872 | **scartata**: WSE non supera il massimo precedente 239.319 m (scalino 34, Q 555.014 m³/s); anche la portata non cresce |
| 36 | 239.348 | 561.025 | +0.042 | +9.883 | tenuta |

### B33800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 238.864 | 529.424 | +0.043 | +14.265 | tenuta |
| 33 | 238.906 | 543.601 | +0.042 | +14.177 | tenuta |
| 34 | 238.940 | 555.018 | +0.034 | +11.417 | tenuta |
| **35** | **238.929** | **551.150** | -0.012 | -3.868 | **scartata**: WSE non supera il massimo precedente 238.940 m (scalino 34, Q 555.018 m³/s); anche la portata non cresce |
| 36 | 238.958 | 561.022 | +0.030 | +9.873 | tenuta |

### V00400

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 6 | 397.967 | 4.289 | +0.122 | +1.128 | tenuta |
| 7 | 398.053 | 5.615 | +0.086 | +1.326 | tenuta |
| 8 | 398.167 | 6.601 | +0.114 | +0.986 | tenuta |
| **9** | **398.163** | **7.435** | -0.004 | +0.834 | **scartata**: WSE non supera il massimo precedente 398.167 m (scalino 8, Q 6.601 m³/s); la portata invece è maggiore |
| 10 | 398.168 | 8.325 | +0.005 | +0.890 | tenuta |

### V00800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 1 | 393.907 | 0.000 |  |  | tenuta (asciutta in BASEMENT, ricostruita) |
| 2 | 394.077 | 0.551 | +0.170 | +0.551 | tenuta |
| **3** | **394.070** | **1.219** | -0.007 | +0.668 | **scartata**: WSE non supera il massimo precedente 394.077 m (scalino 2, Q 0.551 m³/s); la portata invece è maggiore |
| 4 | 394.119 | 2.184 | +0.050 | +0.964 | tenuta |

### V02050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 38 | 388.721 | 27.156 | +0.007 | +0.301 | tenuta |
| 39 | 388.727 | 27.429 | +0.006 | +0.274 | tenuta |
| 40 | 388.733 | 27.680 | +0.005 | +0.251 | tenuta |
| **41** | **388.732** | **27.955** | -0.001 | +0.275 | **scartata**: WSE non supera il massimo precedente 388.733 m (scalino 40, Q 27.680 m³/s); la portata invece è maggiore |
| 42 | 388.739 | 28.192 | +0.006 | +0.237 | tenuta |

### V02350

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 386.879 | 19.666 | +0.001 | +0.105 | tenuta |
| 38 | 386.879 | 19.738 | +0.000 | +0.072 | tenuta |
| 39 | 386.879 | 19.794 | +0.000 | +0.055 | tenuta |
| **40** | **386.879** | **19.851** | -0.000 | +0.057 | **scartata**: WSE non supera il massimo precedente 386.879 m (scalino 39, Q 19.794 m³/s); la portata invece è maggiore |
| **41** | **386.879** | **19.889** | -0.000 | +0.039 | **scartata**: WSE non supera il massimo precedente 386.879 m (scalino 39, Q 19.794 m³/s); la portata invece è maggiore |
| **42** | **386.879** | **19.935** | +0.000 | +0.046 | **scartata**: WSE non supera il massimo precedente 386.879 m (scalino 39, Q 19.794 m³/s); la portata invece è maggiore |

### V02850

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 11 | 383.325 | 10.068 | +0.015 | +0.998 | tenuta |
| 12 | 383.326 | 11.095 | +0.000 | +1.026 | tenuta |
| 13 | 383.326 | 11.996 | +0.000 | +0.901 | tenuta |
| **14** | **383.292** | **12.407** | -0.035 | +0.411 | **scartata**: WSE non supera il massimo precedente 383.326 m (scalino 13, Q 11.996 m³/s); la portata invece è maggiore |
| 15 | 383.476 | 12.944 | +0.184 | +0.537 | tenuta |
