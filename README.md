# Inferra

Inferra is a parameterized RTL-based CNN accelerator implementing the fundamental building blocks of neural network inference using Verilog. The project demonstrates a hardware pipeline consisting of convolution, activation, and pooling modules verified through RTL simulation.

## Overview

Inferra implements the core computational stages of CNN inference:

* 3×3 Convolution Engine
* Multiply-Accumulate (MAC) Processing Element
* ReLU Activation Unit
* 2×2 Max-Pooling Engine
* Top-Level CNN Pipeline Integration
* RTL Verification using Icarus Verilog & GTKWave

## Architecture

```
Input Feature Map
        │
        ▼
┌────────────────┐
│ 3×3 Convolution│
└────────────────┘
        │
        ▼
┌────────────────┐
│      ReLU      │
└────────────────┘
        │
        ▼
┌────────────────┐
│  2×2 Max Pool  │
└────────────────┘
        │
        ▼
Output Feature Map
```

## Repository Structure

```
Inferra/
├── rtl/
│   ├── mac.v
│   ├── conv.v
│   ├── relu.v
│   ├── pool.v
│   └── top.v
├── tb/
│   ├── mac_tb.v
│   ├── conv_tb.v
│   ├── relu_tb.v
│   ├── pool_tb.v
│   └── top_tb.v
├── waveforms/
├── docs/
└── README.md
```

## Features

* Parameterized RTL modules
* INT8 signed arithmetic
* 3×3 convolution engine
* ReLU activation
* 2×2 max pooling
* End-to-end CNN pipeline verification
* VCD waveform generation
* GTKWave visualization

## Verification

Each RTL module is independently verified through dedicated testbenches:

* MAC Processing Element
* Convolution Engine
* ReLU Activation
* Max Pooling
* Complete CNN Pipeline

Simulation environment:

* Icarus Verilog
* GTKWave

## Results

Example Outputs

| Kernel      | Output |
| ----------- | -----: |
| Sobel-style |      9 |
| All-Ones    |     45 |

## Build & Run

Compile:

```bash
iverilog -o inferra_tb rtl/*.v tb/top_tb.v
```

Run:

```bash
vvp inferra_tb
```

View Waveforms:

```bash
gtkwave waveforms/top.vcd
```

## Development Roadmap

* [x] RTL Architecture
* [x] MAC Processing Element
* [x] 3×3 Convolution Engine
* [x] ReLU Activation
* [x] 2×2 Max Pooling
* [x] Top-Level Pipeline Integration
* [x] RTL Verification
* [ ] Sliding Window Convolution
* [ ] Parallel MAC Array Architecture
* [ ] BRAM-Based Feature Map Buffer
* [ ] AXI Interface
* [ ] FPGA Deployment (Vivado)

## Tools

* Verilog HDL
* Icarus Verilog
* GTKWave
* Vivado (Planned)

## Applications

* FPGA-based AI Acceleration
* Edge AI
* Embedded Vision
* Hardware CNN Inference
* Digital System Design

