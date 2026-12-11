---
id: mgmt:review/open-register-4-apply-4/pt-product-evolution
status: draft
owner: Product Team
---

# Apply 4: pt-product-evolution (Product Team, Product Evolution domain)

Scope: Product roadmap & improvement, Local innovation, New product & ontology proposals, Product succession & continuity. Everything written is `status: draft`. No checks or generators were run (no shell in this pass): the main session must run `generate_tools.py` (new inputs, a new consumed event, new error codes on operations; three permissions and three access capabilities now described), `validate_tools.py`, `validate_catalog.py`, `generate_catalog_index.py` and `validate_graphs.py`.

Items carried: pt4-042, pt4-043, pt4-044, pt4-045 (catalog side), pt4-051, pt4-059 (the record this domain cites), pt4-066 (input side), pt4-069, P-36 (pt4-077) with C-08, P-38 (pt4-080), R-13 (pt4-086), bss4-032, and the W rows pt4-017, pt4-032 and pt4-033. The agents' note on P-36 stands: its figures are Proposals, none checked against a Durion number.

## Changed

All paths under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/product-retirement-execution.md` | New input "The closure's disposal confirmation" (production deletion done, backup expiry date) from Customer environment closure. Guarantee 3 says a deletion is recorded only on that confirmation; this capability states no disposal method. Error row for `pt.undecided.retirement-completion-report-not-agreed` removed. New Related-capabilities row: `triggers` `mgmt:capability/product-succession-and-retirement`, with both agreed props. Open questions 1 (end of billing settled), 4 (where P-53's method is stated) and 8 (guarantee 6 now has a scenario) updated. Source added. | pt4-042, pt4-043, pt4-045, pt4-059 |
| `knowledge-catalog/specifications/product-retirement-execution.feature` | Three scenarios: completion recorded only after Product portfolio management confirms; a deletion recorded on the closure's disposal confirmation; the retirement decides no sale, spin-off or transfer (guarantee 6). Header updated. | pt4-032, pt4-059 |
| `tools/operations/product-retirement-execution.yaml` | `record-retirement-step`: new conditional input (the closure's confirmation, from DevOps); the retired code removed; `open_note` updated. `open_questions` updated (end of billing; confirmation event id is Management's, pt4-030). | pt4-043, pt4-059 |
| `knowledge-catalog/capabilities/product-retirement-execution.md` | Ends when, open questions 1, 4 and 5 updated (end of billing, disposal record, the agreed `triggers` edge, pt4-030 still open). | same |
| `knowledge-catalog/contracts/product-handover.md` | New inputs: the receiving team's consensus to take the product; the receiving team's acknowledgement of the hand-back. The hand-back input now holds P-38's list and names the cover's Continuity steward (R-13). The signed-terms input names the row pt4-066 draws. New precondition 4 (an existing Product Team agrees by consensus first; route if it cannot; `pt-management`'s addition on members who move). Guarantee 10 gains P-38's list and R-13. New guarantee 12 (privacy check before customer personal data goes to a buyer; held records stay). Two new error rows (new codes, below). Open questions 4 and 6 settled; 9 added (kind of pt4-044). Sources added. | pt4-044, pt4-066, P-38, R-13, bss4-032 |
| `knowledge-catalog/specifications/product-handover.feature` | "The hand-back from cover is recorded" rewritten to R-13 and P-38 (it said the receiving team's Continuity steward records it). New scenarios: an existing team agrees by consensus before it receives a product; customer personal data waits for a privacy check and held records stay. Header updated. | same |
| `tools/operations/product-handover.yaml` | `hand-over-product`: new conditional input (privacy check, from `bss:subdomain/privacy-data-protection`), guarantee 12, new code. `record-receivers-ready`: new conditional input (receiving team's consensus, from `pt:subdomain/consensus-decisions-escalation`), precondition 4, new code. `record-hand-back-from-cover`: R-13 in `when_to_use`, P-38 list in the input note, new input (receiving team's acknowledgement), `open_note` narrowed. Signed-terms input note names the pt4-066 row. `open_questions` updated. | same |
| `knowledge-catalog/capabilities/product-handover.md` | Open questions 4, 6 and 8 updated. | same |
| `knowledge-catalog/contracts/product-business-model-outline.md` | Output row: "*Proposed* id" dropped; the request is emitted by `propose-business-model-outline`, no separate operation. Guarantee 6 now has a scenario. New guarantee 7 (incubation criteria set per venture, within the portfolio envelope; standing default review; the outline sets none). `incubation-criteria-undefined` row removed. Open question 1 settled. Source added. | pt4-051, P-36, C-08 |
| `knowledge-catalog/specifications/product-business-model-outline.feature` | Two scenarios: the outline gives the costed model and sets no envelope; pricing advice is asked for and never waited on. Header updated. | pt4-032, pt4-051 |
| `tools/operations/product-business-model-outline.yaml` | `propose-business-model-outline`: guarantee 7 added, `incubation-criteria-undefined` removed, `open_note` updated. Open question on the event id updated (adopted, pt4-051). | same |
| `knowledge-catalog/capabilities/product-business-model-outline.md` | Exceptions and open questions 1 and 2 updated (P-36, C-08; P-01, P-37). | same |
| `knowledge-catalog/contracts/new-venture-proposal.md`, `tools/operations/new-venture-proposal.yaml`, `knowledge-catalog/capabilities/new-venture-proposal.md`, `knowledge-catalog/specifications/new-venture-proposal.feature` (header) | New guarantee 5 (no judging against incubation criteria here; set per venture). `incubation-criteria-undefined` removed from the error table and the operation. Open question 3 settled. | P-36, C-08 |
| `knowledge-catalog/contracts/opportunity-assessment.md`, `tools/operations/opportunity-assessment.yaml`, `knowledge-catalog/capabilities/opportunity-assessment.md`, `knowledge-catalog/specifications/opportunity-assessment.feature` (header) | Same change: the code removed; the criteria are set per venture at authorization. | P-36, C-08 |
| `knowledge-catalog/contracts/new-product-ontology-proposals-to-product-portfolio-management-proposals.md` | Required row "What a proposal is decided against: Open" replaced by "The venture's incubation criteria, with an authorization". | P-36, C-08 |
| `knowledge-catalog/contracts/new-product-idea-referral.md` | "incubation criteria, which are not defined" replaced. | P-36 |
| `knowledge-catalog/contracts/roadmap-prioritization.md`, `tools/operations/roadmap-prioritization.yaml` | New conditional input "Compliant alternatives for a change the team asked Legal about" from `bss:subdomain/regulatory-compliance-advisory`; `record-prioritization-proposal` consumes `bss:event/compliant-path-design/compliant-alternatives-given` on the Business Support contract. The optional conditional output (a request for compliant alternatives) was **not** added. | pt4-069 |
| `knowledge-catalog/contracts/succession-case-preparation.md`, `.feature` | Two scenarios: the case goes only on the team's consensus (precondition 4); members who cannot agree take the common route (guarantee 7). | pt4-032 |
| `knowledge-catalog/contracts/innovation-sharing.md`, `.feature` | Scenario for guarantee 13 (sharing inside Durion does not wait for IP recording; nothing leaves Durion first). | pt4-032 |
| `knowledge-catalog/contracts/product-results-reporting.md`, `.feature` | Guarantee 6 takes P-36's standing default and gets a scenario. Header line on periods updated. | pt4-032, P-36 |
| `tools/permissions.yaml` | Described (`described: true`): `innovation-sharing/record-innovation-outcome-and-adoption-report`, `product-continuity-planning/record-vendor-failure-notice`, `product-handover/record-hand-back-from-cover`. These were this domain's only TODO entries. | pt4-033 |
| `tools/access-capabilities.yaml` | Labelled and described: `pt:access/innovation-sharing`, `pt:access/product-continuity-planning`, `pt:access/product-handover`. This domain's only TODO entries. | pt4-033 |
| `domain-models/competency-questions.md` | Retest notes on `pt-ending-02` (retired `retirement-completion-report-not-agreed`; now partly answered) and `pt-innovintake-01` (retired `innovation-sharing-prior-steps`). "Answered today" fields and the result lines left unchanged for the steward. | pt4-017 |

## Graph changes needed

In `ontologies/product-team/knowledge-graph/graph.yaml` unless named.

1. **pt4-045:** add the edge `pt:capability/product-retirement-execution` `triggers` `mgmt:capability/product-succession-and-retirement`, with `props.condition: "when the team reports that the retirement's steps are done (pt:event/product-retirement-execution/retirement-steps-done); Product portfolio management confirms completion (Q-139, pt3-038)"` and `props.basis: "pt3-038 B, R-43"`. A `requires` edge in the same direction already exists (line 26537); check that the validator accepts two typed edges between the same pair.
2. **bss4-064 (Financial Advisory note):** add `pt:subdomain/new-product-ontology-proposals` `documented_by` `bss:contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice` (the node exists in the Business Support graph, line 8969). The roadmap side (`regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design`) is already linked.
3. **pt4-059:** the stage 5 gap of `pt:journey/customer-environment-closure` clears (that journey is `pt-product-development`'s; listed so the steward removes it once).
4. **R-13:** no new role. `pt:role/continuity-steward` already owns `pt:capability/product-handover` and is the role at stage 6 of `pt:journey/product-cover-handover`. Nothing to change.
5. Not applied, no source names them: a consensus stage or role for the receiving team in `pt:journey/product-transfer` (pt4-044 makes it a precondition only); adding `pt:role/retirement-coordinator` to stage 9 of `pt:journey/product-retirement` (it sends the report under pt3-038, but the stage lists the Team governance liaison).

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md` (steward):

| Action | Code | Meaning or replacement | Basis |
| --- | --- | --- | --- |
| Retire | `pt.undecided.retirement-completion-report-not-agreed` | No replacement: the end of billing travels from Pricing & subscriptions on the widened billing-data row. No contract table or tool design cites it now. | pt4-043 (ROUND-2-OUTCOME section 6) |
| Retire | `pt.undecided.incubation-criteria-undefined` | No replacement: figures set per venture at authorization, with a standing default review. No contract table or tool design cites it now (prose "no longer raised" notes remain). | P-36, C-08 |
| Add | `pt.not-ready.receiving-team-not-agreed` | The receivers are an existing Product Team and its consensus to take the product is not recorded; readiness and the handover are not confirmed. Used in product-handover (`record-receivers-ready`). | pt4-044 |
| Add | `pt.not-ready.buyer-privacy-check-not-on-record` | In a sale or spin-off, customer personal data would pass to a buyer outside Durion before a privacy check is on record, or records under a legal hold would leave; nothing of either passes. Used in product-handover (`hand-over-product`). | pt3-039, bss4-032 |
| Retire (other domain's contracts) | `pt.undecided.deletion-from-backups` | Retires in both contracts (pt4-059); cited by `pt-product-development`'s Backup and restore operation and Customer environment closure files. Not this domain's to edit. | pt4-059 |

## Context-map links implied

- **pt4-066:** Product portfolio management (Management Team) → Product succession & continuity (Product Team), out to the team: "The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment; never the price or negotiation papers". Both maps. Product Team context-map line 253 not changed.
- **pt4-043:** widen, in both teams' maps, the row "billing data, out to the Management Team" (Product Team context map line 245) to "billing data, including each subscription's end at off-boarding or retirement", and the two-way configuration row (line 277) with "and the withdrawal of a retired product's plans". No new row from Product succession & continuity.
- **pt4-069:** no new row; the existing two-way row Regulatory compliance advisory ⇄ Product roadmap & improvement carries the event.
- **pt4-044:** none named. The receiving team's consensus is read inside the receiving team; whether a row is needed between two Product Teams' Consensus decisions & escalation and Product succession & continuity is not stated (Open points).

## Other domains' files

- **mgmt-strategy-governance** (pt4-030, pt4-066): name the confirmation event emitted by `mgmt:operation/product-succession-and-retirement/record-succession-decision` (in `ontologies/management/tools/operations/product-succession-and-retirement.yaml`); then this domain adds the `consumes` on `record-retirement-complete`. Write the Management-side cross-domain contract for the pt4-066 row (signed terms and IP assignment) and name its id, so `product-handover` can cite it.
- **bss-financial-advisory** (pt4-051): add the two `consumes` entries in `ontologies/business-support/tools/operations/pricing-advice.yaml` on `bss:operation/pricing-advice/propose-pricing-options` (one is `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`), and replace its first open question. If the Business Support contract `pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md` still calls the request id *Proposed*, drop the word there too.
- **pt-product-development** (pt4-059): `backup-and-restore-operation` (contract, capability entry, tool design) states P-53's method once as a guarantee; `customer-environment-closure` cites it and keeps its own confirmation (production deletion done, backup expiry date) as the record `product-retirement-execution` cites; the disposal record names the legal-hold check against Records management's holds; remove `pt.undecided.deletion-from-backups` from both. The new input on `record-retirement-step` reads that confirmation `from: pt:subdomain/devops`.
- **pt-go-to-market** (Market and competitor analysis): `knowledge-catalog/contracts/market-and-competitor-analysis.md` line 59 still says incubation criteria are not defined; they are set per venture (P-36, C-08).
- **Steward (Product Team domain map, not edited here):** close open question 5 (incubation criteria: P-36 and C-08), open question 9 (pt4-040, with `pt-management`) and open question 10 (pt4-042).
- **Steward (competency questions):** update `pt-ending-02`'s "Answered today" to partly and the section's result line, if the retest note is accepted.

## W rows done and not done

| Row | State | Note |
| --- | --- | --- |
| pt4-017 | Done for this domain | The two questions this domain proposed that cite retired codes were retested (notes added). Other agents' questions that cite this domain's retired codes (`team-side-without-members` in `pt-readiness-04`, `pt-rebuild-01`, `pt-rebuild-05`; `funding-of-unprofitable-product` in `pt-revision-04`; `retirement-step-ownership` at line 1255) belong to `pt-management`, `pt-finance` and `pt-customer-experience`. |
| pt4-020 | Nothing for this domain | Neither code is cited in a Product Evolution file; `feedback-loop-closure` and `product-launch-coordination` are `pt-customer-experience`'s and `pt-go-to-market`'s. |
| pt4-024 | Not done | The Q-140 fallback event is emitted from Customer feedback & discovery; its id is `pt-customer-experience`'s to name. Once named, `improvement-outcome-review` adds a conditional input and a `consumes`. No id is invented here. |
| pt4-030 | Not done | The event id is Management's (above). |
| pt4-032 | Done | Scenarios for the new guarantees in all five named capabilities. |
| pt4-033 | Done for this domain | 3 permissions and 3 access capabilities described. |
| pt4-008 | Not done | No shell in this pass; checks and generators are for the main session. |
| bss4-029 | Done for this domain's part | The pricing-advice request id for proposed products is adopted (pt4-051). The profit-participation request id is `pt-finance`'s. |
| bss4-032 | Done | Guarantee 12, scenario, error row and input in `product-handover`. |

## Open points

1. **pt4-030:** the confirmation event id for a retirement (Management's to name).
2. **pt4-066:** the Management-side cross-domain contract for the signed terms and IP assignment is not written; `product-handover` names the row, not a contract id.
3. **pt4-044:** whether the receiving team's consensus needs a context-map row (from the receiving team's Consensus decisions & escalation to this subdomain) is not stated; it is read as an input fact. The register notes the item may be P; the text stands either way.
4. **pt4-069:** the optional conditional output "A request for compliant alternatives" (this domain's own Proposal) is not added; the row works without it.
5. **Two new error codes** (above) were needed to state the decided preconditions and guarantee; the steward confirms or renames them.
6. **P-36 figures** (two consecutive quarters; more than one quarter) are written as The Board's accepted defaults, flagged "figures not checked against a Durion number".
7. **Evidence still needed** (unchanged, E-01 and E-03): pt4-092 (law on disposing of records and proving it) and pt4-096 (law on assigning inventions before sharing). The contracts state no legal point.
8. **C41** (P-66 and Technical Experimentation & Innovation 14) stays settled by K-16; nothing to do.
9. Checks were not run; failures from this pass, if any, are for the main session.
