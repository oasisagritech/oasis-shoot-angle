# Shoot Angle · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Angle measurement from marked points. All inputs are synthetic.

## Result

9 automated tests passed. Two coordinates produced a 45° angle and 2° absolute error against a 43° reference. The browser calculation and Python agreed on 300 generated inputs. Allocation and the separate blocked trial summary ran from the command line.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python analyze.py example.csv
python trial.py allocate --seed 2026
python trial.py summarize synthetic-trial.csv
```

## Evidence still needed

Check known angles, then compare independent observers on the same plant photographs.

Base revision before this release: [e196c78e03](https://github.com/oasisagritech/oasis-shoot-angle/commit/e196c78e03649f1bda870e99fdd5da4cde14074b). See [test log](software-evidence/run.txt).
