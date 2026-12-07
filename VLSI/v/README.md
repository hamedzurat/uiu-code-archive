# Exchange modules

This directory contains the main combinational and sequential circuit modules.

## Combinational circuits

### Gates — `combinational/gates/`

- `and_gate.v` — two-input AND gate.
- `or_gate.v` — two-input OR gate.
- `not_gate.v` — inverter.
- `xor_gate.v` — two-input XOR gate.
- `nand_gate.v` — two-input NAND gate.
- `nor_gate.v` — two-input NOR gate.

### Multiplexers — `combinational/muxes/`

- `mux21.v` — selects one of two inputs using one select bit.
- `mux41.v` — selects one of four inputs using two select bits.

### Demultiplexers — `combinational/demuxes/`

- `demux12.v` — routes one input to one of two outputs.
- `demux14.v` — routes one input to one of four outputs; built from `demux12`.

### Decoders — `combinational/decoders/`

- `decoder24.v` — converts 2-bit binary input to one of four active outputs.
- `decoder38.v` — converts 3-bit binary input to one of eight active outputs; built from `decoder24`.

### Adders — `combinational/adders/`

- `half_adder.v` — adds two 1-bit values and produces sum and carry.
- `full_adder.v` — adds two bits and a carry-in; built from two half adders.

### Subtractors — `combinational/subtractors/`

- `half_subtractor.v` — subtracts two 1-bit values and produces difference and borrow.
- `full_subtractor.v` — subtracts two bits and a borrow-in; built from two half subtractors.

## Sequential circuits

### Latches — `sequential/latches/`

- `sr_latch.v` — level-sensitive set/reset latch.
- `d_latch.v` — level-sensitive data latch with enable.

### Flip-flops — `sequential/flip_flops/`

- `sr_flip_flop.v` — clocked set/reset flip-flop.
- `d_flip_flop.v` — clocked data flip-flop with reset.
- `jk_flip_flop.v` — clocked JK flip-flop with reset.
- `t_flip_flop.v` — clocked toggle flip-flop with reset.
- `d_flip_flop_enable.v` — D flip-flop with clock-enable behavior.

### Registers — `sequential/registers/`

- `register4.v` — 4-bit clocked register with enable and reset.
- `shift_register4.v` — 4-bit serial-in shift register with reset.

### Counters — `sequential/counters/`

- `ring_counter4.v` — 4-bit one-hot ring counter.
- `binary_counter4.v` — 4-bit binary up-counter with enable and carry-out.
- `up_down_counter4.v` — 4-bit counter controlled by an up/down direction input.
- `saturating_counter4.v` — 4-bit up-counter that stops at `4'b1111`.

### FSMs — `sequential/fsm/`

- `sequence_detector101.v` — overlapping `101` sequence detector.
- `moore_fsm.v` — two-state Moore FSM with start and done inputs.
- `mealy_fsm.v` — two-state Mealy FSM with an input-dependent accept pulse.
- `traffic_light_fsm.v` — four-state two-direction traffic-light controller.

### Memory — `sequential/memory/`

- `ram.v` — 4-entry × 8-bit RAM with one write port and two read ports.
- `rom.v` — 4-entry × 8-bit asynchronous read-only memory.
- `synchronous_ram.v` — 4-entry × 8-bit single-port RAM with synchronous read and write.
- `fifo4.v` — four-entry × 8-bit synchronous FIFO.

## Running simulations

The testbenches are Verilog programs under `tests/`. They currently print signal values with `$monitor` and finish with `$finish`; they do not yet contain assertions or waveform dump statements.

### Cadence `irun`

From this directory, run one testbench with its design source:

```bash
irun -clean -sv -access +rwc \
  -top and_gate_test \
  combinational/gates/and_gate.v \
  tests/combinational/gates/and_gate_test.v
```

Run every testbench by compiling all RTL sources and selecting each testbench as the top level:

```bash
mkdir -p build
for testbench in $(find tests -name '*_test.v' | sort); do
    name=$(basename "$testbench" _test.v)
    irun -clean -sv -access +rwc \
      -top "${name}_test" \
      -log "build/${name}.log" \
      $(find combinational sequential -name '*.v' | sort) \
      "$testbench" || exit 1
done
```

The separate Cadence flow is also available when the individual tools are preferred:

```bash
ncvlog -work work combinational/gates/and_gate.v tests/combinational/gates/and_gate_test.v
ncelab -access +rwc -work work and_gate_test
ncsim -run work.and_gate_test
```

`filelists/*.f` list RTL source files by circuit family. They do not include testbenches, so a testbench must be added explicitly when using a file list.

### Other simulators

With Icarus Verilog installed, the equivalent one-test flow is:

```bash
iverilog -g2012 -Wall -s and_gate_test \
  -o build/and_gate_test.vvp \
  combinational/gates/and_gate.v \
  tests/combinational/gates/and_gate_test.v
vvp build/and_gate_test.vvp
```

Compilation and simulation output can be placed in `build/`. No current testbench generates VCD or Cadence SHM waveforms. Add `$dumpfile`/`$dumpvars` for VCD output, or `$shm_open`/`$shm_probe` for Cadence waveform databases, before opening the result in a waveform viewer.

### Notes for the installed INCISIVE 10.20 tools

The standalone `ncvlog`, `ncelab`, and `ncsim` commands need an explicit library mapping in a clean build directory:

```bash
rm -rf build/cadence-work
mkdir -p build/cadence-work/worklib
printf 'DEFINE work ./worklib\n' > build/cadence-work/cds.lib

ncvlog -CDSLIB build/cadence-work/cds.lib -WORK work \
  combinational/gates/and_gate.v \
  tests/combinational/gates/and_gate_test.v
ncelab -CDSLIB build/cadence-work/cds.lib -WORK work \
  -access +rwc work.and_gate_test
ncsim -CDSLIB build/cadence-work/cds.lib -run work.and_gate_test
```

For the installed Cadence version, selecting `mux21_test` with `-top mux21_test` can report a duplicate legacy-library unit. Keep the normal `mux21_test.v` naming and run that test without `-top`; `irun` selects its testbench automatically. For a batch loop, special-case this testbench by omitting `-top` only for `mux21_test`.
