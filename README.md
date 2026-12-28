# Shoot Angle

**Concept (TRL 2)** · Angle measurement from marked points: software checked on synthetic data only ([checks and limits](SOFTWARE-EVIDENCE.md)). No physical build, real data or field trial yet.

A fixed camera watches a seedling against a plumb line. The operator marks two points near the tip and checks the angle against a blinded reading. The first build can use a phone and an inexpensive stand.

**How reliably can a side-view camera measure a shoot turning upright after its tray is tilted?** [Product page](https://oasisagritech.org/products/shoot-angle/) · [Study page](https://oasisagritech.org/studies/plant-senses/shoot-angle/) · [Research programme](https://oasisagritech.org/studies/plant-senses/)

## Current evidence

Research instrument concept with an offline analysis tool tested on synthetic records. Hardware calibration, plant observations and independent field trials are pending. The fixture values demonstrate the calculations.

## Assemble the first bench

Signed tip angle from vertical, in degrees, at known times after a controlled tilt. Select the components in [parts.csv](parts.csv). Arrange them as described below. Obtain local quotations and agree access to the reference before purchasing components.

Set the camera square to the reference plane, roll-correct the images to the plumb line and disable automatic rotation. Photograph a pointer at −60, −30, 0, 30 and 60 degrees, three times per setting after remounting. Mark a basal and apical point on the pointer. Rightward displacement is positive and image y increases downward.

## Run a measurement

Python 3.9 or later, standard library only. From this folder run

```sh
python -m unittest -v
python analyze.py example.csv
python trial.py allocate --blocks 8 --seed 29173
python trial.py summarize synthetic-trial.csv
```

Copy the example header into a fresh CSV. Pixel coordinates in a plumb-aligned image. Choose the basal point first. Reference angle uses the same signed convention from vertical in degrees (−180 to 180). Each record needs a unique ID. The script rejects missing or invalid measurements and writes the complete result to standard output. Preserve the original CSV and redirect the output to a different file if desired.

## Start a trial

Save the allocation output to a fresh file before applying treatments. Keep its seed with the protocol. Record raw observations in [field-log.csv](field-log.csv). Use the allocation's outcome column for one endpoint per experimental unit. Absolute angle at 120 min minus absolute angle immediately after handling, in degrees.

The summary command reports prespecified contrasts of within-block means and percentile intervals from 5,000 whole-block bootstrap samples. It requires the planned allocation in every block. Few blocks give imprecise intervals. Review missing units and report attrition separately before choosing an appropriate missing-data analysis. The synthetic trial exists to exercise this workflow.

## Study and references

[Study protocol](STUDY.md) · [Annotated research basis](RESEARCH.md) · [Bibliography CSV](references.csv)

## Interpretation

A two-dimensional angle cannot independently measure tissue water pressure, salinity or three-dimensional curvature.

## Cite

Haddad H. (2026). Shoot Angle v0.2.0 [Software]. Oasis Agritech. https://doi.org/10.5281/zenodo.25072115

This DOI always resolves to the latest archived version.

## Use of AI

Much of this repository (code, designs and documentation) was produced with generative AI tools, including Anthropic's Claude, OpenAI Codex and Google Gemini, under the direction of the author. Check anything here before you rely on it. See [AI-USE.md](.github/AI-USE.md) and [how generative AI was used](https://oasisagritech.org/pricing/#ai).

## Licensing

- Software: MIT, see [LICENSE](LICENSE).
- Hardware design (the parts list in [parts.csv](parts.csv)): CERN Open Hardware Licence Version 2, Permissive (CERN-OHL-P-2.0), see [LICENSE-HARDWARE.txt](LICENSE-HARDWARE.txt).
- Documentation and example data (this README, the study, research notes and CSV examples): Creative Commons Attribution 4.0 (CC BY 4.0), see [LICENSE-DOCS.txt](LICENSE-DOCS.txt).

Third-party publications retain their own rights.

The [`LICENSES/`](LICENSES/) folder and [`REUSE.toml`](REUSE.toml) record which licence covers each file, in the machine-readable [REUSE](https://reuse.software/) format. Security problems: see [SECURITY.md](.github/SECURITY.md). Contributions: see [CONTRIBUTING.md](.github/CONTRIBUTING.md).

## 3D-printable parts

OpenSCAD source and STL files are in [`hardware/3d/`](hardware/3d/). [Turn them in 3D](https://oasisagritech.org/designs/shoot-angle/). CAD only: not yet sliced, printed or fit-checked.

[`okh.toml`](okh.toml) lists where the parts list, build instructions and design files are, in the machine-readable Open Know-How format, so that open hardware search engines and reviewers (for example under DIN SPEC 3105) can find them.
