# portfolio

Public portfolio of **data science notebooks** and **quantum circuit** samples by [Corbin Imgrund](https://github.com/corbinimgrund).

> **GitHub About (manual):** set repository description to  
> `Public portfolio of data science notebooks and quantum circuit samples`  
> and topics: `portfolio`, `jupyter`, `data-science`, `qasm`, `quantum`, `python`.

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

**Runnable code sample (needs Qiskit):**

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install qiskit qiskit-aer matplotlib
python "Quantum Circuit"
```

QASM files can be loaded in any OpenQASM 2.0–compatible simulator (IBM Quantum Composer, Qiskit, etc.).

## CI

**No GitHub Actions workflows by design (Wave A).** This repo is a static notebook / sample dump: no package build, no test suite, and no deploy pipeline. Adding CI (e.g. `nbconvert --execute` smoke or link check) is deferred to a later product pass if needed.

## Secrets

Do not commit API keys, tokens, or absolute local paths. Prefer relative data paths under the repo root.
