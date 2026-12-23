# Three-Phase Substation Fault Analysis and Overcurrent Protection

I modeled a three-phase substation to study how overcurrent relays can isolate a fault at one facility while keeping the other connected.

The main transformer steps the utility voltage down from 69 kV to 13.8 kV. A 2 km feeder supplies Facility A, and a 4 km feeder supplies Facility B. Each facility has its own transformer that steps the voltage down to 480 V.

## Project files

- **MATLAB/Simulink model:** Uses Simscape Electrical to simulate three-phase faults and test overcurrent relay coordination.
- **AutoCAD drawings:** Show the transformers, feeders, breakers, relays, and calculated current transformer (CT) and potential transformer (PT) ratios.
- **Engineering report:** Explains the calculations, relay settings, and simulation results.

## Simulation results

I tested a fault on the 480 V bus at Facility A under three conditions. All times are measured from the start of the fault.

- **Normal breaker operation:** The local relay sent a trip command after about 0.05 seconds.
- **Local breaker failure:** The feeder relay sent a backup trip command after about 0.20 seconds.
- **Local and feeder breaker failure:** The main relay sent a trip command after about 0.41 seconds.

Facility B stayed connected in the first two tests. In the last test, the main breaker cleared the fault but disconnected both facilities.
