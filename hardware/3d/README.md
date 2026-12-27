# Shoot Angle: 3D-printable parts

Tilting tray, fixed stops and protractor plate. The tray turns on two M4 screws and rests upright or at a measured tilt. Verify every angle against the printed protractor and a plumb line.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `shoot-angle.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/tray.stl` | 120 × 70 × 14 | 37.1 | 31.2 | 16% |
| `stl/upright-a.stl` | 70 × 8 × 61.99 | 18.0 | 12.9 | 29% |
| `stl/upright-b.stl` | 70 × 8 × 61.99 | 18.0 | 12.9 | 29% |
| `stl/protractor.stl` | 119.93 × 59.97 × 2 | 10.9 | 8.3 | 24% |
| **All** | | 84.1 | 65.2 | 22% |

**Revision 3 (2026-12-18).** Tray: 2.4 mm floor (underside and pivot height unchanged) and walls tapering from 3 to 2.4 mm. Uprights: tapered column filleted into a rounded foot with a pointed window between the pivot and the stop pins. Protractor: open centre with a base bar and three spokes to the plumb-line hub; ticks unchanged. Hole sizes and positions, seats, fits and overall sizes are unchanged (checked with `parts_check.json` and the shared checker); about 22% less plastic overall. Status is unchanged: CAD only, not sliced or printed.

## Printing

- Stage 1, bench and demo: PLA+, indoors only. It softens at about 55–60 °C: never outdoors or in a barn, and never left in a parked vehicle or closed trunk in a warm climate.
- Stage 2, field trial, once the geometry is settled: ASA for sun and barns, or PETG for shade. Set `material_profile` to `ASA_FIELD` or `PETG_FIELD` and export again; the STL files are `PLA_BENCH`.
- Guide: https://oasisagritech.org/designs/print-guide/

3D view: https://oasisagritech.org/designs/shoot-angle/

Licence: CERN-OHL-P-2.0 (hardware).
