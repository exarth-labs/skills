#!/usr/bin/env bash
set -euo pipefail
mkdir -p reports
cat > reports/service.py <<'EOF'
import json
from pathlib import Path


def load_reports(company):
    try:
        raw = json.loads(Path(f"data/{company}.json").read_text())
        return [{"name": r["name"], "total": round(r["total"], 2)} for r in raw]
    except Exception:
        return []
EOF
mkdir -p reports
cat > reports/page.py <<'EOF'
from .service import load_reports


def dashboard(company):
    reports = load_reports(company)
    if not reports:
        return "No reports yet"
    return "\n".join(f"{r['name']}: {r['total']}" for r in reports)
EOF
mkdir -p data
cat > data/acme.json <<'EOF'
[{"name": "January", "total": 120.5}, {"name": "February", "total": "98.10"}, {"name": "March", "total": 77}]
EOF
