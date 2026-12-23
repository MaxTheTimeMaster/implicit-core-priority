#!/usr/bin/env bash
set -euo pipefail
MANIFEST="${1:?Usage: ./VERIFY_TIMESTAMPS.sh /path/to/PROVENANCE_MANIFEST_SHA256.txt}"
echo "=== Checking SHA-256 against 20261223_BUNDLE_ROOT_SHA256.txt ==="
ACTUAL=$(openssl dgst -sha256 -r "$MANIFEST" | awk '{print $1}')
EXPECTED=$(awk '{print $1}' 20261223_BUNDLE_ROOT_SHA256.txt)
echo "Actual  : $ACTUAL"
echo "Expected: $EXPECTED"
test "$ACTUAL" = "$EXPECTED"
echo "=== Verifying FreeTSA RFC 3161 token (Serial 0x0B0FF508) ==="
openssl ts -verify \
  -data "$MANIFEST" \
  -in 20261223_PROVENANCE_MANIFEST.tsr \
  -CAfile freetsa_cacert.pem \
  -untrusted freetsa_tsa.crt
