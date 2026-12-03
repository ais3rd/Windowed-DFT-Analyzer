# Windowed DFT Analyzer

A Delphi VCL app that applies Rectangular, Triangular, Hanning, Hamming, and Blackman windows to a two-tone sine and plots the windowed DFT magnitude spectrum.

![Windowed DFT Analyzer](screenshot.png)

## Signals
The test signal is the sum of two sine waves:
```
x[n] = A1 · sin(2π · f1 · n / fs) + A2 · sin(2π · f2 · n / fs)
```
Default inputs: A1 = 5, A2 = 10, f1 = 5 Hz, f2 = 20 Hz, N = 210 samples, fs = 250 Hz.

## Window Functions
| Window | Formula |
|---|---|
| Rectangular | `w[n] = 1` |
| Triangular | `w[n] = 1 - \|2n - (N-1)\| / (N-1)` |
| Hanning | `w[n] = 0.5 - 0.5 · cos(2πn / (N-1))` |
| Hamming | `w[n] = 0.54 - 0.46 · cos(2πn / (N-1))` |
| Blackman | `w[n] = 0.42 - 0.5 · cos(2πn / (N-1)) + 0.08 · cos(4πn / (N-1))` |

## DFT
The app computes the DFT from scratch:
```
X[k] = Σ x[n] · w[n] · e^(-j·2π·k·n / N)

Re{X[k]} =  Σ x[n] · w[n] · cos(2π·k·n / N)
Im{X[k]} = -Σ x[n] · w[n] · sin(2π·k·n / N)
|X[k]|   = √(Re² + Im²) / N        (k = 0 and k = N/2)
|X[k]|   = √(Re² + Im²) / (N/2)    (other k)
```
The spectrum is plotted for `k = 0 … N/2` inclusive, with each bin converted to Hz:
```
f = k · fs / N
```
Default: `fs = 250 Hz`, `N = 210`, bin width `fs/N ≈ 1.1905 Hz`, range `0–125 Hz`.

## Inputs
| Field | Meaning |
|---|---|
| Amplitude 1 | Amplitude of the first sine |
| Amplitude 2 | Amplitude of the second sine |
| Frequency 1 | Frequency of the first sine (Hz) |
| Frequency 2 | Frequency of the second sine (Hz) |
| N | Number of samples |
| fs | Sampling frequency (Hz) |
| Window | Rectangular, Triangular, Hanning, Hamming, or Blackman |

## Usage
1. Enter the signal parameters and choose a window.
2. Click **Plot** to plot the signal `x[n]` and window `w[n]` against time.
3. Click **Win** to plot the windowed signal `x[n] · w[n]`.
4. Click **DFT** to plot the magnitude spectrum of the windowed signal.

The window is plotted on the same left amplitude axis with values `0..1`, so it appears flat compared with the larger sine amplitude. The app assumes valid numeric inputs and does not validate them.

## Build
Open `Project1.dproj` in Delphi (RAD Studio, Community Edition works) and run it. It needs the VCL and TeeChart.

## License
Released under the [MIT License](LICENSE).
