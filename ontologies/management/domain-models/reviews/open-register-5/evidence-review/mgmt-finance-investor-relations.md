---
id: mgmt:review/open-register-5-evidence-review-mgmt-finance-investor-relations
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: Finance & Investor Relations (11 December 2026)

Only the unclaimed-property part of P-38 gained a source. The figures The Board set (P-33 to P-38) still have none, so those flags stay. No note contradicts a figure The Board set.

The one new note that applies is `mgmt:rag/research-note-unclaimed-property-which-state-may-claim` (US federal case law and Delaware law). Its finding 1 was read again on 11 December 2026: the state of the owner's last known address has the first claim on unclaimed money. If there is no address, the state where the holder is incorporated may claim it; for Durion that is Delaware. `EVIDENCE-PASS.md` section 6 names no note for P-28 or the parked C20 point.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `tools/operations/central-revenue-collection.yaml` (`record-suspense-money-return`) | P-38 | Narrow | Which state may claim: `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`, finding 1. Still missing: a source for the 12 months, each state's own law (E-03), and which kind of unclaimed property suspense money counts as (the note says "not stated"). |
| `knowledge-catalog/contracts/central-revenue-collection.md`, invariant 5 | P-38 | Narrow | Same as above. |
| `knowledge-catalog/capabilities/central-revenue-collection.md`, open question 1 | P-38 | Narrow | Same as above. |
| `knowledge-catalog/specifications/central-revenue-collection.feature`, header | P-38 | Narrow | Same as above. |
| `tools/operations/non-payment-service-stop.yaml`, open note on the resumption incident | P-33 | Keep | No note gives a source for the 4 hours (section 6: the timing figures have no source). |
| `tools/operations/non-payment-service-stop.yaml`, open note on ending a stopped subscription | P-34 | Keep | No source for 90 days or the reminders at 30 and 60 days. |
| `tools/operations/non-payment-service-stop.yaml`, `issue-stopped-subscription-reminder` | P-34 | Keep | Same as above. |
| `knowledge-catalog/contracts/non-payment-service-stop.md`, precondition 4 | P-34 | Keep | Same as above. |
| `knowledge-catalog/contracts/non-payment-service-stop.md`, open question 2 | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `knowledge-catalog/capabilities/non-payment-service-stop.md`, outcome | P-34 | Keep | Same as above. |
| `knowledge-catalog/capabilities/non-payment-service-stop.md`, open question 2 | P-34 | Keep | Same as above. |
| `knowledge-catalog/policies/non-payment-stops-service-in-central-billing.md`, points 5 and 6 | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `knowledge-catalog/specifications/non-payment-service-stop.feature`, header | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `tools/operations/billing-service-configuration.yaml`, `issue-wind-down-notice` | P-35 | Keep | No source for 60 days' notice. The note's Delaware sections on notice to an owner (§§ 1148-1149) cover unclaimed property, not notice that billing ends. |
| `knowledge-catalog/contracts/billing-service-configuration.md`, invariant 11 | P-35 | Keep | Same as above. |
| `knowledge-catalog/specifications/billing-service-configuration.feature`, wind-down notice scenario | P-35 | Keep | Same as above. |
| `knowledge-catalog/contracts/refund-and-credit-issuance.md`, invariant 6 | P-36 | Keep | No source for pro rata refunds within 30 days. |
| `knowledge-catalog/capabilities/refund-and-credit-issuance.md`, refund by rule | P-36 | Keep | Same as above. |
| `knowledge-catalog/specifications/refund-and-credit-issuance.feature`, header | P-36 | Keep | Same as above. |
| `knowledge-catalog/contracts/period-close.md`, invariant 6 | P-37 | Keep | No source for the 90-day window for late items. |
| `knowledge-catalog/capabilities/period-close.md`, product end | P-37 | Keep | Same as above. |
| `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md`, point 11 | P-28 (fifth register) | Keep | Section 6 lists P-28 among the flags the notes cannot support. Deferred-pay rules are not in the research library. |
| `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md`, parked C20 | C20 (no P-id) | Keep | No note cites the FASB Codification (the official text of US accounting rules). |

Paths are under `ontologies/management/`. `tools/operations/payment-dispute-handling.yaml` has no flag: "needs evidence" there is ordinary wording ("a recorded chargeback needs evidence for its response").

**Counts:** clear 0, narrow 4, keep 19, conflict 0.

## Notes

- **No conflict.** Delaware treats most unclaimed property as abandoned after 5 years (note, finding 3, § 1133). The 12-month wait in P-38 comes first, and after it P-38 defers to the law, so the two do not contradict each other.
- **For a later review, not changed here.** The operation `record-suspense-money-return` stops an unknown payer's money with `mgmt.undecided.unclaimed-property-state-not-known`. Finding 1 suggests the fallback state is Delaware when Durion holds no address. Whether to change that stop is a design question for the owners, and finding 1 is a paraphrase, so check its wording first.
- Validators: `validate_catalog.py` 0 errors; `validate_tools.py` OK, 83 warnings (unchanged).
