# Architecture notes

The project goal is a 16-bit, four-lane GPU-like processor.

## Current hardware designs

| Source | Circuit |
| --- | --- |
| [and_gate.v](../rtl/and_gate.v) | Two-input AND gate |
| [xnor_gate.v](../rtl/xnor_gate.v) | Two-input XNOR gate |
| [mux2.v](../rtl/mux2.v) | Two-input multiplexer |
| [mux4.v](../rtl/mux4.v) | Four-input multiplexer |
