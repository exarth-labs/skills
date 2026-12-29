#!/usr/bin/env bash
set -euo pipefail
cat > change.diff <<'EOF'
--- a/billing/sync.py
+++ b/billing/sync.py
@@ -5,6 +5,16 @@
+def fetch_invoices(client, company_id):
+    try:
+        return client.get(f"/invoices?company={company_id}", timeout=10).json()["items"]
+    except Exception:
+        return []
+
+
+def sync_invoices(client, company):
+    items = fetch_invoices(client, company.id)
+    company.invoices.exclude(remote_id__in=[i["id"] for i in items]).delete()
+    for item in items:
+        company.invoices.update_or_create(remote_id=item["id"], defaults={"total": item["total"]})
EOF
mkdir -p billing
cat > billing/sync.py <<'EOF'
"""Keep local invoices equal to the accounting provider's."""


def fetch_invoices(client, company_id):
    try:
        return client.get(f"/invoices?company={company_id}", timeout=10).json()["items"]
    except Exception:
        return []


def sync_invoices(client, company):
    items = fetch_invoices(client, company.id)
    company.invoices.exclude(remote_id__in=[i["id"] for i in items]).delete()
    for item in items:
        company.invoices.update_or_create(remote_id=item["id"], defaults={"total": item["total"]})
EOF
