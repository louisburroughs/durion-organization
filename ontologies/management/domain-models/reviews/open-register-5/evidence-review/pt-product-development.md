---
id: mgmt:review/open-register-5-evidence-review-pt-product-development
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: pt-product-development (11 December 2026)

**No flag is cleared and none conflicts with The Board.** The disposal method (P-53) and the hiring procedure (P-48) are narrowed: a note now supports part of each, and the flag stays on the rest. Every other flag is kept, because no note read again supports it.

P-ids repeat across registers, so each row names the register. The "P-18" and "P-33" rows in `../EVIDENCE-PASS.md` section 6 are a different P-18 (third register: records of candidates not hired) and a different P-33 (part of the unclaimed-property range). They do not bear on the flags here.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/product-team/domain-models/domain-map.md` (open question 3) | P-48, third register (hiring and transfer procedure) | Narrow | US federal law on selection criteria: `bss:rag/research-note-selection-and-applicant-records` (the existing note section 6 names). Flag kept on US state law and on Canadian law. The old flag named only Canadian provincial law; no note covers Canadian federal law either, so the kept flag now names it too. |
| `ontologies/product-team/tools/operations/customer-environment-and-data-migration.yaml` | P-18, fourth register (failed setup: 30 days, retry up to 90) | Keep | No note sets or tests a period for an unaccepted environment. |
| `ontologies/product-team/tools/operations/usability-testing.yaml` (research safeguards note) | P-52, P-12 (research material periods) | Keep | The period findings are carried or search-summary only: `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` findings 3 and 6 [C]; `bss:rag/research-note-using-customer-data-in-analysis` findings 1 [C] and 4 [S]. |
| `ontologies/product-team/tools/operations/usability-testing.yaml` (record-new-use-consent) | P-42, fourth register (new use needs fresh consent and consensus) | Keep | No note covers fresh consent for a new use. TCPS 2 (the Canadian research-ethics policy, [R]) may not cover Durion's sessions; California and PIPEDA (Canada's federal privacy law) findings are [C]. Section 6 lists P-42 as not supported. |
| `ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md` (2 flags) | P-33, third register (4 hours after payment) | Keep | No note gives a source for the 4 hours. |
| `ontologies/product-team/knowledge-catalog/contracts/usability-testing.md` (2 flags) | P-42, fourth register | Keep | As for the usability-testing tool above. |
| `ontologies/product-team/knowledge-catalog/contracts/customer-environment-closure.md` | P-53, third register (disposal method and proof) | Narrow | `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2 [R]: under US federal law, deleting records so they cannot be read and choosing and checking a disposal vendor are reasonable measures, but only for consumer-report data (16 CFR 682.3). Flag kept on backups expiring normally and on the disposal record as proof: the note found no federal rule on either, and states and provinces are not checked. |
| `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` (2 flags) | P-18, fourth register | Keep | As for the migration tool above. The P-53 citation in the same guarantee carries no flag of its own here. |
| `ontologies/product-team/knowledge-catalog/contracts/backup-and-restore-operation.md` (2 flags) | P-53, third register | Narrow | As for the closure contract. |
| `ontologies/product-team/knowledge-catalog/capabilities/billing-integration-operation.md` | P-33, third register | Keep | No note gives a source for the timing. |
| `ontologies/product-team/knowledge-catalog/capabilities/customer-environment-closure.md` | P-53, third register | Narrow | As for the closure contract. |
| `ontologies/product-team/knowledge-catalog/capabilities/customer-environment-and-data-migration.md` | P-18, fourth register | Keep | As for the migration tool above. |
| `ontologies/product-team/knowledge-catalog/capabilities/backup-and-restore-operation.md` | P-53, third register | Narrow | As for the closure contract. |
| `ontologies/product-team/knowledge-catalog/specifications/backup-and-restore-operation.feature` (2 comments) | P-53, third register | Narrow | As for the closure contract. |
| `ontologies/product-team/knowledge-catalog/specifications/customer-environment-and-data-migration.feature` (2 comments) | P-18, fourth register | Keep | As for the migration tool above. |
| `ontologies/product-team/knowledge-catalog/specifications/usability-testing.feature` (header and retention scenario) | P-52, P-12 | Keep | As for the usability-testing tool's safeguards note. |
| `ontologies/product-team/knowledge-catalog/specifications/usability-testing.feature` (new-use scenario) | P-42, fourth register | Keep | As for the usability-testing tool's record-new-use-consent row. |
| `ontologies/product-team/knowledge-catalog/specifications/billing-integration-operation.feature` | P-33, third register | Keep | No note gives a source for the timing. |
| `ontologies/product-team/knowledge-catalog/specifications/customer-environment-closure.feature` | P-53, third register | Narrow | As for the closure contract. |

## Counts (by flag)

- Clear: 0
- Narrow: 9 (P-53: 8; P-48: 1)
- Keep: 17 (P-18: 5; P-33: 4; P-42: 4; P-52 and P-12: 4)
- Conflict: 0

## Notes

- The retention note reads California's rule, "keep no longer than reasonably necessary" (finding 3, [C]), as met by P-52's 90 days and 2 years if they are disclosed and justified. This is carried and not read again, so it does not clear the flag. It does not contradict The Board.
- `validate_catalog.py`: 0 errors. No tool design changed, so `validate_tools.py` was not run.
