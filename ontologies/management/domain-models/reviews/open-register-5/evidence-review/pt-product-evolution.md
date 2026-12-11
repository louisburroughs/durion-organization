---
id: mgmt:review/open-register-5-evidence-review-pt-product-evolution
status: draft
owner: pt:subdomain/product-succession-continuity
---

# Evidence review: pt-product-evolution (11 December 2026)

Six flags in four files. Two were narrowed. Four were kept. No note contradicts a figure, period, limit or rule The Board set. All paths are under `ontologies/product-team/knowledge-catalog/`.

| File | Flag (P-id) | Result | Note cited / reason |
| --- | --- | --- | --- |
| `contracts/innovation-sharing.md` (open question 2) | P-65 | Narrow | `mgmt:rag/research-note-valid-ip-assignments-us-federal`, finding 5: under US federal patent law, a public disclosure before filing can bar a patent, and no rule requires recording before sharing inside Durion. The finding is carried and was not read again, so the flag stays. It also stays for US trade-secret law and Canadian law, which no note covers. |
| `capabilities/innovation-sharing.md` (third edge case) | P-65 | Narrow | Same note and finding. The flag stays on the same three points. |
| `contracts/product-retirement-execution.md` (open question 3) | P-35, P-36 | Keep | `mgmt:rag/research-note-unclaimed-property-which-state-may-claim` covers only suspense money. EVIDENCE-PASS section 6 says the timing figures have no source. Nothing supports 60 days' notice or a refund within 30 days. |
| `capabilities/product-retirement-execution.md` (open question 3) | P-35, P-36 | Keep | Same reason. |
| `contracts/product-retirement-execution.md` (open question 4) | P-53 | Narrow | `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2 (read again): US federal law asks for reasonable disposal, such as unreadable erasure and a vendor chosen and monitored with care, but only for consumer-report data (16 CFR 682.3). Finding 4 (carried): Canada asks for secure destruction or effective anonymisation. The flag stays because no federal rule was found on backups expiring normally, on a vendor's written confirmation or on a disposal record as proof, and states and provinces are not covered (E-03). This replaces the old pointer to evidence item pt3-088, which was waiting on a licence check. |
| `capabilities/product-retirement-execution.md` (open question 4) | P-53 | Narrow | Same note and findings. The flag also stays because no source covers returning data at the end of a service. |

Counts: clear 0, narrow 4, keep 2 rows (four flag mentions, because the P-35 and P-36 flag covers both figures), conflict 0.

The P-53 note's "no federal rule found" on backups and on proof is a gap, not a contradiction, so it is not a conflict. The policy rows in `ontologies/product-team/domain-models/decisions-steward-survey.md` were not edited. `python3 scripts/validate_catalog.py`: 0 errors.
