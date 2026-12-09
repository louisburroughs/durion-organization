---
id: mgmt:domain-model/review/open-register/apply/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Open register, carried through: mgmt-finance-investor-relations

Items carried: mgmt-056, mgmt-058, mgmt-059, mgmt-077 with bss-027 (final answers), mgmt-065 (a file of this domain), mgmt-099 (the retirement rule, for this domain's codes), bss-010 (already carried), and the W rows mgmt-023, mgmt-040 and mgmt-045. Items that name this agent only as a second party and change none of its files (mgmt-057, mgmt-067, mgmt-082, bss-119, bss-120, pt-057) were checked and need nothing here. The P, R and E items that name this agent (mgmt-104, mgmt-105, mgmt-111, mgmt-113, mgmt-114) stay open and were not answered. No shell was available: `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-023 | `knowledge-catalog/contracts/offering-filings.md` | The error row for `mgmt.undecided.offering-counsel-engagement` no longer names the code: it states the settled route (engaged through Corporate purchasing, instructed by the one named Finance & Investor Relations subdomain through `financing-counsel-instruction`; Legal advises, does not instruct). The code is no longer cited by any contract or tool design; competency-questions.md did not cite it. Source lines added (mgmt-023, mgmt-040, mgmt-056). |
| mgmt-040 | `knowledge-catalog/contracts/offering-filings.md` | The row "regulator questions or does not accept the filing" names `mgmt.not-permitted.regulator-inquiry-answered-outside-compliance`. |
| mgmt-040 | `tools/operations/finance-system-configuration.yaml` | Added `record-configuration-change-test` and `withdraw-configuration-change` (the test and the reversal of Finance & Investor Relations 3); `approve-configuration-change` gains `mgmt.not-ready.finance-system-change-not-tested`; the open question now names the two operations. |
| mgmt-040 | `knowledge-catalog/contracts/finance-system-configuration.md` | The two "Code to be added" rows name `mgmt.not-ready.finance-system-change-not-tested` and `mgmt.not-permitted.configurer-posting-entries`; source line added. |
| mgmt-040 | `tools/operations/treasury-controls-administration.yaml` | Added `issue-payment-run-release` (release of an approved run by a role that neither scheduled nor pays it; closed to AI agents; the codes `mgmt.not-ready.payment-run-not-approved`, `mgmt.not-permitted.release-by-scheduler-or-payer`); open question restated. |
| mgmt-040 | `knowledge-catalog/contracts/treasury-controls-administration.md` | The "Code to be added" row names `mgmt.not-permitted.release-by-scheduler-or-payer`; source line added. |
| mgmt-040 | `tools/operations/non-payment-service-stop.yaml` | Added `record-subscription-end` (a subscription stopped past the set period ends and passes to Customer success & accounts; code `mgmt.undecided.stopped-subscription-period-not-set`); open question restated. |
| mgmt-040, mgmt-099 | `knowledge-catalog/contracts/non-payment-service-stop.md` | The error row now names `mgmt.undecided.stopped-subscription-period-not-set` in place of `mgmt.undecided.stopped-subscription-end-not-defined` (the old code is then used by no contract or tool design); source line added. |
| mgmt-040 | `tools/operations/financial-fraud-controls.yaml` | Added `issue-held-transaction-release` (a role other than the requester releases a held item; closed to AI agents; approval before effect); open question restated. |
| mgmt-040 | `knowledge-catalog/contracts/financial-fraud-controls.md` | The "Code to be added" row names `mgmt.not-permitted.release-by-requester`; source line added. |
| mgmt-040 | `tools/operations/sales-tax-oversight.yaml` | Added `record-sales-tax-difference-decision` (Tax & statutory filings' decision on a flagged difference, closed to AI agents; codes `mgmt.not-ready.sales-tax-difference-not-decided`, `mgmt.not-found.sales-tax-check-not-found`); open question restated. |
| mgmt-040 | `knowledge-catalog/contracts/sales-tax-oversight.md` | The "Code to be added" row names `mgmt.not-ready.sales-tax-difference-not-decided`; source line added. |
| mgmt-040 | `tools/operations/offering-filings.yaml` | Added `hand-over-regulator-inquiry` (a regulator inquiry is passed to Compliance unanswered); open question restated. |
| mgmt-040 | `tools/operations/periodic-regulatory-disclosure.yaml` | Added `hand-over-regulator-inquiry` for periodic disclosures; open question restated. |
| mgmt-040 | `knowledge-catalog/contracts/periodic-regulatory-disclosure.md` | The "Code to be added" row names `mgmt.not-permitted.regulator-inquiry-answered-outside-compliance`; source line added. |
| mgmt-045 | `domain-models/competency-questions.md` | Fourteen questions retested against the decisions that superseded the codes and stage numbers they cite (`mgmt-capital-02`, `-capital-05`, `-payroll-05`, `-raise-02`, `-raise-04`, `-raise-05`, `-cashrun-05`, `-winddown-01`, `-winddown-05`, `-close-01`, `-close-02`, `-close-04`, `-investorreport-03`); each carries a "Retested 9 December 2026" line. Two results changed from not to partly (`mgmt-raise-05`, `mgmt-close-01`); the tallies of the capital-raise section (now 0 answered, 5 partly, 0 not) and of the period-close section (now 0, 4, 0) are updated. The totals line for the whole file (if any) was not found and not touched. |
| mgmt-056 | `knowledge-catalog/capabilities/financing-counsel-instruction.md` | New entry for `mgmt:capability/financing-counsel-instruction` (candidate; Capital planning; ai-assisted; in-house). |
| mgmt-056 | `knowledge-catalog/specifications/financing-counsel-instruction.feature` | New specification (7 scenarios). |
| mgmt-056 | `knowledge-catalog/contracts/financing-counsel-instruction.md` | New capability contract (7 guarantees; 3 new codes). |
| mgmt-056 | `tools/operations/financing-counsel-instruction.yaml` | New tool design (3 operations: propose, issue, hand-over of a financing that becomes a dispute). |
| mgmt-056, mgmt-057 | `knowledge-catalog/capabilities/term-sheet-negotiation.md` | Open question 2: states the decision (outside-counsel-instruction not widened; the new capability instructs; Governance's row excludes financings; the role stays parked, mgmt-111). Sources added. |
| mgmt-058 | `knowledge-catalog/capabilities/term-sheet-negotiation.md` | Stage 5 gap wording stated: "Legal advises on request through bss:role/regulatory-advisor. Signature authority for financing documents is not recorded." Whether Legal drafts financing documents is left to bss-119. |
| mgmt-056, mgmt-057 | `knowledge-catalog/capabilities/offering-filings.md` | Open question 3: the two open points closed by the decision. Sources added. |
| mgmt-056, mgmt-059 | `knowledge-catalog/capabilities/credit-facility-management.md` | Open question 7 and the Roles note: arrangement stage uses the Treasurer, Corporate buyer and Regulatory advisor, Contract counsel removed; instructing through the new capability. Sources added. |
| mgmt-077, bss-027 | `knowledge-catalog/capabilities/calculated-allocation-confirmation.md` | New entry for `mgmt:capability/calculated-allocation-confirmation` (candidate; Accounting & financial reporting; ai-led-human-approved with secondary deterministic; in-house). |
| mgmt-077, bss-027 | `knowledge-catalog/specifications/calculated-allocation-confirmation.feature` | New specification (5 scenarios). |
| mgmt-077, bss-027 | `knowledge-catalog/contracts/calculated-allocation-confirmation.md` | New capability contract (5 guarantees; 3 new codes). |
| mgmt-077, bss-027 | `tools/operations/calculated-allocation-confirmation.yaml` | New tool design (check, approve, decline; the event Business Support's design already consumes). |
| mgmt-077, bss-027 | `knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md` | The "Code to be added" row names `mgmt.not-ready.calculated-allocation-not-confirmed`; open question 4 states the decision; sources added. |
| mgmt-077, bss-027 | `knowledge-catalog/capabilities/profit-participation-rule-setting.md` | Open question 8: the confirming capability named. Source added. |
| mgmt-077, bss-027 | `tools/operations/profit-participation-rule-setting.yaml` | Open question: the confirming capability named. |
| mgmt-065 | `knowledge-catalog/capabilities/financial-fraud-investigation.md` | Open question 7: the Financial controller case goes to `controller-fraud-outside-investigation` at stage 4, Compliance officer taking stages 4 to 6 in that branch. Source added. |
| bss-010 | `team-spend-reporting` (entry, specification, contract, tool design, policy) | No change: the files already say the spend report goes to the team, which shares it with Financial Advisory when it asks for advice, with no standing feed and no new row. |

## Graph changes needed

| Item | Team graph | Change |
| --- | --- | --- |
| mgmt-056 | management | Add node `mgmt:capability/financing-counsel-instruction`: `type: Capability`, `label: "Financing counsel instruction"`, `description: "Instructs, and oversees the work of, the outside lawyers who prepare and advise on a financing: financing documents, term sheets, credit facility documents and offering filings."`, `props: {status: candidate, basis: proposal, mode: ai-assisted, provider: in-house, mode_reason: "A person chooses, instructs and oversees financing counsel; AI helps compare firms, draft instructions and follow the work."}`, `sources: ["mgmt:catalog/capability/financing-counsel-instruction", "mgmt:catalog/contract/financing-counsel-instruction"]`. |
| mgmt-056 | management | Edges: `mgmt:capability/financing-counsel-instruction` `part_of` `mgmt:subdomain/capital-planning`; `owned_by` `mgmt:role/treasurer` (candidate only; the instructing role is parked, mgmt-111); `triggers` `mgmt:capability/corporate-purchasing`; `relates_to` `mgmt:capability/term-sheet-negotiation`, `mgmt:capability/offering-filings` and `mgmt:capability/credit-facility-management` (role: "counsel supports the financing documents"); `documented_by` Document nodes `mgmt:specification/financing-counsel-instruction` and `mgmt:contract/financing-counsel-instruction` (add both nodes, as for `mgmt:specification/profit-participation-rule-setting`). |
| mgmt-056 | management | Journey uses: `mgmt:journey/capital-raise` `uses` `mgmt:capability/financing-counsel-instruction` (`props.stage: 5`); `mgmt:journey/credit-facility-lifecycle` `uses` it (`props.stage: 3`). The capability's mode is `ai-assisted`. `mgmt:capability/outside-counsel-instruction` is not changed. |
| mgmt-058 | management | In `mgmt:journey/capital-raise`, stage "Negotiation of the term sheet" (stage 5): `gap` becomes "Legal advises on request through bss:role/regulatory-advisor. Signature authority for financing documents is not recorded." (the clause on `bss:capability/contract-drafting` is dropped). Roles stay as already applied. |
| mgmt-059 | management | In `mgmt:journey/credit-facility-lifecycle`, stage "Arrangement with the lender": `roles` become `["mgmt:role/treasurer", "mgmt:role/corporate-buyer", "bss:role/regulatory-advisor"]`; `bss:role/contract-counsel` removed. |
| mgmt-077, bss-027 | management | Complete node `mgmt:capability/calculated-allocation-confirmation` (it holds only `label`, `props.status`, `props.basis` today): `description: "Confirms, against the books, each team's profit share as calculated by Business Support, before the figures are issued to the team."`, `props: {status: candidate, basis: proposal, mode: ai-led-human-approved, mode_secondary: [deterministic], provider: in-house, mode_reason: "A person in Accounting & financial reporting confirms before the figures issue; the comparison with the books can run by rule."}`, `sources: ["mgmt:catalog/capability/calculated-allocation-confirmation", "mgmt:catalog/contract/calculated-allocation-confirmation"]`. The `part_of` `mgmt:subdomain/accounting-financial-reporting` edge already exists and stays. |
| mgmt-077, bss-027 | management | Edges: `owned_by` `mgmt:role/financial-controller` (candidate; no source names who confirms); `requires` `mgmt:capability/team-and-consolidated-bookkeeping`; `relates_to` `bss:capability/profit-participation-calculation` (role: "returns the calculated allocation; issues the figures only after the confirmation") and `relates_to` `mgmt:capability/profit-participation-rule-setting`; `documented_by` Document nodes `mgmt:specification/calculated-allocation-confirmation` and `mgmt:contract/calculated-allocation-confirmation`; `mgmt:journey/profit-participation-determination` `uses` it (`props.stage: 3`). |
| mgmt-077 | management | In `mgmt:journey/profit-participation-determination`, stage 3 "Confirmation of the shares and recording of the liability": `gap` may be reworded to "A team's dispute of a confirmed share goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Financial Advisory 9); the role that confirms is a candidate." (proposed wording; the steward decides whether to keep the stage gap). |
| mgmt-040 | management | Operations and permissions are not graph nodes. The permissions for the new operations are added by `scripts/generate_tools.py` (see Open points). |
| mgmt-065 | management | None from this domain. The new capability `mgmt:capability/controller-fraud-outside-investigation` and the branch of `mgmt:journey/suspected-financial-fraud` belong to `mgmt-risk-compliance`; `financial-fraud-investigation` is replaced at stage 4 in that branch only. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt-077 | Management | `mgmt.not-ready.calculated-allocation-not-returned` | Confirmation is asked for and no calculated allocation that Business Support has reviewed and returned exists. |
| mgmt-077 | Management | `mgmt.not-ready.calculated-allocation-not-confirmed` | Calculated figures are to be issued before Accounting & financial reporting has confirmed them against the books. |
| mgmt-077 | Management | `mgmt.declined.calculated-allocation-not-confirmed` | The person in Accounting & financial reporting declines to confirm a calculated allocation; nothing is issued and the calculation is made again. |
| mgmt-056 | Management | `mgmt.not-ready.financing-counsel-instruction-not-confirmed` | The instruction to financing counsel is asked for as sent and the role holder has not chosen the firm or confirmed it. |
| mgmt-056 | Management | `mgmt.not-permitted.financing-counsel-instructed-outside-finance-investor-relations` | Financing counsel is to be instructed from Governance, Legal, Disputes & claims or another subdomain. |
| mgmt-056 | Management | `mgmt.not-ready.financing-instructing-subdomain-not-named` | A financing needs counsel and no instructing subdomain is named and recorded for the engagement. |
| mgmt-023 | Management | retire `mgmt.undecided.offering-counsel-engagement` | No contract or tool design uses it; replacement: none (the route is settled; where the need to Procurement is not agreed, `mgmt.undecided.purchase-need-handover-not-agreed` applies). Mark it retired by the rule of mgmt-099, row kept, deciding record `FINAL-SET.md (mgmt-023)`; competency questions citing it: none found. |
| mgmt-099 | Management | retire `mgmt.undecided.stopped-subscription-end-not-defined` | No contract or tool design uses it after this pass; replacement `mgmt.undecided.stopped-subscription-period-not-set`. |
| mgmt-099 | Management | retire (candidates, steward to check) `mgmt.undecided.sales-tax-difference-follow-up`, `mgmt.undecided.finance-system-change-testing`, `mgmt.undecided.legal-support-for-financing-documents`, `mgmt.undecided.term-sheet-approval-authority` | Mentioned only in narrative notes of `sales-tax-oversight.yaml`, `finance-system-configuration.md` and `term-sheet-negotiation.md`, not used as a code in an error row or an `errors` list; replacements `mgmt.not-ready.sales-tax-difference-not-decided`, `mgmt.not-ready.finance-system-change-not-tested`, none, none. Competency questions that cite any of these are flagged for retest by `mgmt-045`. |
| mgmt-040 | Management | none new | The codes the new operations use are already defined: `mgmt.not-ready.finance-system-change-not-tested`, `mgmt.not-permitted.configurer-posting-entries`, `mgmt.not-permitted.release-by-scheduler-or-payer`, `mgmt.not-permitted.release-by-requester`, `mgmt.not-ready.sales-tax-difference-not-decided`, `mgmt.not-permitted.regulator-inquiry-answered-outside-compliance`, `mgmt.undecided.stopped-subscription-period-not-set`. |

## Context-map links implied

| Item | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| mgmt-056 | Management, New investor relations; Capital planning; Existing investor relations | External legal counsel | Instruction on a financing from the one named instructing subdomain; advice, drafts and filings back (two-way) | Anti-corruption layer: already drawn (leftover L5); no change |
| mgmt-056 | Management, Capital planning (through `financing-counsel-instruction`) | Procurement | The engagement as a purchase, on the existing Suppliers row | Unchanged; the row is Procurement's |
| mgmt-077 | Management, Accounting & financial reporting | Business Support, Product economics & profit participation | Confirmation of the calculated allocation (or that it is not confirmed) | Existing two-way row "profit participation rules / calculated allocations": add the confirmation to its wording; no new row |
| mgmt-040 | Management, New investor relations; Existing investor relations | Compliance | A regulator inquiry passed on unanswered | Existing rows: no new row |
| mgmt-040 | Management, Revenue collection & billing operations | Product Team, Customer success & accounts | The end of a subscription stopped past the set period | Existing row (Finance & Investor Relations 6): no new row |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt-056, mgmt-057, mgmt-058, bss-119, bss-120 | Management | Close open question 11 (L5, the instructing subdomain for financing counsel, the widening of `outside-counsel-instruction`, the overlap with Governance's transaction row) by citing these items. The role that instructs stays in open question 7 (mgmt-111, parked). |
| mgmt-059 | Management | Remove the statement that `bss:role/contract-counsel` remains at the lender-arrangement stage of the credit facility journey, if the map states it. |
| mgmt-077, bss-027 | Management | The Accounting & financial reporting text and any open point that says the confirming capability is not named: it is `mgmt:capability/calculated-allocation-confirmation`. |
| mgmt-099 | Management | Rule for the open points list: an error code is retired when no contract or tool design uses it; mentions in competency questions and review notes do not block; a retired code keeps its row with its replacement; the competency question that cites it is flagged for retest. |
| mgmt-104, mgmt-105, mgmt-111, mgmt-113, mgmt-114 | Management | Stay open (P and R items); not answered. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-056 | mgmt-shared-operations | `knowledge-catalog/capabilities/corporate-purchasing.md` (line 70) | The sentence "Which role instructs for Capital planning and Existing investor relations, and whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, stay open" is now decided: not widened; instructing through `mgmt:capability/financing-counsel-instruction`; the role stays parked (mgmt-111). The Governance overlap is closed by mgmt-057. |
| mgmt-056 | mgmt-risk-compliance | `knowledge-catalog/capabilities/outside-counsel-instruction.md` (exceptions 61 and 62) | State that the capability is not widened and that financing counsel is instructed through `financing-counsel-instruction`. Risk & Compliance keeps this capability for disputes and inquiries only. |
| mgmt-057 | mgmt-strategy-governance | Governance row 187 (External legal counsel to Governance) | Reword as in the final set: financings are excluded. Needs the cartographer for the context map. |
| bss-120 | bss-legal | Row "legal advice on financing documents" to Finance & Investor Relations | Wording becomes "legal constraint explanation for a financing, on request". |
| mgmt-065 | mgmt-risk-compliance | `controller-fraud-outside-investigation` (new) and `mgmt:journey/suspected-financial-fraud` | The new capability, its branch at stage 4, and the Corporate purchasing engagement route (Procurement's Suppliers row). `financial-fraud-controls` and `financial-fraud-investigation` already hand the named finding to Compliance. |
| mgmt-077, bss-027 | bss-financial-advisory | `profit-participation-calculation.yaml` | Its consumed event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` is now emitted by this domain's tool design under the same id (counterpart `bss:subdomain/product-economics-profit-participation`); nothing to change if the id is kept. |
| pt-109 | pt-go-to-market | `billing-service-configuration` (this domain's file) | Final answer: the handover of agreed prices and plans must be accepted by Revenue collection & billing operations before a launch that sells. Not applied here: the item names `pt-go-to-market` first and does not state the change in `billing-service-configuration`; if it must state an acceptance step, that is for that agent's request. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| mgmt-040 | The permissions for the fourteen new operations are not in `permissions.yaml` and `access-capabilities.yaml`: they are generated by `scripts/generate_tools.py`, which was not run (no shell). The eight added to existing tool designs (mgmt-040) are `record-configuration-change-test`, `withdraw-configuration-change`, `issue-payment-run-release`, `record-subscription-end`, `issue-held-transaction-release`, `record-sales-tax-difference-decision`, `hand-over-regulator-inquiry` (two, in offering filings and periodic regulatory disclosure); the other six are the three of `calculated-allocation-confirmation` and the three of `financing-counsel-instruction`. |
| mgmt-040, mgmt-082 | `financial-fraud-controls` is ai-autonomous in the graph, and `issue-held-transaction-release` carries a person's confirmation before an outward effect, which mgmt-082(b) shows as an `ai-led-human-approved` secondary mode. The graph node has no such secondary mode; the final set does not name this capability, so none was proposed. For the steward and `mgmt-shared-operations`. |
| mgmt-040 | `issue-payment-run-release` names `mgmt:role/financial-controller` as a candidate caller because no release role id exists (mgmt-114, parked); the Treasurer schedules and approves and the Payables specialist pays, so neither may release. |
| mgmt-056 | The accountable role for `financing-counsel-instruction` is shown as `mgmt:role/treasurer` for the graph's `owned_by` edge only; which role instructs is parked (mgmt-111). The record of an engagement is shown in Capital planning in the tool design; it belongs to whichever subdomain is named for the matter. |
| mgmt-077 | What the confirmation tests against the books, who confirms as a role, whether a decline carries a reason, and whether the decline outcome needs its own event id: no source; not invented. |
| mgmt-045 | Retests covered the fourteen questions that cite superseded codes or stage numbers; the other Finance & Investor Relations questions were not retested (they cite none). The questions that cite `mgmt.undecided.offering-counsel-engagement`: none. Questions citing the retirement candidates under Error codes needed are flagged by the steward's retest. |
| mgmt-023 | The code `mgmt.undecided.offering-counsel-engagement` still has its row in `errors.md`; marking it retired is the steward's. |
| pt-109 | See Other domains' files: no change to `billing-service-configuration`. |
