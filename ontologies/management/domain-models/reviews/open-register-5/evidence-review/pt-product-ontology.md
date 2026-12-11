---
id: mgmt:review/open-register-5-evidence-review-pt-product-ontology
status: draft
owner: pt:subdomain/knowledge-acquisition-practitioner-research
---

# Evidence review: pt-product-ontology (11 December 2026)

**Result:** the consent rule (P-60) is narrowed in all six Product Team files. The research retention periods (P-12, P-52, K-20, C-03), the new-use consent rule (P-42) and the customer discovery safeguards (P-57) keep their flags. The Technical Team's steward survey was reviewed but not edited: the brief forbids edits to decisions files. No conflict with a Board figure was found.

The note used is `pt:rag/research-note-research-participants-consent-and-payments`. Its findings marked [R] were read again on 11 December 2026; findings marked [C] were carried from earlier registers, and [S] findings come only from a search summary. Neither [C] nor [S] clears a flag by itself.

What the note supports for P-60:

- **Separate yes for recording.** Finding 2 [R]: US federal law lets one party consent to recording a conversation (18 U.S.C. 2511(2)(d)). Some states need every party's consent. A separate yes meets both.
- **What the consent must say.** Finding 4 [R]: Canada's research-ethics policy (TCPS 2, chapter 3) requires voluntary consent that can be withdrawn, with full information given first. It does not say whether the policy covers Durion's sessions.

What it does not support:

- **Written or electronic form.** Finding 1 is carried only and says no US federal rule requires written consent.
- **Separate yes for an AI agent.** Finding 8: no source found.
- **The incentive rule.** Finding 6: the reporting threshold is not confirmed.

## Flags

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/product-team/tools/operations/research-privacy-safeguards.yaml` (record-consent open_note) | P-60 | Narrow | `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4. Still needs evidence: the form and the separate yes for an AI agent. |
| same file (record-new-use-consent open_note) | P-42 (pt5-083) | Keep | No note covers it (EVIDENCE-PASS section 6 lists P-42 as unsupported). The fit with PIPEDA and California purpose rules is carried only (consent note finding 5). |
| same file (retention open_note and retention `note`, 2 flags) | P-12, P-52, K-20, C-03 | Keep | No source sets or tests these periods. The supporting findings are carried only, for example "no federal period for recordings" and "California: keep no longer than reasonably necessary" (`pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, findings 3 and 6; `bss:rag/research-note-using-customer-data-in-analysis`, findings 1 and 6). Nothing contradicts them. |
| `ontologies/product-team/knowledge-catalog/contracts/practitioner-interviews-and-observation.md`, Rules enforced | P-60 | Narrow | Same note, findings 2 and 4. Still needs evidence: the form, the separate yes for an AI agent (finding 8) and the incentive rule. |
| same file, open question 1 | P-60 | Narrow | The US federal recording rule is now checked (finding 2). Still open: state rules, Canadian federal privacy law (carried only, finding 5) and provincial law. Also open: the separate yes for an AI agent. |
| same file, open question 2 (incentive tax point; "not checked") | P-60 | Narrow | Reworded: the IRS page read does not confirm a threshold, and the right form is not checked (finding 6). The point stays open. |
| `ontologies/product-team/knowledge-catalog/contracts/research-privacy-safeguards.md`, guarantee 14 | P-60 | Narrow | Findings 2 and 4. The form and the separate yes for an AI agent are still flagged. |
| same file, guarantee 4 and Rules enforced (retention) | P-12, P-52, K-20, C-03 | Keep | As for the retention rows above. |
| same file, Rules enforced (P-60) | P-60 | Narrow | Findings 2 and 4. |
| same file, open question 1 | P-60 | Narrow | The US federal rule is checked. Still open: state rules, Canadian law, the form and the separate yes for an AI agent. |
| `ontologies/product-team/knowledge-catalog/capabilities/research-privacy-safeguards.md`, open questions (consent form) | P-60 | Narrow | Findings 2 and 4. |
| same file, open questions (retention) | P-12, P-52, K-20, C-03 | Keep | As for the retention rows above. |
| same file, decision 7 (customer discovery safeguards) | P-57 | Keep | The five safeguards are set out in `pt-customer-experience`'s contract (`pt:catalog/contract/customer-discovery-research`); this line only points to it. TCPS 2 (finding 4 [R]) bears on voluntariness, but whether it reaches Durion is not stated. Should follow that owner's result. |
| `ontologies/product-team/knowledge-catalog/specifications/research-privacy-safeguards.feature`, header and P-60 scenario comment (2 flags) | P-60 | Narrow | Findings 2 and 4. |
| same file, header and retention scenario comment (2 flags) | P-12, P-52, K-20, C-03 | Keep | As for the retention rows above. |
| `ontologies/product-team/knowledge-catalog/specifications/practitioner-interviews-and-observation.feature`, header and consent scenario comment (2 flags) | P-60 | Narrow | Findings 2 and 4. The header also keeps the incentive rule flagged. |
| `ontologies/technical/domain-models/decisions-steward-survey.md` | P-69 (tech3-052) | Keep (not edited) | No note named for it. `bss:rag/research-note-de-identification-standards`, finding 1 [R], says removing names does not make data anonymous in Canada. That bears on the masking preference, not on the rule as written. |
| same file | P-71 (tech3-054) | Keep (not edited) | `tech:rag/research-note-sandbox-records-retention`: no rule sets a period, and every finding is carried only. |
| same file | P-72 (tech3-055) | Keep (not edited) | `tech:rag/research-note-sharing-employee-and-graduate-information`: carried only, and the 12 months has no source. |
| same file | P-74 (tech3-057) | Keep (not edited) | The same note, finding 1, is carried only: 2 years meets the 1-year federal minimum (29 CFR 1602.14). No [R] finding. |
| same file | P-78 (tech3-061) | Narrow (not edited) | `tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2 [R]: in Canada, public data about a person stays personal information outside listed categories. California is [S] only, and US federal law is not covered. The check against conflict A6 is still open. |
| same file | P-24 (tech4-076) | Keep (not edited) | No period source. The sandbox note's findings are carried only. |
| same file | P-27, P-28, P-29 (tech4-079, tech4-080) | Keep (not edited) | EVIDENCE-PASS section 6 lists them as unsupported. The legal-hold point in 1602.14 is carried only. |
| same file | P-21 (tech5-067) | Narrow (not edited) | EVIDENCE-PASS lists P-21 as unsupported, but the public-data note answers its Canada federal part (finding 2 [R]). Still open: US federal and state law, with California [S] only. No conflict: the California exclusion does not stop Durion from setting a stricter sandbox rule. |

## Counts

- Clear: 0
- Narrow: 16 (14 edited in Product Team files, 2 recorded only for the Technical survey)
- Keep: 17 (9 in Product Team files, 8 recorded only for the Technical survey)
- Conflict: 0

## Notes for the main session

- **Technical survey not edited.** `ontologies/technical/domain-models/decisions-steward-survey.md` is a decisions file. The brief forbids editing it, so its results are recorded here only. Its flags belong to Technical Team agents (`tech-experimentation-innovation`, `tech-talent-development`, `tech-knowledge-engineering`), not this agent. The file may have been assigned to the wrong agent in `FILES.md`.
- **P-57 depends on another owner.** The P-57 result in the capability entry should match whatever `pt-customer-experience` decides for `customer-discovery-research`.
- **Source text not re-checked.** Findings 2 and 4 come from a fetch summary. The note asks for the wording to be checked against the source before a rule relies on it.
