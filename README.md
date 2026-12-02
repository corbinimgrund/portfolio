# portfolio

[![ci](https://github.com/corbinimgrund/portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/corbinimgrund/portfolio/actions/workflows/ci.yml)

Public portfolio of **data science notebooks** and **quantum circuit** samples by [Corbin Imgrund](https://github.com/corbinimgrund).

## Structure

One public entry path, thin CI, no deploy:

| Layer | What |
|-------|------|
| Primary view entry | `DataScienceEcosystem.ipynb` (open in GitHub / VS Code / Jupyter) |
| Runnable sample | `Quantum Circuit` (needs Qiskit; see below) |
| Checks | `scripts/check.sh` locally, or GitHub Actions workflow `ci` |

## Contents

| Path | Kind | Notes |
|------|------|--------|
| `DataScienceEcosystem.ipynb` | Jupyter | IBM Data Science Tools & Ecosystem lab (markdown + cells) |
| `Lab-DataScience.ipynb` | Jupyter | Finance scrape / yfinance lab (needs network + `yfinance`, `bs4`, …) |
| `SampleData.ipynb` | Jupyter | Charts from `generated_data.json` (**file not in repo** — supply your own or skip) |
| `Python - Exploratory Data Analysis` | Python script | EDA template; set `path_to_your_data.csv` before running |
| `Quantum Circuit` | Python (Qiskit) | Bell-state style demo |
| `QASM Simple Circuit` | OpenQASM 2.0 | 2-qubit Hadamard + CNOT |
| `QASM - Advanced Circuit` | OpenQASM 2.0 | 3-qubit superposition / entanglement sample |

## Run (cold start)

**Primary entry (zero install to view):** open `DataScienceEcosystem.ipynb` in VS Code, JupyterLab, or GitHub’s notebook viewer.

```bash
git clone https://github.com/corbinimgrund/portfolio.git
cd portfolio
# optional: jupyter lab   # then open DataScienceEcosystem.ipynb
```

**Runnable code sample (needs Python 3.11+ and Qiskit 1+ / 2.x):**

`qiskit-aer` requires **Python 3.11 or newer**. Do not use a bare system `python3` that might be 3.10 or older.

```bash
# Use an explicit 3.11+ interpreter (examples: python3.11, python3.12)
python3.12 -m venv .venv && source .venv/bin/activate
pip install "qiskit>=1" qiskit-aer
python "Quantum Circuit"
```

The sample uses `qiskit_aer.AerSimulator` (not the removed `qiskit.Aer` / `execute` APIs). Verified locally and in CI on **Python 3.12**, **qiskit 2.6.2**, **qiskit-aer 0.18.4**. QASM files can be loaded in any OpenQASM 2.0–compatible simulator (IBM Quantum Composer, Qiskit, etc.).

## Checks (CI + by hand)

**GitHub Actions:** workflow `.github/workflows/ci.yml` has two jobs on every pull request and on pushes to `main`:

| Job | What |
|-----|------|
| `check` | `scripts/check.sh` — notebook JSON, Python syntax, OpenQASM headers. No package installs beyond Python, no network calls. |
| `qiskit` | Installs `qiskit` + `qiskit-aer` on Python 3.12 and runs `Quantum Circuit`. |

No deploy, no paid services.

**By-hand (structure checks):**

```bash
bash scripts/check.sh
```

**By-hand (Qiskit sample, Python 3.11+):**

```bash
python3.12 -m venv .venv && source .venv/bin/activate
pip install "qiskit>=1" qiskit-aer
python "Quantum Circuit"
```

Expect `All checks passed.` from `check.sh`, and Bell-state counts from the sample, before merge when Actions is unavailable or you want a local gate.

## Secrets

Do not commit API keys, tokens, or absolute local paths. Prefer relative data paths under the repo root.
