---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/bss-data-management-security
status: draft
owner: Business Support Team
---

# Second confirmation cycle, step 1: bss-data-management-security

Step 1 of [`../APPLY-2.md`](../APPLY-2.md), for the Data Management & Security domain only (Data governance & stewardship, Privacy & data protection, Records management & retention, Security policy & risk, Security operations & incident response, Identity & access management). Sources read: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (items and section 3), and [`../CHOICES.md`](../CHOICES.md) for what each option means.

Items that touch this domain: C-27 and Q-100 (the vendor check moves into `vendor-security-requirements`; W-15, W-31, W-49), C-31 item 2 and Q-067 (edges to the check), C-28 (the guidance's mode; not this domain's capability), C-30 item 1 (Q-137, `breach-notification` at a Product Team stage), C-30 item 3 and Q-119 (`security-policy-and-standards` stays at a Technical stage), Q-028 (what to preserve in the outside fraud investigation), Q-115 (W-29, the `legal-hold-handling` edge), Q-082 (W-08) and Q-085 (W-09) (finding rows into vulnerability tracking), Q-102 (W-51, the privacy-check code), Q-101 (W-50, the vendor-check code), Q-109, Q-110 (W-54), Q-140, Q-003 (W-71), C-17 (break-glass), C-20 (lost device), C-23 (account closure; nothing in this domain's files). No new capability and no new command (C-06) is in this domain. Paths are under `ontologies/business-support/` unless stated. **Checks were not run: this pass had no shell.**

## Changed

| Item | File | Change |
| --- | --- | --- |
| C-27, Q-100 | knowledge-catalog/contracts/vendor-security-requirements.md | Inputs "A request for an assessment" and "The vendor's evidence": a Product Team's Purchasing & outside services on the new two-way row, and Procurement (mgmt-073); only the Technical Team left open. Output "The approved assessment result": to Purchasing & outside services as a conditional input of `pt:operation/outside-service-contracting/request-contract`, never a precondition; Vendor management advice only reads it. New guarantees 11 (the check is held here only; the guidance explains, helps gather evidence, reads the result, produces and approves none) and 12 (a Product Team gets the result as advice before its choice, not an approval of the purchase). Open question 6 decided; open question 2 partly decided; new open question 10 (the two policy points of `vendor-check-required`). Sources extended |
| C-31 item 2, Q-067 | same contract, Related capabilities | Three rows added: `recruiting-partner-search` `precedes` this capability; `external-training-programme-sourcing` `precedes` this capability (both not `requires`, with the round-3 notes); this capability `precedes` `pt:capability/team-vendor-management` (re-pointed from the guidance) |
| C-27, Q-100 | knowledge-catalog/specifications/vendor-security-requirements.feature | Two scenarios added: "The vendor check is held here and Vendor security requirements guidance only explains it"; "A Product Team receives the signed-off result as advice before its choice". Header sources extended |
| C-27, Q-100 | knowledge-catalog/capabilities/vendor-security-requirements.md | Exceptions: the check is held here, not in the guidance. Open question 2 (rows decided for Procurement and a Product Team) and 6 (decided) reworded. Used by: the five stages C-27 adds, marked "to be added to the graph". Sources extended |
| C-27, Q-100 | tools/operations/vendor-security-requirements.yaml | `propose-vendor-assessment-result`: input notes name the rows; `open_note` says the holder is decided. `approve-vendor-assessment-result`: new output "The approved assessment result, for a Product Team" to `pt:subdomain/purchasing-outside-services` (advice, conditional input of `request-contract`); guarantees 11 and 12 added; `open_note` reworded. `open_questions`: no event yet for the signed-off result (no cross-domain contract for the new row; no source names the id); the guidance's check operations and event go. No event was added |
| Q-028, Q-115 | knowledge-catalog/contracts/legal-hold-handling.md | Output "The notice to suspend disposal" and open question 2: the notice to Compliance travels on the drawn row Records management & retention to Compliance; Compliance, not this capability, tells Accounting & financial reporting what to preserve. The stale "no row carries the notice to Compliance" removed |
| C-20 | same contract, guarantee 12 | Added: for a leaver's device not returned, a remote lock may follow at once and a remote wipe only after the hold check clears; Employment & separation decides what else follows; lock, wipe and decision sit in the Management Team |
| Q-028, C-20 | knowledge-catalog/capabilities/legal-hold-handling.md | Open question 11 settled (Q-028); the "On a departure" exception gains the C-20 sentence |
| Q-028 | tools/operations/legal-hold-handling.yaml | `approve-hold-scope` output note to Compliance, and the first `open_questions` entry: the row is drawn; Compliance alone tells Accounting & financial reporting what to preserve |
| Q-082, Q-085 | knowledge-catalog/contracts/vulnerability-tracking.md | Input "A security-relevant finding from Technical Team tooling or a packaged innovation": names the two agreed finding rows (Automation & agent tooling; Reliability & observability practices, a finding row and not a run-time route) and the drawn Packaging & dissemination row; the stale "no context-map row is recorded" removed; when a fault counts as security-relevant stays policy content. Sources extended |
| Q-082, Q-085 | tools/operations/vulnerability-tracking.yaml | `record-advisory`: two conditional inputs added, from `tech:subdomain/automation-agent-tooling` and `tech:subdomain/reliability-observability-practices` |
| Q-109, C-30 item 1 | tools/operations/breach-notification.yaml | `notify-breach-decision-to-team` `open_note`: no error code is needed (`errors: []` stays), with the reason; who tells individuals under a business customer's contract stays open (E); used at stage 6 of `pt:journey/security-incident-product-side` |
| Q-102 option A | knowledge-catalog/contracts/data-protection-impact-checks.md | Error row for `bss.undecided.privacy-check-required` kept, its "When" narrowed: not raised for a vendor or recruiting partner (settled), and the pattern-sharing question has its own code |
| C-30 item 3, Q-119 | knowledge-catalog/capabilities/security-policy-and-standards.md | Used by: `tech:journey/mcp-generator-release` stage 3, with the round-3 wording (published policies only; no check, approval or sign-off; Security risk architect a contributor, not an approver; no `requires` or `precedes` edge) |
| C-17 | knowledge-catalog/capabilities/privileged-access-register.md | One sentence: a break-glass use follows the two-person rule in `mgmt:capability/break-glass-access-custody`, not in the register; roles are a role question |

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`), Business Support steward:

| Item | Change |
| --- | --- |
| C-27 (J7, J8, J9) | Add `uses` `bss:capability/vendor-security-requirements` at `bss:journey/recruiting-partner-engagement` stage 3, `bss:journey/recruiting-partner-sourcing-advice` stage 3 and `bss:journey/external-programme-adoption` stage 2, keeping each stage's `uses` of `vendor-security-requirements-guidance`. `bss:journey/external-training-programme-adoption` stage 3 already uses both (ROUND-3-OUTCOME, Q-067) |
| C-27, Q-067 | Re-point the edge `bss:capability/vendor-security-requirements-guidance` `precedes` `pt:capability/team-vendor-management` (near line 24623) so it runs from `bss:capability/vendor-security-requirements`, still `precedes`; basis "journey-map (bss:journey/recruiting-partner-engagement; pt:journey/product-purchase-to-payment); BOARD-ANSWERS C-27", note "The check before the team's choice; the result is advice, so not requires" |
| C-31 item 2 (B) | Add `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements`; basis "the two recruiting-partner journeys; BOARD-ANSWERS C-31"; note "Stage 2 before stage 3. The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`." |
| C-31 item 2 (B) | Add `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements`; basis "`external-training-programme-adoption` (stage 2 before 3) and `external-programme-adoption` (stage 1 before 2); BOARD-ANSWERS C-31"; note "A judgment that no provider fits needs no check (Q-101), so this is not `requires`." |
| C-31 item 2 (B) | Reword the note on `external-training-programme-sourcing` `precedes` `vendor-security-requirements-guidance` (near line 25473) from "before the provider's check at stage 3" to "before the explanation of the check at stage 3". The existing `recruiting-partner-search` `precedes` guidance edge (near line 24605) stays. **Not** added: `sourcing-options-advice` `precedes` `vendor-security-requirements` (C-31 B) |
| C-28 | Mode of `bss:capability/vendor-security-requirements-guidance` to AI-autonomous (Procurement Advisory's capability; its graph `description`/mode reason "a role approves each assessment" should follow, for `bss-procurement-advisory`) |
| Q-115 (W-29) | Edge `bss:capability/legal-hold-handling` `relates_to` `mgmt:subdomain/compliance` (near line 12194): widen `props.role` to "direct requests for a hold on the records a government inquiry or audit needs preserved; passing on of requests from Tax & statutory filings; receiving the notice to suspend disposal in the outside investigation of suspected financial fraud, which Compliance holds (Confirmation 5)". Wording only; keep the edge |

Product Team graph, Product Team steward:

| Item | Change |
| --- | --- |
| C-27 (J10) | `pt:journey/product-purchase-to-payment` stage 3: add `uses` `bss:capability/vendor-security-requirements`, keeping the guidance's `uses` |
| C-30 item 1 (J2) | `pt:journey/security-incident-product-side` stage 6: `uses` `bss:capability/breach-notification` and `pt:capability/customer-breach-notice-delivery`; remove the stage 6 `uses` of `pt:capability/incident-intake-and-reporting`; add role `pt:role/customer-success-partner` beside `bss:role/privacy-officer`. This domain can live with it; `breach-notification` is unchanged by it |

Technical graph, Technical steward:

| Item | Change |
| --- | --- |
| C-27 (J11) | `tech:journey/technology-scouting-to-experiment` stage 3: add `uses` `bss:capability/vendor-security-requirements` (a `uses` edge only, no typed edge) |
| C-30 item 3 (J4) | `tech:journey/mcp-generator-release` stage 3: `bss:capability/security-policy-and-standards` **stays**, and `bss:role/security-risk-architect` stays as a contributor (not an approver); no `requires` or `precedes` edge to `security-policy-and-standards` |

No new node and no mode change in this domain.

## Error codes needed

All in `ontologies/business-support/knowledge-catalog/contracts/errors.md` (Business Support steward).

| Item | Code | Action |
| --- | --- | --- |
| Q-102 A | `bss.undecided.privacy-check-required` | **Narrow**, do not retire. Meaning: "Whether a planned feature or process may go ahead without a data protection impact check is not decided." Drop the vendor and recruiting-partner part (settled by Data Management & Security 12 and People Enablement 10). Raised by `bss:catalog/contract/data-protection-impact-checks` only (the pattern-sharing case moves to `bss.undecided.privacy-check-before-pattern-sharing`, added on `bss-coaching-advice`'s notes) |
| Q-101, Q-067 | `bss.undecided.vendor-check-required` | **Narrow** to the two policy points for Security policy & risk: "Whether a vendor or provider that receives no personal or restricted data needs a vendor check, and whether a renewal needs a re-check, is not decided (policy content)." Still cited by `external-training-programme-sourcing` (People Enablement) and `renewal-and-exit-advice` (Procurement Advisory) |
| Q-109 | none | No code for `notify-breach-decision-to-team`; `errors: []` stays |
| C-27 | `bss.undecided.vendor-security-requirements-handover-message` | Keep; its meaning is general and still holds for the Technical Team and Contract support. Optionally add to its note "a Product Team's Purchasing & outside services and Procurement now have rows (Q-100; mgmt-073)" |
| Q-100 (W-49) | the six guidance check codes | Retired on `bss-procurement-advisory`'s notes, not this domain's. `bss.declined.vendor-assessment-result-not-accepted` (this domain's) is the decline code that stays |

## Context-map links implied

All in both teams' maps, by the cartographer:

| Item | From | To | Label |
| --- | --- | --- | --- |
| Q-100, C-27 (W-15) | Purchasing & outside services (Product Team) | Security policy & risk (Business Support) | "request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase"; two-way |
| Q-085 (W-09) | Reliability & observability practices (Technical Team) | Security operations & incident response (Business Support) | "a security-relevant finding about recommended observability or monitoring tooling, once, for vulnerability tracking (Experimentation & Innovation 5)"; into Business Support. No run-time row |
| Q-082 (W-08) | Records management & retention; Automation & agent tooling | Intellectual property support; Security operations & incident response | Existing rows (Business Support `context-map.md` lines 137 and 313): remove "to be confirmed by `bss-data-management-security`"; this domain agreed both |

Q-028 needs no Business Support row (the notice to Compliance is on line 396, already drawn).

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `bss-procurement-advisory` | `knowledge-catalog/contracts/vendor-security-requirements-guidance.md`, its entry, specification and `tools/operations/vendor-security-requirements-guidance.yaml` | W-49 (Q-100, C-27): remove `propose-`, `approve-` and `decline-vendor-check-result` and the event `bss:event/vendor-security-requirements-guidance/vendor-check-result`; keep `read-applicable-vendor-security-requirements` and `read-vendor-check-result` (the latter reads the result signed off in `vendor-security-requirements`); mode to AI-autonomous (C-28) |
| `pt-finance` | `ontologies/product-team/tools/operations/outside-service-contracting.yaml` | `request-contract`: a conditional input "The signed-off result of the vendor security check", from `bss:subdomain/security-policy-risk`, never a precondition (Q-100). Any `consumes` of the removed `vendor-check-result` event goes; the replacement event waits on the cross-domain contract for the new row |
| `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md` (Related capabilities, if it lists the guidance edge) | The `precedes` edge now runs from `bss:capability/vendor-security-requirements` (Q-067) |
| `bss-service-management` | `service-usage-recording`, `team-usage-reporting`, `service-usage-demand-reporting-to-team-budget-pl-usage-reports` | W-54 (Q-110): remove "subject to confirmation by Data Management & Security"; this domain's confirmation is given with its two conditions (team and service only, no individual named; the requester's name and the request as worded never copied in) |
| `mgmt-shared-operations` | `ontologies/management/tools/operations/device-provisioning-and-lifecycle.yaml` | C-20: the remote wipe in `record-device-not-returned` and the wipe in `record-device-recovery` should name `bss:operation/legal-hold-handling/check-legal-hold` as the check that must clear (contract `legal-hold-handling` guarantee 12); a remote lock needs none |
| Business Support steward | `ontologies/business-support/domain-models/competency-questions.md` line 2746 (`bss-emergency-01`, Gap) | Q-003 (W-71): replace the mention of the retired `mgmt.undecided.emergency-closure` with the decided closure (guarantee 9 of `mgmt:catalog/contract/emergency-declaration-and-coordination`, operation `record-emergency-closure`) and flag the question for a retest. Not edited here: competency questions are outside this step's file kinds |

## Open points

| Item | Point |
| --- | --- |
| Checks | `validate_tools.py`, `validate_catalog.py` and `generate_tools.py` were not run (no shell). The new output in `vendor-security-requirements.yaml` uses `note:` on an output, as `legal-hold-handling.yaml` already does |
| Q-100 | The signed-off result has no event: no cross-domain contract exists for the new Product Team row, and no source names an event id. Once the cartographer draws the row, the contract (exposed side Security policy & risk) and the event are work for a later pass |
| Q-101, Q-067 (P) | Whether a vendor receiving no personal or restricted data needs a check, and whether a renewal needs a re-check: policy content for Security policy & risk; suggested to park with Management open question 13 |
| Q-082 (P) | When a fault counts as security-relevant: policy content |
| Q-110 (P) | How counts that can point to one person in a small team are shown follows the data classification (Data Management & Security 18): policy content; `bss.undecided.confidential-service-use-in-usage-report` stays |
| Q-102 (P) | Whether a privacy check is required before a pattern is shared inside Business Support: policy content for Privacy & data protection |
| Q-109 (E) | Who tells individuals under a business customer's contract: evidence (law), stays open |
| Q-140 | Condition recorded, nothing to apply: if `improvement-outcome-review` ever consumes feedback, what it reads names no person unless a privacy check has been done; `pt.undecided.customer-feedback-personal-data` stays open for this domain |
| Q-119 | If `tech-architecture-standards` and `mgmt-shared-operations` later record that the approved permission-mapping standard fully incorporates the relevant security policies, this domain could accept `security-policy-and-standards` leaving the stage, only with the stage renamed and the role leaving too; it objects to any wording that makes Security policy & risk approve a generator version |
| C-23 | No file of this domain mentions closing a leaver's account; `access-revocation` stays "revocation is not a disposal" (Conflict 25) |
| Not this cycle | `capabilities/legal-hold-handling.md` open question 2 still says no row links Records management & retention and Workplace technology & support, though line 355 of the Business Support map draws it. Not in this cycle's sources, so not changed |

## Proposals

None.
