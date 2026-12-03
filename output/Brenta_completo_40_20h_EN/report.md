# Righe scartate: `Brenta_completo_40_20h`

Generato da `src/main_engelund.jl` il 2026-12-03 19:12.

Il modello 1D vuole livelli (WSE) strettamente crescenti in ogni tabella. Una riga (scalino di
portata BASEMENT) è **scartata** se il suo livello non supera il massimo dei livelli delle righe
precedenti della stessa sezione. Livelli e portate sono quelli dei file BASEMENT; le righe
asciutte iniziali sono ricostruite (non scartate) e qui hanno portata 0.

Per ogni gruppo di righe scartate sono riportate le 3 righe precedenti e la successiva tenuta.
ΔWSE e ΔQ sono le variazioni rispetto allo scalino precedente; `…` separa gruppi lontani.

## Riepilogo

- Righe scartate: **208** in **64** sezioni su 738
- con portata maggiore di quella della riga di livello massimo (il livello non sale mentre la
  portata cresce): **190**
- con portata non maggiore: **18**

| Sezione | Righe scartate |
|---|--:|
| [B01600](#b01600) | 3 |
| [B01950](#b01950) | 1 |
| [B02000](#b02000) | 1 |
| [B02050](#b02050) | 1 |
| [B02100](#b02100) | 1 |
| [B02150](#b02150) | 1 |
| [B03850](#b03850) | 1 |
| [B03900](#b03900) | 21 |
| [B03950](#b03950) | 1 |
| [B04000](#b04000) | 1 |
| [B05800](#b05800) | 1 |
| [B05850](#b05850) | 1 |
| [B07050](#b07050) | 5 |
| [B12400](#b12400) | 5 |
| [B13050](#b13050) | 6 |
| [B13100](#b13100) | 5 |
| [B13400](#b13400) | 2 |
| [B13500](#b13500) | 7 |
| [B13600](#b13600) | 10 |
| [B13750](#b13750) | 2 |
| [B13800](#b13800) | 1 |
| [B14100](#b14100) | 2 |
| [B14200](#b14200) | 14 |
| [B14300](#b14300) | 2 |
| [B14400](#b14400) | 1 |
| [B16050](#b16050) | 1 |
| [B16600](#b16600) | 8 |
| [B17700](#b17700) | 1 |
| [B17750](#b17750) | 7 |
| [B17800](#b17800) | 2 |
| [B17850](#b17850) | 12 |
| [B18250](#b18250) | 5 |
| [B18300](#b18300) | 2 |
| [B18700](#b18700) | 3 |
| [B18800](#b18800) | 1 |
| [B20100](#b20100) | 1 |
| [B20600](#b20600) | 6 |
| [B20950](#b20950) | 1 |
| [B22450](#b22450) | 15 |
| [B23550](#b23550) | 3 |
| [B24800](#b24800) | 2 |
| [B24850](#b24850) | 3 |
| [B25450](#b25450) | 1 |
| [B26200](#b26200) | 2 |
| [B29250](#b29250) | 3 |
| [B32300](#b32300) | 2 |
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
| [V01700](#v01700) | 1 |
| [V01950](#v01950) | 1 |
| [V02350](#v02350) | 4 |
| [V02850](#v02850) | 2 |

## Dettaglio per sezione

### B01600

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 29 | 443.920 | 8.276 | +0.006 | +0.309 | tenuta |
| 30 | 443.927 | 8.614 | +0.007 | +0.339 | tenuta |
| 31 | 443.931 | 8.897 | +0.004 | +0.283 | tenuta |
| **32** | **443.927** | **9.219** | -0.003 | +0.322 | **scartata**: WSE non supera il massimo precedente 443.931 m (scalino 31, Q 8.897 m³/s); la portata invece è maggiore |
| **33** | **443.929** | **9.465** | +0.002 | +0.247 | **scartata**: WSE non supera il massimo precedente 443.931 m (scalino 31, Q 8.897 m³/s); la portata invece è maggiore |
| 34 | 443.932 | 9.774 | +0.002 | +0.308 | tenuta |
| … | | | | | |
| 36 | 443.941 | 10.363 | +0.004 | +0.286 | tenuta |
| 37 | 443.960 | 10.684 | +0.020 | +0.322 | tenuta |
| 38 | 443.968 | 11.031 | +0.008 | +0.347 | tenuta |
| **39** | **443.966** | **11.288** | -0.002 | +0.257 | **scartata**: WSE non supera il massimo precedente 443.968 m (scalino 38, Q 11.031 m³/s); la portata invece è maggiore |
| 40 | 443.974 | 11.637 | +0.007 | +0.349 | tenuta |

### B01950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.793 | 59.312 | +0.020 | +1.203 | tenuta |
| 25 | 443.814 | 60.357 | +0.021 | +1.045 | tenuta |
| 26 | 443.832 | 61.574 | +0.018 | +1.217 | tenuta |
| **27** | **443.827** | **60.992** | -0.005 | -0.582 | **scartata**: WSE non supera il massimo precedente 443.832 m (scalino 26, Q 61.574 m³/s); anche la portata non cresce |
| 28 | 443.848 | 62.260 | +0.020 | +1.268 | tenuta |

### B02000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.498 | 59.278 | +0.017 | +1.064 | tenuta |
| 25 | 443.515 | 60.253 | +0.017 | +0.975 | tenuta |
| 26 | 443.525 | 61.225 | +0.010 | +0.972 | tenuta |
| **27** | **443.522** | **61.047** | -0.003 | -0.178 | **scartata**: WSE non supera il massimo precedente 443.525 m (scalino 26, Q 61.225 m³/s); anche la portata non cresce |
| 28 | 443.537 | 61.875 | +0.015 | +0.828 | tenuta |

### B02050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 443.078 | 58.728 | +0.023 | +0.907 | tenuta |
| 25 | 443.100 | 59.540 | +0.022 | +0.811 | tenuta |
| 26 | 443.121 | 60.354 | +0.022 | +0.815 | tenuta |
| **27** | **443.119** | **60.199** | -0.003 | -0.156 | **scartata**: WSE non supera il massimo precedente 443.121 m (scalino 26, Q 60.354 m³/s); anche la portata non cresce |
| 28 | 443.135 | 60.917 | +0.017 | +0.719 | tenuta |

### B02100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 24 | 442.675 | 58.789 | +0.018 | +0.967 | tenuta |
| 25 | 442.691 | 59.678 | +0.016 | +0.889 | tenuta |
| 26 | 442.706 | 60.507 | +0.015 | +0.830 | tenuta |
| **27** | **442.704** | **60.348** | -0.002 | -0.159 | **scartata**: WSE non supera il massimo precedente 442.706 m (scalino 26, Q 60.507 m³/s); anche la portata non cresce |
| 28 | 442.725 | 61.084 | +0.021 | +0.736 | tenuta |

### B02150

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 5 | 439.759 | 3.565 | +0.208 | +1.867 | tenuta |
| 6 | 439.945 | 5.621 | +0.186 | +2.056 | tenuta |
| 7 | 439.984 | 7.760 | +0.038 | +2.139 | tenuta |
| **8** | **439.926** | **10.042** | -0.058 | +2.282 | **scartata**: WSE non supera il massimo precedente 439.984 m (scalino 7, Q 7.760 m³/s); la portata invece è maggiore |
| 9 | 440.017 | 12.341 | +0.091 | +2.299 | tenuta |

### B03850

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 435.137 | 92.342 | +0.015 | +1.063 | tenuta |
| 40 | 435.151 | 93.309 | +0.014 | +0.966 | tenuta |
| 41 | 435.171 | 94.346 | +0.020 | +1.037 | tenuta |
| **42** | **435.171** | **96.280** | -0.000 | +1.934 | **scartata**: WSE non supera il massimo precedente 435.171 m (scalino 41, Q 94.346 m³/s); la portata invece è maggiore |

### B03900

21 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 433.859 | 59.864 | +0.051 | +4.340 | tenuta |
| 16 | 433.879 | 64.176 | +0.020 | +4.313 | tenuta |
| 17 | 433.944 | 67.928 | +0.065 | +3.752 | tenuta |
| **18** | **433.922** | **70.854** | -0.022 | +2.926 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **19** | **433.921** | **72.713** | -0.001 | +1.859 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **20** | **433.920** | **74.562** | -0.001 | +1.849 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **21** | **433.896** | **76.129** | -0.023 | +1.567 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **22** | **433.850** | **77.494** | -0.047 | +1.365 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **23** | **433.814** | **78.810** | -0.036 | +1.316 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **24** | **433.782** | **80.013** | -0.032 | +1.202 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **25** | **433.752** | **81.338** | -0.030 | +1.325 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **26** | **433.708** | **82.676** | -0.044 | +1.338 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **27** | **433.682** | **83.963** | -0.026 | +1.287 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **28** | **433.745** | **85.274** | +0.063 | +1.311 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **29** | **433.739** | **86.491** | -0.006 | +1.217 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **30** | **433.745** | **87.703** | +0.006 | +1.212 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **31** | **433.792** | **88.870** | +0.047 | +1.167 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **32** | **433.818** | **90.048** | +0.025 | +1.179 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **33** | **433.858** | **91.213** | +0.041 | +1.165 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **34** | **433.881** | **92.705** | +0.023 | +1.491 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **35** | **433.896** | **94.183** | +0.015 | +1.478 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **36** | **433.909** | **95.727** | +0.013 | +1.544 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| **37** | **433.939** | **97.225** | +0.031 | +1.498 | **scartata**: WSE non supera il massimo precedente 433.944 m (scalino 17, Q 67.928 m³/s); la portata invece è maggiore |
| 38 | 433.971 | 98.691 | +0.032 | +1.466 | tenuta |
| 39 | 434.021 | 100.113 | +0.050 | +1.423 | tenuta |
| 40 | 434.070 | 101.440 | +0.049 | +1.327 | tenuta |
| 41 | 434.128 | 102.836 | +0.058 | +1.396 | tenuta |
| **42** | **432.311** | **105.132** | -1.817 | +2.297 | **scartata**: WSE non supera il massimo precedente 434.128 m (scalino 41, Q 102.836 m³/s); la portata invece è maggiore |

### B03950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 434.321 | 101.651 | +0.026 | +1.654 | tenuta |
| 40 | 434.344 | 103.235 | +0.023 | +1.584 | tenuta |
| 41 | 434.369 | 104.841 | +0.025 | +1.606 | tenuta |
| **42** | **433.212** | **107.901** | -1.157 | +3.060 | **scartata**: WSE non supera il massimo precedente 434.369 m (scalino 41, Q 104.841 m³/s); la portata invece è maggiore |

### B04000

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 39 | 434.101 | 107.414 | +0.018 | +1.899 | tenuta |
| 40 | 434.120 | 109.210 | +0.019 | +1.796 | tenuta |
| 41 | 434.138 | 111.031 | +0.018 | +1.821 | tenuta |
| **42** | **434.122** | **114.852** | -0.016 | +3.821 | **scartata**: WSE non supera il massimo precedente 434.138 m (scalino 41, Q 111.031 m³/s); la portata invece è maggiore |

### B05800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 16 | 429.329 | 52.372 | +0.018 | +0.718 | tenuta |
| 17 | 429.347 | 53.640 | +0.018 | +1.268 | tenuta |
| 18 | 429.362 | 54.776 | +0.015 | +1.137 | tenuta |
| **19** | **429.360** | **55.810** | -0.002 | +1.034 | **scartata**: WSE non supera il massimo precedente 429.362 m (scalino 18, Q 54.776 m³/s); la portata invece è maggiore |
| 20 | 429.393 | 56.690 | +0.033 | +0.879 | tenuta |

### B05850

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 15 | 429.183 | 55.114 | +0.015 | +1.199 | tenuta |
| 16 | 429.198 | 56.371 | +0.015 | +1.257 | tenuta |
| 17 | 429.214 | 57.850 | +0.016 | +1.479 | tenuta |
| **18** | **429.213** | **59.218** | -0.001 | +1.367 | **scartata**: WSE non supera il massimo precedente 429.214 m (scalino 17, Q 57.850 m³/s); la portata invece è maggiore |
| 19 | 429.224 | 60.419 | +0.012 | +1.201 | tenuta |

### B07050

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 27 | 426.942 | 69.705 | +0.028 | +1.336 | tenuta |
| 28 | 426.959 | 71.129 | +0.017 | +1.423 | tenuta |
| 29 | 426.965 | 72.635 | +0.006 | +1.506 | tenuta |
| **30** | **426.947** | **74.597** | -0.018 | +1.962 | **scartata**: WSE non supera il massimo precedente 426.965 m (scalino 29, Q 72.635 m³/s); la portata invece è maggiore |
| **31** | **426.957** | **75.885** | +0.009 | +1.288 | **scartata**: WSE non supera il massimo precedente 426.965 m (scalino 29, Q 72.635 m³/s); la portata invece è maggiore |
| 32 | 426.965 | 77.117 | +0.008 | +1.232 | tenuta |
| … | | | | | |
| 34 | 426.985 | 79.369 | +0.011 | +1.104 | tenuta |
| 35 | 426.986 | 80.653 | +0.000 | +1.284 | tenuta |
| 36 | 427.002 | 82.401 | +0.016 | +1.748 | tenuta |
| **37** | **426.996** | **83.785** | -0.006 | +1.384 | **scartata**: WSE non supera il massimo precedente 427.002 m (scalino 36, Q 82.401 m³/s); la portata invece è maggiore |
| **38** | **426.998** | **84.980** | +0.002 | +1.195 | **scartata**: WSE non supera il massimo precedente 427.002 m (scalino 36, Q 82.401 m³/s); la portata invece è maggiore |
| **39** | **427.002** | **86.081** | +0.004 | +1.101 | **scartata**: WSE non supera il massimo precedente 427.002 m (scalino 36, Q 82.401 m³/s); la portata invece è maggiore |
| 40 | 427.005 | 87.143 | +0.003 | +1.062 | tenuta |

### B12400

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 412.616 | 187.106 | +0.012 | +5.549 | tenuta |
| 36 | 412.639 | 192.815 | +0.023 | +5.708 | tenuta |
| 37 | 412.645 | 198.459 | +0.006 | +5.644 | tenuta |
| **38** | **412.608** | **203.773** | -0.036 | +5.315 | **scartata**: WSE non supera il massimo precedente 412.645 m (scalino 37, Q 198.459 m³/s); la portata invece è maggiore |
| **39** | **412.511** | **209.149** | -0.097 | +5.376 | **scartata**: WSE non supera il massimo precedente 412.645 m (scalino 37, Q 198.459 m³/s); la portata invece è maggiore |
| **40** | **412.400** | **215.491** | -0.111 | +6.342 | **scartata**: WSE non supera il massimo precedente 412.645 m (scalino 37, Q 198.459 m³/s); la portata invece è maggiore |
| **41** | **412.340** | **220.670** | -0.060 | +5.179 | **scartata**: WSE non supera il massimo precedente 412.645 m (scalino 37, Q 198.459 m³/s); la portata invece è maggiore |
| **42** | **412.331** | **226.675** | -0.008 | +6.004 | **scartata**: WSE non supera il massimo precedente 412.645 m (scalino 37, Q 198.459 m³/s); la portata invece è maggiore |

### B13050

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 21 | 407.615 | 107.764 | +0.045 | +5.807 | tenuta |
| 22 | 407.652 | 113.619 | +0.037 | +5.855 | tenuta |
| 23 | 407.714 | 119.186 | +0.062 | +5.567 | tenuta |
| **24** | **407.610** | **125.096** | -0.104 | +5.909 | **scartata**: WSE non supera il massimo precedente 407.714 m (scalino 23, Q 119.186 m³/s); la portata invece è maggiore |
| **25** | **407.648** | **130.639** | +0.038 | +5.544 | **scartata**: WSE non supera il massimo precedente 407.714 m (scalino 23, Q 119.186 m³/s); la portata invece è maggiore |
| **26** | **407.688** | **136.348** | +0.040 | +5.708 | **scartata**: WSE non supera il massimo precedente 407.714 m (scalino 23, Q 119.186 m³/s); la portata invece è maggiore |
| 27 | 407.742 | 141.991 | +0.054 | +5.644 | tenuta |
| … | | | | | |
| 31 | 407.936 | 164.676 | +0.122 | +5.631 | tenuta |
| 32 | 407.961 | 170.376 | +0.025 | +5.700 | tenuta |
| 33 | 408.017 | 175.949 | +0.057 | +5.572 | tenuta |
| **34** | **407.908** | **181.519** | -0.109 | +5.571 | **scartata**: WSE non supera il massimo precedente 408.017 m (scalino 33, Q 175.949 m³/s); la portata invece è maggiore |
| **35** | **407.963** | **187.079** | +0.054 | +5.559 | **scartata**: WSE non supera il massimo precedente 408.017 m (scalino 33, Q 175.949 m³/s); la portata invece è maggiore |
| 36 | 408.129 | 192.711 | +0.167 | +5.632 | tenuta |
| … | | | | | |
| 38 | 408.184 | 203.438 | +0.023 | +5.163 | tenuta |
| 39 | 408.206 | 208.682 | +0.022 | +5.244 | tenuta |
| 40 | 408.214 | 214.836 | +0.008 | +6.155 | tenuta |
| **41** | **408.183** | **219.771** | -0.031 | +4.934 | **scartata**: WSE non supera il massimo precedente 408.214 m (scalino 40, Q 214.836 m³/s); la portata invece è maggiore |
| 42 | 408.228 | 225.531 | +0.044 | +5.760 | tenuta |

### B13100

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 2 | 404.132 | 2.275 | +0.945 | +2.275 | tenuta |
| 3 | 404.267 | 5.687 | +0.135 | +3.412 | tenuta |
| 4 | 404.344 | 11.383 | +0.077 | +5.696 | tenuta |
| **5** | **404.260** | **17.066** | -0.085 | +5.683 | **scartata**: WSE non supera il massimo precedente 404.344 m (scalino 4, Q 11.383 m³/s); la portata invece è maggiore |
| **6** | **404.200** | **22.573** | -0.060 | +5.507 | **scartata**: WSE non supera il massimo precedente 404.344 m (scalino 4, Q 11.383 m³/s); la portata invece è maggiore |
| **7** | **404.203** | **28.433** | +0.003 | +5.859 | **scartata**: WSE non supera il massimo precedente 404.344 m (scalino 4, Q 11.383 m³/s); la portata invece è maggiore |
| **8** | **404.265** | **33.922** | +0.062 | +5.490 | **scartata**: WSE non supera il massimo precedente 404.344 m (scalino 4, Q 11.383 m³/s); la portata invece è maggiore |
| **9** | **404.330** | **39.795** | +0.065 | +5.873 | **scartata**: WSE non supera il massimo precedente 404.344 m (scalino 4, Q 11.383 m³/s); la portata invece è maggiore |
| 10 | 404.393 | 45.490 | +0.063 | +5.695 | tenuta |

### B13400

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 401.335 | 165.667 | +0.060 | +4.932 | tenuta |
| 35 | 401.400 | 170.324 | +0.065 | +4.657 | tenuta |
| 36 | 401.540 | 175.103 | +0.140 | +4.779 | tenuta |
| **37** | **401.497** | **178.915** | -0.043 | +3.812 | **scartata**: WSE non supera il massimo precedente 401.540 m (scalino 36, Q 175.103 m³/s); la portata invece è maggiore |
| **38** | **401.532** | **182.789** | +0.036 | +3.874 | **scartata**: WSE non supera il massimo precedente 401.540 m (scalino 36, Q 175.103 m³/s); la portata invece è maggiore |
| 39 | 401.590 | 187.849 | +0.058 | +5.060 | tenuta |

### B13500

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 28 | 399.331 | 133.571 | +0.066 | +5.137 | tenuta |
| 29 | 399.389 | 138.989 | +0.058 | +5.419 | tenuta |
| 30 | 399.449 | 144.543 | +0.060 | +5.554 | tenuta |
| **31** | **399.192** | **149.965** | -0.257 | +5.422 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **32** | **399.223** | **155.427** | +0.031 | +5.462 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **33** | **399.254** | **160.795** | +0.031 | +5.368 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **34** | **399.282** | **165.697** | +0.028 | +4.902 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **35** | **399.311** | **170.392** | +0.028 | +4.695 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **36** | **399.342** | **175.210** | +0.031 | +4.818 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| **37** | **399.447** | **179.772** | +0.105 | +4.562 | **scartata**: WSE non supera il massimo precedente 399.449 m (scalino 30, Q 144.543 m³/s); la portata invece è maggiore |
| 38 | 399.454 | 183.681 | +0.007 | +3.908 | tenuta |

### B13600

10 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 30 | 397.232 | 144.538 | +0.047 | +5.551 | tenuta |
| 31 | 397.276 | 149.964 | +0.045 | +5.426 | tenuta |
| 32 | 397.280 | 155.427 | +0.003 | +5.463 | tenuta |
| **33** | **397.254** | **160.747** | -0.025 | +5.320 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **34** | **397.228** | **165.729** | -0.026 | +4.982 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **35** | **397.228** | **170.379** | -0.000 | +4.650 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **36** | **397.196** | **175.224** | -0.032 | +4.844 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **37** | **397.158** | **179.687** | -0.037 | +4.463 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **38** | **397.130** | **183.521** | -0.028 | +3.834 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **39** | **397.176** | **187.629** | +0.046 | +4.108 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **40** | **397.119** | **191.827** | -0.058 | +4.198 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **41** | **397.099** | **194.748** | -0.020 | +2.920 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |
| **42** | **396.857** | **198.127** | -0.242 | +3.379 | **scartata**: WSE non supera il massimo precedente 397.280 m (scalino 32, Q 155.427 m³/s); la portata invece è maggiore |

### B13750

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 33 | 396.376 | 160.864 | +0.040 | +5.463 | tenuta |
| 34 | 396.409 | 165.711 | +0.033 | +4.847 | tenuta |
| 35 | 396.439 | 170.273 | +0.029 | +4.562 | tenuta |
| **36** | **396.400** | **175.260** | -0.039 | +4.987 | **scartata**: WSE non supera il massimo precedente 396.439 m (scalino 35, Q 170.273 m³/s); la portata invece è maggiore |
| **37** | **396.422** | **179.751** | +0.022 | +4.491 | **scartata**: WSE non supera il massimo precedente 396.439 m (scalino 35, Q 170.273 m³/s); la portata invece è maggiore |
| 38 | 396.441 | 183.477 | +0.019 | +3.726 | tenuta |

### B13800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 33 | 395.634 | 159.969 | +0.053 | +4.926 | tenuta |
| 34 | 395.726 | 164.284 | +0.092 | +4.315 | tenuta |
| 35 | 395.783 | 168.311 | +0.057 | +4.028 | tenuta |
| **36** | **395.771** | **173.610** | -0.012 | +5.298 | **scartata**: WSE non supera il massimo precedente 395.783 m (scalino 35, Q 168.311 m³/s); la portata invece è maggiore |
| 37 | 395.803 | 177.526 | +0.032 | +3.916 | tenuta |

### B14100

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 389.673 | 4.835 | +0.216 | +3.004 | tenuta |
| 4 | 389.874 | 9.912 | +0.202 | +5.077 | tenuta |
| 5 | 389.967 | 14.982 | +0.092 | +5.071 | tenuta |
| **6** | **389.908** | **19.784** | -0.059 | +4.802 | **scartata**: WSE non supera il massimo precedente 389.967 m (scalino 5, Q 14.982 m³/s); la portata invece è maggiore |
| **7** | **389.893** | **24.657** | -0.015 | +4.873 | **scartata**: WSE non supera il massimo precedente 389.967 m (scalino 5, Q 14.982 m³/s); la portata invece è maggiore |
| 8 | 389.988 | 29.518 | +0.096 | +4.862 | tenuta |

### B14200

14 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 26 | 391.727 | 121.804 | +0.023 | +5.095 | tenuta |
| 27 | 391.741 | 126.689 | +0.015 | +4.884 | tenuta |
| 28 | 391.747 | 131.183 | +0.006 | +4.494 | tenuta |
| **29** | **391.741** | **135.706** | -0.006 | +4.523 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **30** | **391.714** | **140.041** | -0.027 | +4.335 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **31** | **391.720** | **144.005** | +0.006 | +3.963 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **32** | **391.724** | **147.863** | +0.004 | +3.859 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **33** | **391.726** | **151.389** | +0.001 | +3.526 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **34** | **391.728** | **154.459** | +0.002 | +3.070 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **35** | **391.728** | **157.345** | +0.000 | +2.886 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **36** | **391.727** | **160.182** | -0.001 | +2.838 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **37** | **391.720** | **162.697** | -0.007 | +2.515 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **38** | **391.715** | **164.839** | -0.006 | +2.142 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **39** | **391.719** | **167.034** | +0.005 | +2.195 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **40** | **391.727** | **169.071** | +0.008 | +2.037 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **41** | **391.732** | **170.540** | +0.005 | +1.469 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |
| **42** | **391.739** | **172.230** | +0.007 | +1.690 | **scartata**: WSE non supera il massimo precedente 391.747 m (scalino 28, Q 131.183 m³/s); la portata invece è maggiore |

### B14300

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 35 | 390.683 | 153.735 | +0.012 | +2.628 | tenuta |
| 36 | 390.700 | 156.354 | +0.017 | +2.619 | tenuta |
| 37 | 390.732 | 158.462 | +0.032 | +2.108 | tenuta |
| **38** | **390.721** | **160.373** | -0.011 | +1.911 | **scartata**: WSE non supera il massimo precedente 390.732 m (scalino 37, Q 158.462 m³/s); la portata invece è maggiore |
| **39** | **390.726** | **162.373** | +0.005 | +2.001 | **scartata**: WSE non supera il massimo precedente 390.732 m (scalino 37, Q 158.462 m³/s); la portata invece è maggiore |
| 40 | 390.738 | 164.126 | +0.012 | +1.752 | tenuta |

### B14400

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 33 | 389.895 | 138.988 | +0.005 | +2.273 | tenuta |
| 34 | 389.913 | 140.906 | +0.018 | +1.918 | tenuta |
| 35 | 389.916 | 142.628 | +0.003 | +1.722 | tenuta |
| **36** | **389.906** | **144.367** | -0.010 | +1.739 | **scartata**: WSE non supera il massimo precedente 389.916 m (scalino 35, Q 142.628 m³/s); la portata invece è maggiore |
| 37 | 389.923 | 145.754 | +0.017 | +1.387 | tenuta |

### B16050

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 381.765 | 5.523 | +0.149 | +3.415 | tenuta |
| 4 | 381.961 | 11.289 | +0.196 | +5.766 | tenuta |
| 5 | 381.989 | 17.058 | +0.028 | +5.769 | tenuta |
| **6** | **381.961** | **22.525** | -0.028 | +5.467 | **scartata**: WSE non supera il massimo precedente 381.989 m (scalino 5, Q 17.058 m³/s); la portata invece è maggiore |
| 7 | 382.047 | 28.080 | +0.086 | +5.556 | tenuta |

### B16600

8 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 13 | 379.144 | 74.886 | +0.125 | +7.071 | tenuta |
| 14 | 379.262 | 81.849 | +0.119 | +6.963 | tenuta |
| 15 | 379.350 | 88.558 | +0.088 | +6.710 | tenuta |
| **16** | **378.863** | **95.532** | -0.487 | +6.974 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **17** | **377.924** | **102.262** | -0.939 | +6.730 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **18** | **377.973** | **109.014** | +0.049 | +6.752 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **19** | **378.024** | **116.201** | +0.051 | +7.186 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **20** | **378.062** | **121.589** | +0.038 | +5.388 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **21** | **378.101** | **127.196** | +0.039 | +5.607 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **22** | **378.146** | **133.113** | +0.045 | +5.918 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| **23** | **378.190** | **139.059** | +0.044 | +5.945 | **scartata**: WSE non supera il massimo precedente 379.350 m (scalino 15, Q 88.558 m³/s); la portata invece è maggiore |
| 24 | 380.292 | 143.833 | +2.102 | +4.774 | tenuta |

### B17700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 375.087 | 204.777 | +0.038 | +6.876 | tenuta |
| 33 | 375.125 | 211.451 | +0.037 | +6.674 | tenuta |
| 34 | 375.163 | 218.229 | +0.038 | +6.778 | tenuta |
| **35** | **375.160** | **224.728** | -0.003 | +6.499 | **scartata**: WSE non supera il massimo precedente 375.163 m (scalino 34, Q 218.229 m³/s); la portata invece è maggiore |
| 36 | 375.194 | 231.357 | +0.035 | +6.629 | tenuta |

### B17750

7 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 4 | 371.595 | 13.671 | +0.153 | +6.825 | tenuta |
| 5 | 371.722 | 20.515 | +0.127 | +6.844 | tenuta |
| 6 | 371.818 | 27.183 | +0.097 | +6.668 | tenuta |
| **7** | **371.805** | **34.047** | -0.013 | +6.864 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| **8** | **371.771** | **40.547** | -0.034 | +6.500 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| **9** | **371.758** | **47.855** | -0.013 | +7.308 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| **10** | **371.722** | **54.715** | -0.036 | +6.860 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| **11** | **371.756** | **61.538** | +0.035 | +6.823 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| **12** | **371.787** | **67.802** | +0.031 | +6.264 | **scartata**: WSE non supera il massimo precedente 371.818 m (scalino 6, Q 27.183 m³/s); la portata invece è maggiore |
| 13 | 371.823 | 74.894 | +0.036 | +7.092 | tenuta |
| … | | | | | |
| 19 | 372.030 | 115.845 | +0.036 | +6.833 | tenuta |
| 20 | 372.062 | 122.041 | +0.032 | +6.195 | tenuta |
| 21 | 372.098 | 128.888 | +0.036 | +6.847 | tenuta |
| **22** | **372.092** | **135.541** | -0.005 | +6.653 | **scartata**: WSE non supera il massimo precedente 372.098 m (scalino 21, Q 128.888 m³/s); la portata invece è maggiore |
| 23 | 372.281 | 143.060 | +0.189 | +7.519 | tenuta |

### B17800

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 19 | 372.101 | 128.489 | +0.052 | +7.618 | tenuta |
| 20 | 372.120 | 135.378 | +0.019 | +6.889 | tenuta |
| 21 | 372.157 | 142.975 | +0.037 | +7.597 | tenuta |
| **22** | **372.146** | **150.449** | -0.010 | +7.473 | **scartata**: WSE non supera il massimo precedente 372.157 m (scalino 21, Q 142.975 m³/s); la portata invece è maggiore |
| **23** | **372.152** | **158.631** | +0.006 | +8.182 | **scartata**: WSE non supera il massimo precedente 372.157 m (scalino 21, Q 142.975 m³/s); la portata invece è maggiore |
| 24 | 372.174 | 165.915 | +0.022 | +7.284 | tenuta |

### B17850

12 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 3 | 369.919 | 7.576 | +0.240 | +4.547 | tenuta |
| 4 | 370.201 | 15.161 | +0.282 | +7.585 | tenuta |
| 5 | 370.409 | 22.737 | +0.208 | +7.577 | tenuta |
| **6** | **370.295** | **30.137** | -0.115 | +7.400 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **7** | **370.371** | **37.750** | +0.076 | +7.613 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **8** | **370.291** | **44.959** | -0.080 | +7.209 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **9** | **370.213** | **53.027** | -0.078 | +8.068 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **10** | **370.158** | **60.644** | -0.055 | +7.617 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **11** | **370.198** | **68.219** | +0.040 | +7.575 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **12** | **370.232** | **75.208** | +0.034 | +6.989 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **13** | **370.272** | **83.039** | +0.039 | +7.831 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **14** | **370.307** | **90.746** | +0.035 | +7.707 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **15** | **370.334** | **98.146** | +0.028 | +7.401 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **16** | **370.361** | **105.716** | +0.026 | +7.569 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| **17** | **370.388** | **112.734** | +0.028 | +7.018 | **scartata**: WSE non supera il massimo precedente 370.409 m (scalino 5, Q 22.737 m³/s); la portata invece è maggiore |
| 18 | 370.421 | 119.592 | +0.033 | +6.858 | tenuta |

### B18250

5 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 9 | 363.275 | 61.469 | +0.095 | +9.252 | tenuta |
| 10 | 363.343 | 70.281 | +0.068 | +8.812 | tenuta |
| 11 | 363.384 | 79.065 | +0.041 | +8.784 | tenuta |
| **12** | **363.363** | **87.270** | -0.021 | +8.205 | **scartata**: WSE non supera il massimo precedente 363.384 m (scalino 11, Q 79.065 m³/s); la portata invece è maggiore |
| **13** | **363.281** | **96.299** | -0.083 | +9.029 | **scartata**: WSE non supera il massimo precedente 363.384 m (scalino 11, Q 79.065 m³/s); la portata invece è maggiore |
| **14** | **363.253** | **105.206** | -0.028 | +8.907 | **scartata**: WSE non supera il massimo precedente 363.384 m (scalino 11, Q 79.065 m³/s); la portata invece è maggiore |
| **15** | **363.289** | **113.809** | +0.037 | +8.603 | **scartata**: WSE non supera il massimo precedente 363.384 m (scalino 11, Q 79.065 m³/s); la portata invece è maggiore |
| **16** | **363.344** | **122.776** | +0.054 | +8.968 | **scartata**: WSE non supera il massimo precedente 363.384 m (scalino 11, Q 79.065 m³/s); la portata invece è maggiore |
| 17 | 363.389 | 131.459 | +0.046 | +8.683 | tenuta |

### B18300

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 31 | 363.753 | 254.073 | +0.040 | +8.614 | tenuta |
| 32 | 363.780 | 262.859 | +0.026 | +8.785 | tenuta |
| 33 | 363.793 | 271.496 | +0.014 | +8.637 | tenuta |
| **34** | **363.752** | **280.227** | -0.042 | +8.731 | **scartata**: WSE non supera il massimo precedente 363.793 m (scalino 33, Q 271.496 m³/s); la portata invece è maggiore |
| **35** | **363.790** | **288.807** | +0.038 | +8.580 | **scartata**: WSE non supera il massimo precedente 363.793 m (scalino 33, Q 271.496 m³/s); la portata invece è maggiore |
| 36 | 363.827 | 297.567 | +0.037 | +8.760 | tenuta |

### B18700

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 359.827 | 292.385 | +0.107 | +6.609 | tenuta |
| 38 | 359.860 | 298.878 | +0.033 | +6.492 | tenuta |
| 39 | 359.885 | 305.282 | +0.025 | +6.404 | tenuta |
| **40** | **359.823** | **312.453** | -0.062 | +7.171 | **scartata**: WSE non supera il massimo precedente 359.885 m (scalino 39, Q 305.282 m³/s); la portata invece è maggiore |
| **41** | **359.844** | **318.849** | +0.022 | +6.397 | **scartata**: WSE non supera il massimo precedente 359.885 m (scalino 39, Q 305.282 m³/s); la portata invece è maggiore |
| **42** | **359.868** | **325.722** | +0.024 | +6.872 | **scartata**: WSE non supera il massimo precedente 359.885 m (scalino 39, Q 305.282 m³/s); la portata invece è maggiore |

### B18800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 14 | 357.353 | 105.205 | +0.041 | +8.908 | tenuta |
| 15 | 357.392 | 113.794 | +0.039 | +8.589 | tenuta |
| 16 | 357.423 | 122.775 | +0.030 | +8.981 | tenuta |
| **17** | **357.401** | **131.444** | -0.021 | +8.669 | **scartata**: WSE non supera il massimo precedente 357.423 m (scalino 16, Q 122.775 m³/s); la portata invece è maggiore |
| 18 | 357.457 | 140.154 | +0.055 | +8.709 | tenuta |

### B20100

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 26 | 343.808 | 210.648 | +0.092 | +8.751 | tenuta |
| 27 | 343.841 | 219.350 | +0.034 | +8.702 | tenuta |
| 28 | 343.864 | 227.810 | +0.022 | +8.461 | tenuta |
| **29** | **343.863** | **236.647** | -0.001 | +8.836 | **scartata**: WSE non supera il massimo precedente 343.864 m (scalino 28, Q 227.810 m³/s); la portata invece è maggiore |
| 30 | 343.867 | 245.438 | +0.004 | +8.791 | tenuta |

### B20600

6 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 339.278 | 267.060 | +0.020 | +7.901 | tenuta |
| 35 | 339.287 | 274.737 | +0.009 | +7.676 | tenuta |
| 36 | 339.292 | 282.531 | +0.005 | +7.795 | tenuta |
| **37** | **339.288** | **290.226** | -0.004 | +7.695 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |
| **38** | **339.233** | **297.979** | -0.056 | +7.753 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |
| **39** | **339.230** | **305.639** | -0.002 | +7.660 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |
| **40** | **339.238** | **313.915** | +0.008 | +8.276 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |
| **41** | **339.259** | **320.981** | +0.021 | +7.066 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |
| **42** | **339.285** | **328.459** | +0.026 | +7.478 | **scartata**: WSE non supera il massimo precedente 339.292 m (scalino 36, Q 282.531 m³/s); la portata invece è maggiore |

### B20950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 14 | 334.175 | 105.203 | +0.070 | +8.905 | tenuta |
| 15 | 334.240 | 113.804 | +0.065 | +8.601 | tenuta |
| 16 | 334.278 | 122.924 | +0.039 | +9.120 | tenuta |
| **17** | **334.266** | **131.452** | -0.012 | +8.528 | **scartata**: WSE non supera il massimo precedente 334.278 m (scalino 16, Q 122.924 m³/s); la portata invece è maggiore |
| 18 | 334.315 | 140.167 | +0.049 | +8.715 | tenuta |

### B22450

15 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 25 | 317.685 | 295.510 | +0.049 | +11.743 | tenuta |
| 26 | 317.729 | 307.063 | +0.044 | +11.553 | tenuta |
| 27 | 317.775 | 318.593 | +0.045 | +11.530 | tenuta |
| **28** | **317.757** | **329.861** | -0.018 | +11.268 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **29** | **317.485** | **341.353** | -0.272 | +11.493 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **30** | **317.534** | **352.825** | +0.049 | +11.471 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **31** | **317.544** | **364.056** | +0.010 | +11.231 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **32** | **317.525** | **375.280** | -0.019 | +11.223 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **33** | **317.612** | **386.330** | +0.087 | +11.050 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **34** | **317.651** | **397.384** | +0.038 | +11.055 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **35** | **317.693** | **408.206** | +0.042 | +10.821 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **36** | **317.725** | **419.191** | +0.032 | +10.985 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **37** | **317.716** | **430.164** | -0.009 | +10.973 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **38** | **317.717** | **441.119** | +0.002 | +10.955 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **39** | **317.713** | **451.917** | -0.004 | +10.798 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **40** | **317.705** | **463.526** | -0.009 | +11.609 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **41** | **317.639** | **474.496** | -0.066 | +10.970 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |
| **42** | **317.553** | **485.854** | -0.086 | +11.359 | **scartata**: WSE non supera il massimo precedente 317.775 m (scalino 27, Q 318.593 m³/s); la portata invece è maggiore |

### B23550

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 10 | 306.383 | 112.077 | +0.126 | +14.059 | tenuta |
| 11 | 306.488 | 126.109 | +0.106 | +14.031 | tenuta |
| 12 | 306.580 | 139.498 | +0.092 | +13.389 | tenuta |
| **13** | **306.410** | **153.789** | -0.170 | +14.291 | **scartata**: WSE non supera il massimo precedente 306.580 m (scalino 12, Q 139.498 m³/s); la portata invece è maggiore |
| **14** | **306.462** | **167.897** | +0.052 | +14.108 | **scartata**: WSE non supera il massimo precedente 306.580 m (scalino 12, Q 139.498 m³/s); la portata invece è maggiore |
| **15** | **306.547** | **181.757** | +0.084 | +13.860 | **scartata**: WSE non supera il massimo precedente 306.580 m (scalino 12, Q 139.498 m³/s); la portata invece è maggiore |
| 16 | 306.621 | 195.932 | +0.075 | +14.176 | tenuta |

### B24800

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 21 | 296.679 | 264.728 | +0.048 | +13.946 | tenuta |
| 22 | 296.711 | 278.480 | +0.032 | +13.752 | tenuta |
| 23 | 296.725 | 293.256 | +0.014 | +14.776 | tenuta |
| **24** | **296.714** | **307.298** | -0.011 | +14.042 | **scartata**: WSE non supera il massimo precedente 296.725 m (scalino 23, Q 293.256 m³/s); la portata invece è maggiore |
| **25** | **296.714** | **321.021** | +0.000 | +13.723 | **scartata**: WSE non supera il massimo precedente 296.725 m (scalino 23, Q 293.256 m³/s); la portata invece è maggiore |
| 26 | 296.753 | 334.563 | +0.039 | +13.542 | tenuta |

### B24850

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 37 | 297.320 | 461.570 | +0.041 | +9.098 | tenuta |
| 38 | 297.336 | 469.870 | +0.016 | +8.301 | tenuta |
| 39 | 297.339 | 477.344 | +0.003 | +7.474 | tenuta |
| **40** | **297.338** | **484.698** | -0.002 | +7.354 | **scartata**: WSE non supera il massimo precedente 297.339 m (scalino 39, Q 477.344 m³/s); la portata invece è maggiore |
| **41** | **297.333** | **490.952** | -0.005 | +6.254 | **scartata**: WSE non supera il massimo precedente 297.339 m (scalino 39, Q 477.344 m³/s); la portata invece è maggiore |
| **42** | **297.327** | **496.935** | -0.006 | +5.983 | **scartata**: WSE non supera il massimo precedente 297.339 m (scalino 39, Q 477.344 m³/s); la portata invece è maggiore |

### B25450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 7 | 291.377 | 69.911 | +0.107 | +14.031 | tenuta |
| 8 | 291.458 | 83.590 | +0.081 | +13.679 | tenuta |
| 9 | 291.515 | 97.998 | +0.057 | +14.407 | tenuta |
| **10** | **291.514** | **112.092** | -0.000 | +14.095 | **scartata**: WSE non supera il massimo precedente 291.515 m (scalino 9, Q 97.998 m³/s); la portata invece è maggiore |
| 11 | 291.568 | 126.110 | +0.054 | +14.017 | tenuta |

### B26200

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 19 | 283.835 | 237.886 | +0.051 | +14.090 | tenuta |
| 20 | 283.867 | 251.157 | +0.033 | +13.271 | tenuta |
| 21 | 283.896 | 265.210 | +0.028 | +14.053 | tenuta |
| **22** | **283.888** | **279.099** | -0.008 | +13.889 | **scartata**: WSE non supera il massimo precedente 283.896 m (scalino 21, Q 265.210 m³/s); la portata invece è maggiore |
| **23** | **283.882** | **293.735** | -0.007 | +14.636 | **scartata**: WSE non supera il massimo precedente 283.896 m (scalino 21, Q 265.210 m³/s); la portata invece è maggiore |
| 24 | 283.919 | 307.486 | +0.037 | +13.752 | tenuta |

### B29250

3 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 26 | 258.404 | 342.609 | +0.020 | +14.492 | tenuta |
| 27 | 258.423 | 357.011 | +0.019 | +14.401 | tenuta |
| 28 | 258.440 | 371.170 | +0.017 | +14.159 | tenuta |
| **29** | **258.383** | **385.680** | -0.058 | +14.510 | **scartata**: WSE non supera il massimo precedente 258.440 m (scalino 28, Q 371.170 m³/s); la portata invece è maggiore |
| **30** | **258.402** | **400.168** | +0.020 | +14.488 | **scartata**: WSE non supera il massimo precedente 258.440 m (scalino 28, Q 371.170 m³/s); la portata invece è maggiore |
| **31** | **258.422** | **414.477** | +0.019 | +14.309 | **scartata**: WSE non supera il massimo precedente 258.440 m (scalino 28, Q 371.170 m³/s); la portata invece è maggiore |
| 32 | 258.441 | 428.870 | +0.019 | +14.393 | tenuta |

### B32300

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 8 | 244.813 | 91.974 | +0.135 | +14.988 | tenuta |
| 9 | 245.106 | 107.674 | +0.293 | +15.700 | tenuta |
| 10 | 245.213 | 123.196 | +0.107 | +15.522 | tenuta |
| **11** | **245.186** | **138.591** | -0.027 | +15.395 | **scartata**: WSE non supera il massimo precedente 245.213 m (scalino 10, Q 123.196 m³/s); la portata invece è maggiore |
| 12 | 245.399 | 153.319 | +0.212 | +14.728 | tenuta |
| 13 | 245.494 | 169.150 | +0.095 | +15.831 | tenuta |
| **14** | **245.487** | **184.644** | -0.006 | +15.494 | **scartata**: WSE non supera il massimo precedente 245.494 m (scalino 13, Q 169.150 m³/s); la portata invece è maggiore |
| 15 | 245.669 | 199.909 | +0.182 | +15.264 | tenuta |

### B33150

9 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 18 | 240.981 | 284.997 | +0.040 | +18.191 | tenuta |
| 19 | 241.012 | 302.739 | +0.030 | +17.742 | tenuta |
| 20 | 241.029 | 320.097 | +0.017 | +17.359 | tenuta |
| **21** | **241.024** | **337.670** | -0.005 | +17.573 | **scartata**: WSE non supera il massimo precedente 241.029 m (scalino 20, Q 320.097 m³/s); la portata invece è maggiore |
| 22 | 241.048 | 356.159 | +0.024 | +18.489 | tenuta |
| **23** | **240.872** | **370.204** | -0.176 | +14.045 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **24** | **240.864** | **387.917** | -0.008 | +17.713 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **25** | **240.873** | **404.084** | +0.010 | +16.167 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **26** | **240.909** | **421.448** | +0.035 | +17.364 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **27** | **240.943** | **438.590** | +0.035 | +17.142 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **28** | **240.979** | **455.661** | +0.036 | +17.071 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| **29** | **241.016** | **472.971** | +0.036 | +17.311 | **scartata**: WSE non supera il massimo precedente 241.048 m (scalino 22, Q 356.159 m³/s); la portata invece è maggiore |
| 30 | 241.051 | 490.132 | +0.035 | +17.161 | tenuta |
| … | | | | | |
| 32 | 241.113 | 520.925 | +0.028 | +13.920 | tenuta |
| 33 | 241.141 | 534.655 | +0.028 | +13.730 | tenuta |
| 34 | 241.165 | 546.749 | +0.024 | +12.094 | tenuta |
| **35** | **241.157** | **542.347** | -0.009 | -4.402 | **scartata**: WSE non supera il massimo precedente 241.165 m (scalino 34, Q 546.749 m³/s); anche la portata non cresce |
| 36 | 241.177 | 552.553 | +0.020 | +10.206 | tenuta |

### B33200

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.554 | 513.514 | +0.049 | +13.338 | tenuta |
| 33 | 241.603 | 526.231 | +0.049 | +12.718 | tenuta |
| 34 | 241.643 | 538.065 | +0.040 | +11.833 | tenuta |
| **35** | **241.629** | **533.864** | -0.014 | -4.201 | **scartata**: WSE non supera il massimo precedente 241.643 m (scalino 34, Q 538.065 m³/s); anche la portata non cresce |
| 36 | 241.663 | 543.706 | +0.034 | +9.842 | tenuta |
| … | | | | | |
| 39 | 241.741 | 569.249 | +0.025 | +8.147 | tenuta |
| 40 | 241.771 | 577.956 | +0.030 | +8.707 | tenuta |
| 41 | 241.779 | 581.075 | +0.008 | +3.120 | tenuta |
| **42** | **241.778** | **582.284** | -0.001 | +1.209 | **scartata**: WSE non supera il massimo precedente 241.779 m (scalino 41, Q 581.075 m³/s); la portata invece è maggiore |

### B33250

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.562 | 530.711 | +0.056 | +14.364 | tenuta |
| 33 | 241.616 | 544.671 | +0.054 | +13.960 | tenuta |
| 34 | 241.664 | 557.423 | +0.048 | +12.752 | tenuta |
| **35** | **241.646** | **552.869** | -0.017 | -4.553 | **scartata**: WSE non supera il massimo precedente 241.664 m (scalino 34, Q 557.423 m³/s); anche la portata non cresce |
| 36 | 241.686 | 563.443 | +0.039 | +10.574 | tenuta |

### B33300

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.437 | 530.716 | +0.061 | +14.370 | tenuta |
| 33 | 241.496 | 544.761 | +0.058 | +14.044 | tenuta |
| 34 | 241.545 | 557.420 | +0.049 | +12.660 | tenuta |
| **35** | **241.527** | **552.879** | -0.018 | -4.541 | **scartata**: WSE non supera il massimo precedente 241.545 m (scalino 34, Q 557.420 m³/s); anche la portata non cresce |
| 36 | 241.570 | 563.472 | +0.043 | +10.593 | tenuta |

### B33350

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.367 | 530.599 | +0.063 | +14.264 | tenuta |
| 33 | 241.428 | 544.755 | +0.062 | +14.156 | tenuta |
| 34 | 241.482 | 557.090 | +0.053 | +12.335 | tenuta |
| **35** | **241.462** | **552.579** | -0.019 | -4.511 | **scartata**: WSE non supera il massimo precedente 241.482 m (scalino 34, Q 557.090 m³/s); anche la portata non cresce |
| 36 | 241.507 | 563.085 | +0.045 | +10.506 | tenuta |

### B33400

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 241.206 | 530.717 | +0.064 | +14.369 | tenuta |
| 33 | 241.278 | 545.079 | +0.073 | +14.362 | tenuta |
| 34 | 241.333 | 557.420 | +0.055 | +12.342 | tenuta |
| **35** | **241.313** | **552.877** | -0.020 | -4.543 | **scartata**: WSE non supera il massimo precedente 241.333 m (scalino 34, Q 557.420 m³/s); anche la portata non cresce |
| 36 | 241.359 | 563.474 | +0.046 | +10.597 | tenuta |

### B33450

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.696 | 530.721 | +0.037 | +14.374 | tenuta |
| 33 | 239.734 | 545.063 | +0.038 | +14.342 | tenuta |
| 34 | 239.767 | 557.421 | +0.033 | +12.358 | tenuta |
| **35** | **239.755** | **552.882** | -0.012 | -4.539 | **scartata**: WSE non supera il massimo precedente 239.767 m (scalino 34, Q 557.421 m³/s); anche la portata non cresce |
| 36 | 239.784 | 563.470 | +0.029 | +10.588 | tenuta |

### B33500

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 240.066 | 530.709 | +0.032 | +14.363 | tenuta |
| 33 | 240.098 | 545.033 | +0.031 | +14.324 | tenuta |
| 34 | 240.126 | 557.427 | +0.029 | +12.394 | tenuta |
| **35** | **240.116** | **552.869** | -0.010 | -4.557 | **scartata**: WSE non supera il massimo precedente 240.126 m (scalino 34, Q 557.427 m³/s); anche la portata non cresce |
| 36 | 240.137 | 563.457 | +0.021 | +10.588 | tenuta |

### B33550

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 240.139 | 523.034 | +0.045 | +14.091 | tenuta |
| 33 | 240.183 | 536.954 | +0.043 | +13.920 | tenuta |
| 34 | 240.219 | 549.181 | +0.036 | +12.226 | tenuta |
| **35** | **240.206** | **544.718** | -0.013 | -4.463 | **scartata**: WSE non supera il massimo precedente 240.219 m (scalino 34, Q 549.181 m³/s); anche la portata non cresce |
| 36 | 240.236 | 555.080 | +0.031 | +10.362 | tenuta |

### B33600

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.938 | 530.712 | +0.049 | +14.365 | tenuta |
| 33 | 239.985 | 544.802 | +0.047 | +14.090 | tenuta |
| 34 | 240.026 | 557.418 | +0.041 | +12.616 | tenuta |
| **35** | **240.012** | **552.866** | -0.014 | -4.552 | **scartata**: WSE non supera il massimo precedente 240.026 m (scalino 34, Q 557.418 m³/s); anche la portata non cresce |
| 36 | 240.053 | 563.464 | +0.041 | +10.598 | tenuta |

### B33650

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.760 | 530.766 | +0.054 | +14.338 | tenuta |
| 33 | 239.812 | 544.791 | +0.052 | +14.025 | tenuta |
| 34 | 239.856 | 557.410 | +0.044 | +12.619 | tenuta |
| **35** | **239.841** | **552.870** | -0.015 | -4.540 | **scartata**: WSE non supera il massimo precedente 239.856 m (scalino 34, Q 557.410 m³/s); anche la portata non cresce |
| 36 | 239.876 | 563.434 | +0.036 | +10.564 | tenuta |

### B33700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.525 | 530.610 | +0.054 | +14.261 | tenuta |
| 33 | 239.577 | 544.508 | +0.052 | +13.898 | tenuta |
| 34 | 239.622 | 556.670 | +0.045 | +12.162 | tenuta |
| **35** | **239.606** | **552.311** | -0.016 | -4.358 | **scartata**: WSE non supera il massimo precedente 239.622 m (scalino 34, Q 556.670 m³/s); anche la portata non cresce |
| 36 | 239.644 | 562.457 | +0.038 | +10.145 | tenuta |

### B33750

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 239.240 | 530.609 | +0.046 | +14.261 | tenuta |
| 33 | 239.285 | 544.605 | +0.045 | +13.997 | tenuta |
| 34 | 239.324 | 556.668 | +0.039 | +12.062 | tenuta |
| **35** | **239.310** | **552.305** | -0.014 | -4.363 | **scartata**: WSE non supera il massimo precedente 239.324 m (scalino 34, Q 556.668 m³/s); anche la portata non cresce |
| 36 | 239.354 | 562.453 | +0.044 | +10.148 | tenuta |

### B33800

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 32 | 238.868 | 530.610 | +0.042 | +14.263 | tenuta |
| 33 | 238.909 | 544.661 | +0.042 | +14.051 | tenuta |
| 34 | 238.945 | 556.668 | +0.036 | +12.007 | tenuta |
| **35** | **238.932** | **552.299** | -0.013 | -4.369 | **scartata**: WSE non supera il massimo precedente 238.945 m (scalino 34, Q 556.668 m³/s); anche la portata non cresce |
| 36 | 238.963 | 562.450 | +0.030 | +10.151 | tenuta |

### V01700

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 390.459 | 26.090 | +0.001 | +0.343 | tenuta |
| 35 | 390.464 | 26.443 | +0.005 | +0.353 | tenuta |
| 36 | 390.468 | 26.816 | +0.004 | +0.373 | tenuta |
| **37** | **390.468** | **27.142** | -0.000 | +0.326 | **scartata**: WSE non supera il massimo precedente 390.468 m (scalino 36, Q 26.816 m³/s); la portata invece è maggiore |
| 38 | 390.470 | 27.411 | +0.002 | +0.269 | tenuta |

### V01950

1 riga scartata

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 36 | 388.866 | 23.480 | +0.004 | +0.140 | tenuta |
| 37 | 388.869 | 23.587 | +0.003 | +0.107 | tenuta |
| 38 | 388.876 | 23.664 | +0.008 | +0.078 | tenuta |
| **39** | **388.874** | **23.773** | -0.003 | +0.109 | **scartata**: WSE non supera il massimo precedente 388.876 m (scalino 38, Q 23.664 m³/s); la portata invece è maggiore |
| 40 | 388.877 | 23.859 | +0.003 | +0.086 | tenuta |

### V02350

4 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 34 | 386.877 | 19.468 | +0.001 | +0.077 | tenuta |
| 35 | 386.879 | 19.548 | +0.001 | +0.080 | tenuta |
| 36 | 386.880 | 19.626 | +0.001 | +0.078 | tenuta |
| **37** | **386.879** | **19.711** | -0.000 | +0.085 | **scartata**: WSE non supera il massimo precedente 386.880 m (scalino 36, Q 19.626 m³/s); la portata invece è maggiore |
| **38** | **386.879** | **19.843** | +0.000 | +0.132 | **scartata**: WSE non supera il massimo precedente 386.880 m (scalino 36, Q 19.626 m³/s); la portata invece è maggiore |
| **39** | **386.879** | **19.925** | -0.000 | +0.082 | **scartata**: WSE non supera il massimo precedente 386.880 m (scalino 36, Q 19.626 m³/s); la portata invece è maggiore |
| **40** | **386.880** | **20.005** | +0.000 | +0.080 | **scartata**: WSE non supera il massimo precedente 386.880 m (scalino 36, Q 19.626 m³/s); la portata invece è maggiore |
| 41 | 386.880 | 20.061 | +0.001 | +0.055 | tenuta |

### V02850

2 righe scartate

| Scalino | WSE [m] | Q [m³/s] | ΔWSE [m] | ΔQ [m³/s] | Esito |
|--:|--:|--:|--:|--:|---|
| 9 | 383.292 | 8.172 | +0.036 | +1.270 | tenuta |
| 10 | 383.312 | 9.097 | +0.020 | +0.925 | tenuta |
| 11 | 383.326 | 10.150 | +0.013 | +1.053 | tenuta |
| **12** | **383.326** | **11.081** | -0.000 | +0.931 | **scartata**: WSE non supera il massimo precedente 383.326 m (scalino 11, Q 10.150 m³/s); la portata invece è maggiore |
| 13 | 383.327 | 11.932 | +0.001 | +0.851 | tenuta |
| **14** | **383.292** | **12.495** | -0.035 | +0.563 | **scartata**: WSE non supera il massimo precedente 383.327 m (scalino 13, Q 11.932 m³/s); la portata invece è maggiore |
| 15 | 383.446 | 12.939 | +0.154 | +0.444 | tenuta |
