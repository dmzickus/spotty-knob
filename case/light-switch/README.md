# Light switch version: print files

**Untested.** These parts have been checked on a computer only. Nobody has printed or assembled one yet, so print the fit test first.

| File | What it is | Filament |
|---|---|---|
| `fit-test.3mf` | Checks the rail, lid catches and shaft fit. Its body and lid are the real parts. | about 18 g |
| `1-spotty-knob-toggle.3mf` | Knob and toggle switch cover | about 40 g |
| `2-rocker-back.3mf` | Cover for rocker (Decora) switches | about 28 g |
| `3-small-wall-back.3mf` | Flat back for a wall with no switch. Use your own tape. | about 10 g |
| `*.stl` | Same parts as single files, plus `spotty-knob.step` for editing | |

- Use PETG. The lid catches may crack in PLA.
- No supports needed. Everything fits a 180 mm bed.
- You also need a Seeed XIAO ESP32-C3 with its antenna, an EC11 encoder with a push button and 15 mm D-shaft, four wires and a USB-C cable.

## Before you mount it

- Turn the breaker off before taking screws out of a switch plate. The cover goes over the plate; nothing connects to the house wiring.
- It reuses the plate's own two 6-32 screws. If they're too short, use 5/8 in screws and no longer.
- The switch must still be reachable so you can cut power to the light.
- Have someone qualified check the design before you rely on it.
