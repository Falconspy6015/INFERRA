# Inferra

Inferra is a parameterized FPGA-based CNN accelerator designed for low-latency INT8 neural network inference.

## Overview

Inferra accelerates convolutional neural networks using a custom RTL architecture consisting of:

- Pipelined Convolution Engine
- Parallel MAC Arrays
- ReLU Activation Unit
- Max-Pooling Engine
- BRAM-Based Feature Map Storage
- Parameterized Control Logic

## Architecture

Input Feature Maps
        │
        ▼
 ┌────────────┐
 │ Conv Engine│
 └────────────┘
        │
        ▼
 ┌────────────┐
 │    ReLU    │
 └────────────┘
        │
        ▼
 ┌────────────┐
 │ Max Pool   │
 └────────────┘
        │
        ▼
 ┌────────────┐
 │ Classifier │
 └────────────┘

## Features

- INT8 Fixed Point Inference
- Parameterized Kernel Sizes
- Parallel Multiply-Accumulate Units
- BRAM-Based Memory Hierarchy
- RTL Verification Testbench

## Development Roadmap

- [x] Architecture Design
- [x] RTL Module Specification
- [ ] Convolution Engine
- [ ] MAC Array
- [ ] Pooling Unit
- [ ] Memory Controller
- [ ] End-to-End CNN Inference

## Tools

- Verilog
- Icarus Verilog
- GTKWave
- Vivado (Planned)

## Target Applications

- Edge AI
- Embedded Vision
- FPGA Inference
- Autonomous Systems
# CMOS-Two-Stage-Op-Amp-Design
