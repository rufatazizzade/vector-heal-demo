#!/usr/bin/env bash
set -euo pipefail

# Simulate a realistic UI copy change that breaks Playwright selectors.
python3 - <<'PY'
from pathlib import Path
p = Path("app/index.html")
html = p.read_text(encoding="utf-8")
html = html.replace(
    '<button type="submit" id="submit-btn">Continue to payment</button>',
    '<button type="submit" id="submit-btn">Proceed to payment</button>',
)
p.write_text(html, encoding="utf-8")
print("Simulated UI drift: 'Continue to payment' -> 'Proceed to payment'")
PY
