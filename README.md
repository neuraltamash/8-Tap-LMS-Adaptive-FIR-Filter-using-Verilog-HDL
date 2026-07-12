# 8-Tap LMS Adaptive FIR Filter using Verilog HDL

![Language](https://img.shields.io/badge/Language-Verilog-blue)
![Tool](https://img.shields.io/badge/Tool-Xilinx%20Vivado-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![License](https://img.shields.io/badge/License-MIT-green)

---

## Overview

This project presents the RTL implementation of an **8-Tap Least Mean Squares (LMS) Adaptive FIR Filter** using **Verilog HDL**.

The LMS adaptive filter continuously updates its filter coefficients to minimize the error between the desired signal and the filter output. The design follows a modular RTL architecture and has been verified through behavioral simulation using **Xilinx Vivado**.

---

# Project Highlights

- Designed an **8-Tap LMS Adaptive FIR Filter** in Verilog HDL.
- Implemented modular RTL architecture.
- Developed individual modules for:
  - Delay Line
  - FIR Filter
  - Error Calculation
  - LMS Weight Update
- Verified each module using dedicated testbenches.
- Performed top-level behavioral simulation in Xilinx Vivado.
- Implemented fixed-point arithmetic (Q1.15 format).

---

# LMS Algorithm

The adaptive filter updates its coefficients using the Least Mean Squares (LMS) algorithm.

**Weight Update Equation**

```
w(n+1) = w(n) + μ × e(n) × x(n)
```

where

- **w(n)** = Current filter coefficient
- **μ** = Learning rate
- **e(n)** = Error signal
- **x(n)** = Input sample

The objective is to minimize the error between the desired output and the filter output.

---

# Architecture

```
                 +----------------------+
                 |     Delay Line       |
                 +----------------------+
                           |
                           ▼
                 +----------------------+
                 |      FIR Filter      |
                 +----------------------+
                           |
                           ▼
                 +----------------------+
                 |   Error Calculator   |
                 +----------------------+
                           |
                           ▼
                 +----------------------+
                 | LMS Weight Updater   |
                 +----------------------+
                           |
                           ▼
                 Updated Filter Weights
```

---

# Project Structure

```text
8-Tap-LMS-Adaptive-FIR-Filter-using-Verilog-HDL
│
├── rtl
│   ├── delay_line.v
│   ├── fir_filter.v
│   ├── error_calc.v
│   ├── lms_update.v
│   └── top.v
│
├── tb
│   ├── delay_line_tb.v
│   ├── fir_filter_tb.v
│   ├── error_calc_tb.v
│   ├── lms_update_tb.v
│   └── top_tb.v
│
├── waveforms
│   ├── delay_line.jpeg
│   ├── fir_filter.jpg
│   ├── error_calc.jpg
│   ├── lms_update.jpg
│   ├── pos_error.jpg
│   ├── neg_error.jpg
│   ├── zero_error.jpg
│   └── top.jpg
│
└── README.md
```

---

# RTL Modules

| Module | Description |
|----------|-------------|
| **delay_line.v** | Stores the latest eight input samples |
| **fir_filter.v** | Computes the FIR filter output |
| **error_calc.v** | Calculates the instantaneous error |
| **lms_update.v** | Updates adaptive filter coefficients |
| **top.v** | Integrates all RTL modules |

---

# Testbenches

Each RTL module is verified independently.

- delay_line_tb.v
- fir_filter_tb.v
- error_calc_tb.v
- lms_update_tb.v
- top_tb.v

---

# Simulation Results

The design was verified using **Xilinx Vivado Behavioral Simulation**.

## Delay Line

![Delay Line](waveforms/delay_line.jpeg)

---

## FIR Filter

![FIR Filter](waveforms/fir_filter.jpg)

---

## Error Calculation

![Error Calculation](waveforms/error_calc.jpg)

---

## LMS Weight Update

### Positive Error

![Positive Error](waveforms/pos_error.jpg)

### Negative Error

![Negative Error](waveforms/neg_error.jpg)

### Zero Error

![Zero Error](waveforms/zero_error.jpg)

---

## Top-Level Simulation

![Top Level Simulation](waveforms/top.jpg)

---

# Applications

This adaptive FIR filter can be used in:

- Adaptive Noise Cancellation
- Echo Cancellation
- Channel Equalization
- Signal Prediction
- Biomedical Signal Processing
- Digital Communication Systems
- Audio Processing

---

# Development Environment

| Tool | Version |
|------|---------|
| Language | Verilog HDL |
| Simulator | Xilinx Vivado |
| Editor | Visual Studio Code |
| Version Control | Git |
| Repository Hosting | GitHub |

---

# Future Improvements

- Parameterizable Filter Tap Length
- Pipelined FIR Architecture
- Floating-Point LMS Filter
- FPGA Hardware Implementation
- Real-Time Audio Processing
- Performance Optimization

---

# About the Author

**Altamash Ayaz**

**B.Tech in Electronics & Communication Engineering**

**Jamia Millia Islamia, New Delhi, India**


GitHub: **https://github.com/neuraltamash**

---

# License

This project is licensed under the **MIT License**.
