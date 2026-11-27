# ModuLab — Analog Modulation App (MATLAB)

An interactive MATLAB App Designer application for exploring analog modulation: set the message and carrier, choose a scheme, and see the modulated and demodulated signals in time and frequency.

**Built:** August 2025 · Communication systems lab project

![ModuLab amplitude modulation window: entering parameters, modulating with DSB-SC, then demodulating to recover the message](media/demo.gif)

## Results

| Scheme | Modulation | Demodulation | Recovered message |
| --- | --- | --- | --- |
| DSB-SC | Message × carrier | Coherent detection + 8th-order IIR low-pass | Matches the message |
| DSB-LC (conventional AM) | Carrier × (1 + a·m(t)) | Envelope detection | Matches the message in amplitude, with a small delay from the smoothing filter |
| LSSB | m·cos − m̂·sin form, lower sideband | Coherent detection + low-pass | Matches the message |
| USSB | Upper sideband | Coherent detection + low-pass | Matches the message |
| FM | `fmmod`, deviation kf | `fmdemod` | Matches the message |
| PM | `pmmod`, sensitivity kp | `pmdemod` | Matches the message |

Six app windows, about 1,900 lines of MATLAB. The full screen recording (82 s) is in [media/demo.mp4](media/demo.mp4).

| DSB-SC | DSB-LC | LSSB |
| --- | --- | --- |
| ![DSB-SC result](media/result_dsb_sc.png) | ![DSB-LC result](media/result_dsb_lc.png) | ![LSSB result](media/result_lssb.png) |
| **USSB** | **FM** | **PM** |
| ![USSB result](media/result_ussb.png) | ![FM result](media/result_fm.png) | ![PM result](media/result_pm.png) |

## How it works

```mermaid
flowchart LR
    H[Home window] --> AI[AM information]
    H --> GI[Angle modulation information]
    AI --> AM[AM simulator<br/>DSB-SC, DSB-LC, LSSB, USSB]
    GI --> FM[FM simulator]
    GI --> PM[PM simulator]
```

1. **Information windows** explain each scheme with a short text and a diagram.
2. **Simulator windows** take the message `m(t) = Am·cos(2π·fm·t)`, the carrier `c(t) = Ac·cos(2π·fc·t)`, the sampling rate `fs`, and the modulation index `a`, `kf` or `kp`.
3. **Modulate** plots the message, carrier and modulated signal, each with its spectrum (FFT, shifted to ±fs/2).
4. **Demodulate** recovers the message and plots it over the original for comparison.
5. **Cycles slider** (1 to 20) zooms the time plots to that many message periods.

## Engineering notes

- **Coherent detection for DSB-SC and SSB.** The received signal is multiplied by the carrier again and passed through an 8th-order low-pass IIR filter (`designfilt`), scaled by 2/Ac² to restore the original amplitude.
- **SSB by the phasing method.** `m·cos(ωc·t) ± m̂·sin(ωc·t)`, with m̂ the 90°-shifted message, keeps only one sideband: the plus sign gives the lower sideband, the minus sign the upper.
- **DSB-LC envelope detection.** The envelope of `Ac(1 + a·mₙ)` with `mₙ = m/max|m|` is divided by Ac, offset by 1 and scaled by `max|m|/a`, which returns the original message at its original amplitude. This needs a ≤ 1, otherwise the envelope folds over (over-modulation).
- **Signal length.** Each run builds 20 s of signal at `fs` (200,001 samples at 10 kHz), which gives sharp spectra but makes large `fs` values slow.

## Repository layout

| Path | Purpose |
| --- | --- |
| `app/*.mlapp` | The six App Designer windows (open and edit in App Designer) |
| `app/*.png, *.gif, *.jpg` | Diagrams shown in the information windows |
| `src/*.m` | The same six windows as plain MATLAB code, for reading on GitHub |
| `media/` | Demo GIF and video, result screenshots |

## Run it

1. Install MATLAB R2023a or later (the app supports R2018a+) with the **Signal Processing Toolbox** (`designfilt`, `envelope`) and the **Communications Toolbox** (`fmmod`, `fmdemod`, `pmmod`, `pmdemod`).
2. Download or clone this repository and set MATLAB's current folder to `app/`.
3. Run `home_window` in the Command Window, or open `home_window.mlapp` and press **Run**.
4. Choose Amplitude or Angle Modulation, enter values (for example Am = 1, fm = 100, Ac = 1, fc = 1000, fs = 10000), then press **Modulate** and **Demodulate**.

`src/` is for reading only: run the app from `app/`, so the two copies of each class don't clash.

## Challenges and fixes

- **Getting the AM envelope detector to the right amplitude.** The envelope detector sees `Ac(1 + a·mₙ)`, so the output has to be divided by Ac, offset by 1 and scaled back by `max|m|/a`; any one of those steps missing shows up as a recovered message at the wrong amplitude.
- **Packaging as a standalone app.** The app was compiled with MATLAB Compiler, but on the test PC the installed app failed with a missing MATLAB Runtime 9.10 error (`mclmcrrt9_10.dll`). The runtime version must match the MATLAB release used to compile, so the fix is to install the matching MATLAB Runtime or recompile with the installed version. The installer is not included here; run the app from MATLAB instead.

## Limitations and next steps

- Add noise (AWGN) and show its effect on each scheme, comparing AM and FM noise performance.
- Add the carrier plots and spectra to the FM and PM windows, as in the AM window.
- Package a standalone app again, built against a matching MATLAB Runtime.

## Author

**Michel Salame** — [LinkedIn](https://www.linkedin.com/in/michel-salame)
