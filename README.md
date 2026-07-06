# Traffic Light Controller (Verilog RTL)

A parameterized Traffic Light Controller designed in Verilog HDL using a Finite State Machine (FSM). The project includes RTL design, simulation, synthesis, schematic generation, and gate-level netlist generation.

---

## Features

- Moore FSM implementation
- Five traffic light states
- Clock Divider for configurable timing
- Modular RTL Design
- Unit Testbenches
- Top-Level Testbench
- RTL Simulation
- Gate-Level Netlist Generation
- RTL Schematic Generation using Yosys

---

## Project Structure

```
traffic-light-controller/
│
├── rtl/
│   ├── clk_divider.v
│   ├── traffic_fsm.v
│   └── traffic_top.v
│
├── tb/
│   ├── clk_divider_tb.v
│   ├── traffic_fsm_tb.v
│   └── traffic_top_tb.v
│
├── syn/
│   └── traffic_top_netlist.v
│
├── README.md
└── .gitignore
```

---

## FSM States

| State | North-South | East-West |
|--------|-------------|-----------|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |
| S4 | Red | Red (Interlock) |

---

## State Transition Diagram

```
S0 → S1 → S2 → S3 → S4 → S0
```

---

## Clock Divider

The clock divider generates a single-cycle enable pulse after a programmable number of input clock cycles.

```
Input Clock
      │
      ▼
Clock Divider
      │
 Enable Pulse
      │
      ▼
Traffic FSM
```

---

## Simulation

Simulation performed using:

- Icarus Verilog
- GTKWave

### Compile

```bash
iverilog -o traffic_top_sim \
rtl/clk_divider.v \
rtl/traffic_fsm.v \
rtl/traffic_top.v \
tb/traffic_top_tb.v
```

### Run

```bash
vvp traffic_top_sim
```

### View Waveform

```bash
gtkwave traffic_top_tb.vcd
```

---

## Synthesis

Synthesized using Yosys.

Example synthesis flow:

```yosys
read_verilog rtl/clk_divider.v
read_verilog rtl/traffic_fsm.v
read_verilog rtl/traffic_top.v

hierarchy -top traffic_top

proc
opt

synth -top traffic_top

write_verilog syn/traffic_top_netlist.v
```

---

## RTL Schematic

Generated using:

```yosys
show -format png -prefix traffic_top_rtl traffic_top
```

---

## Gate-Level Netlist

Generated using:

```yosys
write_verilog syn/traffic_top_netlist.v
```

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- VS Code
- Ubuntu Linux

---

## Future Improvements

- Pedestrian crossing support
- Vehicle sensor inputs
- Configurable traffic timings
- Emergency vehicle priority
- Technology mapping (Sky130)
- Static Timing Analysis (OpenSTA)
- OpenLane physical design flow

---

## Author

**Aanandi Aarya**