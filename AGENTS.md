# GPU Project agent instructions

## Objective

Build and understand a small 16-bit, four-lane GPU-like processor in Verilog. The current design is combinational and includes gates, multiplexers, adders, a shared add/subtract unit, and a five-operation 16-bit ALU. The next hardware milestone is a standalone clocked 16-bit register. A register file, control logic, four-lane execution, synthesis, timing, and board validation are later milestones.

Help Mason reason from the hardware contract, derive examples, and explain his design. When teaching, ask for his reasoning or give a targeted hint before supplying an implementation.

## Architecture and structure

| Path | Responsibility |
| --- | --- |
| `rtl/` | Synthesizable modules. `full_adder` is reused by `adder4`, `ripple_adder`, and `add_sub16`. |
| `rtl/add_sub16.v` | Shared 16-bit arithmetic used by `alu16`. Subtraction conditionally inverts B and supplies the initial carry. |
| `rtl/alu16.v` | Combinational 16-bit result for ADD (`000`), SUB (`001`), AND (`010`), OR (`011`), and XOR (`100`). The default result is zero. |
| `testbench/` | Simulation stimulus and result checks. |
| `docs/` | Architecture notes and an evidence-based engineering learning log. |
| `Makefile` and `.vscode/` | Existing build, simulation, waveform, and editor commands. |
| `build/` | Generated simulation programs and waveforms. Keep these out of Git. |

## Allowed changes and tools

- Read, review, and run tests without editing existing source. Before modifying original RTL, port lists, opcode mappings, clock/reset behavior, a testbench, or build configuration, show the exact scope and obtain Mason's approval.
- For new modules, agree on the behavior and acceptance cases first. Keep changes focused and explain what the circuit does and why the checks are sufficient for the claimed scope.
- Get approval before committing, pushing, enabling hosted workflows, changing access, removing files, or publishing content. Keep academic, career, and account information out of the public repository.
- Use the existing WSL Ubuntu environment, GNU Make, Icarus Verilog and `vvp`, GTKWave, Git, and VS Code. The default HDL mode is Verilog-2005. Add tools or a language upgrade only for a demonstrated need and with approval.

## Coding and naming

- Use lower snake case. New `rtl/<module>.v` files declare `<module>`. New `testbench/<module>_tb.v` files declare `<module>_tb`. Preserve legacy names unless a change is approved. The current AND-gate file uses `top_module`.
- Use explicit vector widths and sized constants where width matters. Declare signedness deliberately. Document carry, borrow, overflow, and reset conventions at the interface when applicable.
- Use continuous assignments or `always @*` for combinational logic. Use blocking assignments and cover every output path in a combinational block. For clocked state, agree on the active edge and reset/enable priority and use nonblocking assignments.
- Prefer named port connections, meaningful signal names, and short comments for design intent or tradeoffs. Preserve surrounding style and avoid unrelated rewrites.

## Tests and verification

Run from the repository root.

```sh
make help              # Discover current circuit targets
make alu16             # Compile and run the ALU testbench
make compile-alu16     # Compile only
make wave-mux2         # Run a representative GTKWave target
make test              # Run the complete regression
```

- Start with the affected target and check direct dependents. Run the full regression before marking a shared change ready. Report the command, source version, observed result, exit status, and coverage limits.
- Use self-checking comparisons that detect unknown values. Small combinational modules can cover their full truth table. For wider datapaths, describe the sampled input patterns and include boundaries and directed cases. For sequential logic, check agreed edge, capture, hold, and reset/enable behavior.
- A mismatch must reach a failure exit. Under the existing `vvp -N` invocation, use `$stop` on failure and `$finish` on success. Check a known deliberate mismatch in an isolated copy before relying on a test for CI.
- Distinguish implementation, simulation, synthesis, timing, and FPGA evidence. The ALU baseline covers 327,685 selected cases. All ten current benches self-check. Keep successful and deliberate-failure results distinct when validating a change.
- Gate GitHub Actions on a clean `make test` and a proven nonzero result on a deliberate mismatch. Keep CI to one Ubuntu job using Icarus and the existing Makefile. Use read-only repository permissions and push/pull-request triggers.

## Documentation

Update the relevant architecture notes when an approved change affects interfaces or behavior. Append dated learning-log entries that explain the implementation, mistake or decision, observed test result, coverage limit, and next action. Claim only work supported by evidence.
