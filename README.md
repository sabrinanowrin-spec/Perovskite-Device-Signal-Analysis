# Perovskite-Device-Signal-Analysis
Analyzing how perovskite device optimization impacts communication signal reliability.

## Project Overview
This project demonstrates a **cross-layer study** connecting **device-level perovskite solar cell parameters** to **signal-level communication performance**.  
Specifically, it investigates how variations in perovskite layer thickness affect key electrical parameters (Jsc, Voc, FF, Efficiency) and how these changes influence signal amplitude and Bit Error Rate (BER) in a BPSK communication model.

## Data
The dataset includes simulated results from SCAPS for a FTO/C60/Cs3Sb2I9/Cu2O structure:

| Thickness (cm) | Efficiency   | Voc (V)  | Jsc (mA/cm2)   | FF (%) |
|----------------|---------------|---------|----------------|--------|
| 0.03           | 15.80012      | 1.34495 | 14.26353       | 82.36215 |
| 0.05           | 15.95252      | 1.32297 | 14.44389       | 83.48253 |
| 0.06           | 15.87138      | 1.31649 | 14.34322       | 84.05251 |
| 0.07           | 15.71559      | 1.31152 | 14.22077       | 84.26233 |
| 0.08           | 15.49353      | 1.30764 | 14.06485       | 84.24161 |
| 0.09           | 15.21554      | 1.30449 | 13.87138       | 84.08682 |
| 0.10           | 14.88797      | 1.30183 | 13.63759       | 83.85752 |

---

## Features
- **Efficiency vs Thickness Plot:** Visualize how device performance changes with layer thickness.  
- **Signal Mapping:** Normalizes Jsc to simulate amplitude variations in a BPSK link.  
- **Toy BPSK Simulation:** Generates random bits, modulates with amplitude scaled by Jsc, adds AWGN noise, computes BER.  
- **BER vs Thickness:** Shows how device optimization affects communication reliability.  

## Code Description

This MATLAB code performs a **toy simulation linking perovskite device parameters to communication signal performance**:

1. **Data Initialization:**  
   - Thickness, Jsc, Voc, FF, and Efficiency from SCAPS simulations for a FTO/C60/Cs3Sb2I9/Cu2O structure.

2. **Mapping Jsc → Signal Amplitude:**  
   - Normalizes Jsc to range 0–1 and uses it as the amplitude for a BPSK signal.  
   - Higher Jsc → higher amplitude → stronger signal → better SNR.

3. **BPSK Simulation:**  
   - Generates a random bitstream and maps 0 → -1, 1 → +1 (BPSK symbols).  
   - Scales symbols by normalized amplitude.  
   - Adds AWGN noise for a range of Eb/N0 values.  
   - Performs detection and calculates BER for each thickness and SNR.

4. **Plotting Results:**  
   - **Efficiency vs Thickness**: Shows device performance.  
   - **BER vs Eb/N0**: Demonstrates signal reliability across SNRs for each thickness.  
   - **BER at fixed Eb/N0 vs Thickness**: Shows how device optimization affects communication performance at a specific SNR.

**Files**:
- bpsk_simulation.m
- scaps_results.csv
- README.md


