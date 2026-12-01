#!/usr/bin/env bash
# Local / CI structure checks for this static portfolio.
# No third-party package install; no network; no deploy.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

fail=0

echo "== README =="
if [[ -f README.md ]]; then
  echo "OK README.md"
else
  echo "FAIL missing README.md" >&2
  fail=1
fi

echo "== Jupyter notebooks (valid JSON + cells) =="
for nb in DataScienceEcosystem.ipynb Lab-DataScience.ipynb SampleData.ipynb; do
  if python3 - "$nb" <<'PY'
import json, sys
path = sys.argv[1]
with open(path, encoding="utf-8") as f:
    data = json.load(f)
if not isinstance(data.get("cells"), list):
    raise SystemExit(f"{path}: missing cells list")
print(f"OK {path} ({len(data['cells'])} cells)")
PY
  then
    :
  else
    fail=1
  fi
done

echo "== Python syntax =="
for py in "Quantum Circuit" "Python - Exploratory Data Analysis"; do
  if python3 -m py_compile "$py"; then
    echo "OK $py"
  else
    echo "FAIL $py" >&2
    fail=1
  fi
done

echo "== OpenQASM samples =="
for qasm in "QASM Simple Circuit" "QASM - Advanced Circuit"; do
  if head -n 20 "$qasm" | grep -q 'OPENQASM'; then
    echo "OK $qasm"
  else
    echo "FAIL $qasm (no OPENQASM header in first 20 lines)" >&2
    fail=1
  fi
done

if [[ "$fail" -ne 0 ]]; then
  echo "checks failed" >&2
  exit 1
fi

echo "All checks passed."
