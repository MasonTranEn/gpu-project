# GPU Project

I'm building toward a 16-bit, four-lane GPU-like processor in Verilog. So far I've built logic gates, multiplexers, ripple-carry adders, a shared add/subtract unit, and a [five-operation 16-bit ALU](rtl/alu16.v) that supports ADD, SUB, AND, OR, and XOR.

The ALU passed 327,685 simulation checks. The next milestone is a clocked 16-bit register. The [engineering learning log](docs/learning-log.md) documents each circuit, mistakes I worked through, and what its tests cover.

| Path | Purpose |
| --- | --- |
| `rtl/` | Hardware designs |
| `testbench/` | Stimulus and output checks for simulations |
| `build/` | Generated simulation executables and waveforms |
| `docs/` | [Learning log](docs/learning-log.md) and [architecture notes](docs/architecture.md) |
| `.vscode/` | VS Code tasks and Explorer settings |
| `Makefile` | Short commands that handle the compiler, simulator, and file paths |

## Set up Ubuntu or WSL

Install GNU Make, Icarus Verilog, GTKWave, and Git from the Ubuntu terminal.

```sh
sudo apt update
sudo apt install make iverilog gtkwave git
```

On WSL, run the commands from Ubuntu and open the project there with `code .` to use the VS Code WSL workspace. GTKWave needs a graphical display, such as WSLg. The compile and simulation commands also work in a terminal-only session.

## Compile and simulate

Run these commands from the project root.

```sh
make                   # List circuits and commands
make compile-mux2      # Compile without running
make mux2              # Compile if needed, then run the 2-to-1 mux simulation
make mux4              # Run the 4-to-1 mux simulation
make alu16             # Run the five-operation 16-bit ALU simulation
make test              # Attempt every discovered simulation
make wave-mux2         # Run the simulation, then open its waveform in GTKWave
make clean             # Clear current simulation outputs
```

Make pairs `rtl/<circuit>.v` with `testbench/<circuit>_tb.v` and selects `<circuit>_tb` as the top-level module. Follow that naming pattern to add a circuit. Icarus uses Verilog-2005 by default in this Makefile. It writes the compiled simulation to `build/<circuit>.vvp`. Make runs `vvp` from `build/`, so a testbench that uses a relative `$dumpfile("<circuit>.vcd")` writes its waveform there. `make clean` clears simulation outputs directly in `build/` and preserves archives in `build/previous/`.

`make test` keeps going after a failed compile or simulation and returns a nonzero status if any command fails. The Makefile runs `vvp -N` so a testbench mismatch can report an error through `$stop`. Successful benches report the result and finish with `$finish`.

### Current verification

- The 16-bit ALU passed 327,685 checks. This included 65,536 checks each for increment and decrement, 65,536 checks each for AND, OR, and XOR with varied operand pairs, and five directed cases. The run covered a subset of all possible operand pairs.
- The parameterized ripple-carry adder passed 65,536 checks at width 16. The 16-bit add/subtract unit passed 131,076 checks.
- The 4-to-1 multiplexer checks all 64 binary input and select combinations. The AND, XNOR, half-adder, full-adder, and 2-to-1 mux benches check their full binary truth tables. The four-bit adder checks all 256 binary operand pairs.
- All ten testbenches pass with `make test`. A deliberately incorrect expectation in an isolated copy confirmed that a mismatch fails the test command. GitHub Actions runs the same suite on pull requests and pushes to `main`.

## Run from VS Code

Open a design or its testbench, then choose **Tasks: Run Task** from the Command Palette. The current-file tasks use the active file name to pick the circuit.

- **Verilog: Compile Current Circuit** builds the simulator executable. It is also the default build task for Ctrl+Shift+B.
- **Verilog: Run Current Testbench** compiles if needed and runs the simulation.
- **Verilog: Run All Tests** runs the full suite.
- **Verilog: Open Current Waveform** runs the simulation and opens its waveform in GTKWave.
- **Verilog: Clean Simulation Files** clears the current generated outputs.

The Explorer hides `build/` and generated simulation files. The Verilog sources and testbenches remain visible.
