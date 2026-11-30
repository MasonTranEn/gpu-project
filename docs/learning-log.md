# Learning log

For each exercise, record the module you worked on, the behavior you expected, and what you observed in the simulation or waveform. Note any questions you want to revisit.

## 2026-11-29 — Hardware learning-log backfill

These entries reconstruct the work through November 29 from the saved Verilog designs and project chats. The simulation results below come from fresh runs against a temporary copy of the saved project.

### AND gate · `and_gate`

- **Implementation and benefit.** Used a continuous `a & b` assignment to drive the output. This introduced the Verilog workflow from a Boolean expression to a simulation trace and showed how a signal can enable or mask another signal.
- **Learning.** A continuous assignment describes a connection that responds to its inputs. The testbench's delay statements space out input changes so their effects are visible in the waveform.
- **Testing.** `make and_gate` printed all four input combinations. An independent comparison confirmed that only `11` produced a 1. The saved bench prints the output without making its own comparison.

### XNOR gate · `xnor_gate`

- **Implementation and benefit.** Combined the both-low and both-high terms to build a one-bit equality check.
- **Mistake and lesson.** The first practice attempt wrote the correct Boolean expression after `assign` but omitted the destination. The saved design drives the declared `out` signal.
- **Testing.** `make xnor_gate` printed all four input combinations. An independent comparison confirmed that only `00` and `11` produced a 1. The saved bench prints the output without making its own comparison.

### 2-to-1 multiplexer · `mux2`

- **Implementation and benefit.** Built the selector independently using two gated input paths. With `sel = 0` the output follows `a`, and with `sel = 1` it follows `b`. This is the same data-selection idea later used to choose an ALU result.
- **Learning.** Tests with different values on the data inputs expose swapped select mappings. When both data inputs match, either selection produces the same result.
- **Testing.** `make mux2` printed all eight combinations of the two data inputs and select bit. An independent comparison matched the selected input in all eight cases.

### 4-to-1 multiplexer · `mux4`

- **Implementation and benefit.** Extended the two-input design using four product terms for select codes `00`, `01`, `10`, and `11`. Each code enables exactly one input path.
- **Learning.** Deriving the `a` path first as `a & ~sel1 & ~sel0` made the mapping explicit. Keeping the checks inside the stimulus loop lets the bench compare the selected output after each input change.
- **Testing.** `make mux4` reported `ALL TESTS PASSED`. The saved bench checks all 64 binary input and select combinations. An independent comparison matched all 64 printed results as well.

### Half adder · `half_adder`

- **Implementation and benefit.** Used XOR for the low bit of the sum and AND for the carry. This separated the output bit from the overflow into the next bit position.
- **Learning.** For `1 + 1`, the output pair is carry 1 and sum 0. The two signals together represent binary `10`.
- **Testing.** `make half_adder` printed all four input combinations. An independent comparison confirmed that `sum + 2 × carry` matched `a + b` for each row.

### Full adder · `full_adder`

- **Implementation and benefit.** Added a carry-in input. XOR across the three inputs gives the sum, and the carry-out is high when at least two inputs are high. This makes one bit stage reusable throughout a wider adder.
- **Mistake and lesson.** The standalone bench is missing a semicolon after its module header. The compiler points at the declaration that follows the header.
- **Testing.** `make full_adder` failed to compile, so the standalone eight-case test did not run. The same RTL was exercised inside the passing ripple-carry adder, add/subtract unit, and ALU simulations.

### Fixed-width four-bit adder · `adder4`

- **Implementation and benefit.** Wired four full adders by hand, with the low-bit carry-in tied to zero. The explicit wiring shows where each carry enters the next bit and where the final carry leaves the circuit.
- **Mistake and lesson.** The testbench starts an extra `initial begin` and places integer declarations inside an unnamed block under the Makefile's Verilog-2005 mode.
- **Testing.** `make adder4` failed to compile. The bench intends to compare the five-bit carry-and-sum result for all 256 operand pairs. That standalone sweep remains unverified.

### Parameterized ripple-carry adder · `ripple_adder`

- **Implementation and benefit.** Replaced the hand-wired stages with a Verilog generate loop and a `WIDTH` parameter. The carry bus links each stage, so the same RTL can be instantiated at different widths.
- **Learning.** The final carry must be part of the comparison to catch overflow beyond the sum width. A ripple-carry design is simple to scale in code, and its worst-case carry can propagate through every stage.
- **Testing.** `make ripple_adder` passed 65,536 checks at width 16. The test compared the complete 17-bit result for every `A` with `B = 1`, including the maximum-input carry-out. Other widths and arbitrary operand pairs were outside this run.

### Shared 16-bit add/subtract unit · `add_sub16`

- **Implementation and benefit.** Used the `sub` signal to conditionally invert `B` and set the initial carry. The same 16 full-adder stages compute addition and two's-complement subtraction.
- **Learning.** The 16-bit result of `5 − 10` is `16'hFFFB`, which represents −5 in two's complement. Addition tests compare the full carry-and-result value. The subtraction comparisons check the 16-bit result.
- **Testing.** `make add_sub16` passed 131,076 checks. That includes 65,536 tests each of `A + 1` and `A − 1`, plus four directed cases covering ordinary addition and subtraction, a negative result, and maximum-operand addition.

### Five-operation 16-bit ALU · `alu16`

- **Implementation and benefit.** A combinational `case` selects ADD (`000`), SUB (`001`), AND (`010`), OR (`011`), or XOR (`100`). ADD and SUB share the `add_sub16` unit, and bitwise operators implement the three logic paths. Each operation uses the same 16-bit result port.
- **Mistake and lesson.** An earlier run printed `ALL TESTS PASSED` but stopped at `1,310,770,000 ps`. The expanded run finished at `3,276,850,000 ps`, confirming that the added logic loop ran. Turning off console monitoring and waveform dumping before the large loop kept the output manageable while the comparisons continued.
- **Testing.** `make alu16` passed 327,685 checks. That includes 65,536 tests each of `A + 1` and `A − 1`, 65,536 tests each of AND, OR, and XOR with varied operand pairs, and five directed tests with `A = 10` and `B = 5`. The arithmetic sweeps fixed `B` at 1, and the logic sweep paired each `A` with one generated `B`. Full operand-pair coverage remains open.

### Project status

The ALU, shared add/subtract unit, and parameterized ripple-carry adder passed their saved self-checking benches. The full `make test` run still exits with an error because the standalone `adder4` and `full_adder` benches fail to compile. The clocked 16-bit register (`register16`) has yet to be started.
