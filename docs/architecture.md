# Inferra Architecture

## Design Goals

- Low latency inference
- FPGA-friendly implementation
- Scalable MAC architecture
- Efficient BRAM utilization

## Compute Engine

Inferra employs a pipelined convolution architecture.

Each processing element contains:

- Multiplier
- Accumulator
- Activation stage

Multiple processing elements operate in parallel.

## Memory System

Feature maps and weights are stored in BRAM.

Data movement strategy:

Weight Buffer
     │
     ▼
MAC Array
     │
     ▼
Output Buffer

## Future Work

- AXI Interface
- DMA Support
- Quantization-Aware Inference
- Multi-Layer CNN Support
