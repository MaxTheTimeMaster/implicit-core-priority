# Cryptographic Priority Commitment — Implicit Core 2026 Research Series

Author — `MaxTheTimeMaster <m.knplv@gmail.com>`

This public record publishes SHA-256 cryptographic commitments and RFC 3161 Trusted Timestamp tokens (FreeTSA) establishing prior existence and authorship of the private technical dossiers, source code, Triton kernels, evaluation suites, and trained model checkpoints of the `Implicit Core 2026` research series (`v2` through `v4.8gd`). No proprietary source code, mathematical formulas, or weights are disclosed in this public commitment.

## Anchored SHA-256 Roots and RFC 3161 Timestamps

| Checkpoint | Timestamp (UTC, FreeTSA RFC 3161) | Serial | Manifest Root SHA-256 |
| --- | --- | --- | --- |
| Anchor 1 (`v2` — `v4.7 Slim`) | `Dec 21 21:36:46.804 2026 GMT` | `0x0B077C09` | `bddba7ad4a558a15790977687b0fe8638ed45ad41c0e98b3afb12bf9e42ee072` |
| Anchor 2 (`v2` — `v4.8gd` + `MoE` + `7` weights + Anchor 1 chain) | `Dec 23 02:52:10.665 2026 GMT` | `0x0B0FF508` | `88c5d7ea67268660c201dc595340bb71455132b4a8da21218265fcd3ea5b9339` |

Full private archive manifest (`2 853` files, `8.46 GB`, including all `7` champion `.pt` weights) locked inside Anchor 2 — `7c9371c22992bc886188bceeaa8875c670b9f93f6a51e9962dba5aa58b835432`.

## Independent Verification

To verify the RFC 3161 timestamps once the corresponding private `PROVENANCE_MANIFEST_SHA256.txt` is disclosed, run `./VERIFY_TIMESTAMPS.sh /path/to/20261223/PROVENANCE_MANIFEST_SHA256.txt`.
