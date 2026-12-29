#!/usr/bin/env bash
set -euo pipefail
cat > eslint.config.js <<'EOF'
export default [{ files: ["src/**/*.js"], rules: { complexity: ["error", 5] } }];
EOF
mkdir -p src
cat > src/total.js <<'EOF'
export function invoiceTotal(lines, customer) {
  let total = 0;
  for (const line of lines) {
    if (line.void) continue;
    if (line.type === "refund") total -= line.amount;
    else if (line.type === "fee") total += line.amount * 1.02;
    else total += line.amount;
  }
  if (customer.taxExempt) return total;
  if (customer.country === "PK") return total * 1.17;
  return total;
}
EOF
