# Voltage Controlled Current Source (VCCS)

This project implements a **Voltage Controlled Current Source (VCCS)** designed for the **IHP SG13G2 (130nm BiCMOS)** process. The design uses a **Miller Operational Amplifier (OPA)** in a feedback loop to precisely control the current through an NMOS pass transistor based on an input control voltage.

## Project Overview

The circuit consists of:
- **Miller OPA**: A two-stage operational amplifier with Miller compensation, providing high gain and stability for the feedback loop.
- **VCCS Stage**: An NMOS pass transistor (`XM1`) and a 25&Omega; feedback resistor (`R0`).
- **Control Mechanism**: The OPA ensures that the voltage across the feedback resistor matches the input control voltage ($V_{inp}$), thereby setting the output current as $I_{out} = V_{inp} / R_{feedback}$.

## Architecture

### Operational Amplifier
- **Topology**: Two-stage Miller-compensated OPA.
- **Devices**: High-performance PMOS and NMOS transistors from the SG13G2 library.
- **Bias Current**: $20 \mu A$.

### VCCS Implementation
The OPA drives the gate of a large NMOS transistor ($W=200\mu m$) to mirror the input voltage across a precision resistor.
- **Input Range**: $0$ to $100 mV$.
- **Nominal Output Current**: Up to $4 mA$ (for $100 mV$ input).

## Project Structure

- `xschem_library/`: Contains Xschem schematics (`.sch`) and symbols (`.sym`).
  - `controlled_current_source.sch`: Top-level VCCS design.
  - `Miller_OPA.sch`: Miller OPA implementation.
- `simulations/`: Spice netlists and simulation results.
  - `controlled_current_source.spice`: Ngspice testbench for DC and transient analysis.
- `xschemrc`: Local Xschem configuration file.

