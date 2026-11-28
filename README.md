# Serial CRC generator

A serial 8-bit CRC generator/checker in Verilog. Input data is shifted in one bit at a time while `active` is high; the computed CRC is then shifted out serially on `CRC_out` with a `valid` strobe.

## Design overview

- 8-bit CRC register, loaded from the `seed` input on reset.
- Feedback is `CRC[0] ^ Data`, XORed into the shift register at the polynomial tap positions.
- After the data phase, the CRC is shifted out bit by bit over 8 cycles, with `valid` high while output bits are presented.

## Repository map

| File | Purpose |
| --- | --- |
| `CRC.v` | Serial CRC module (seed, active/data inputs, serial output) |
| `CRC_tb.v` | Testbench |

## Verification status

RTL and a testbench are included. No fresh simulation results or coverage measurements are supplied by this documentation; CRC behaviour should be checked in simulation before reuse.
