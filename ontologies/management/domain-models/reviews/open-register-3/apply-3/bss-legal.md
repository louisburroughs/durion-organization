---
id: mgmt:review/open-register-3-apply/bss-legal
status: draft
owner: Business Support Team (Legal)
---

# Third open register, apply step 1: bss-legal

Legal's files carried through for every source item that names `bss-legal` or one of Legal's 21 capabilities. No validator was run in this pass (no shell available to this agent); the steward should run `validate_tools.py`, `validate_catalog.py` and `generate_tools.py` after step 2.

**Escalation path (E-0 to E-3).** No Legal catalog entry, specification, contract or tool design sends a team's matter to Governance or The Board, uses "with each member's position", or has a `record-board-referral` or `record-board-answer` operation. Nothing to change for the escalation path in Legal's own files.

## Changed

| Source | File | Change |
| --- | --- | --- |
| bss3-037 | `ontologies/business-support/tools/operations/ip-assignment-preparation.yaml` | New `consumes` event `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided` (operation `propose-prepared-ip-assignment`, counterpart Product portfolio management, contract `intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval`); input note and open question 2 reworded (event named; one IP record, no second approval). |
| bss3-037 | `ontologies/business-support/tools/operations/ip-registration-preparation.yaml` | New `consumes` event `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided` (operation `hand-over-ip-registration-filing`); input note, open note of `approve-prepared-ip-registration-application` and open question 1 reworded. |
| bss3-037 | `ontologies/business-support/knowledge-catalog/contracts/ip-assignment-preparation.md` | Input row and open question 3: the decision arrives as `ip-assignment-decided`. |
| bss3-037 | `ontologies/business-support/knowledge-catalog/contracts/ip-registration-preparation.md` | Input row, Links and open question 1: the decision arrives as `ip-registration-decided`; Governance's consuming operations exist. |
| bss3-037 | `ontologies/business-support/knowledge-catalog/contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md` | Events table: both decision events with emitters and consumers; Governance's `approve-ip-registration` named as consumer; open questions 2 and 4 narrowed; note that `mgmt.declined.ip-registration-not-approved` exists in the Management vocabulary but is not yet in this contract's error table. |
| bss3-038 | `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md` | Input "The contract request and the deal facts" names Technology research & experiments for a research agreement (Q-084); "the Technical Team" struck from open question 2. |
| bss3-038 | `ontologies/business-support/knowledge-catalog/capabilities/contract-drafting.md` | New decided bullet "Research agreements"; open question 3 partly closed. |
| bss3-038, tech3-013, tech3-023 | `ontologies/business-support/tools/operations/contract-drafting.yaml` | New conditional input "A research agreement request and its facts" from `tech:subdomain/technology-research-experiments` (no event until tech3-013's contract exists); open questions reworded and one added (what a research agreement must settle is not defined). |
| bss3-039 | `ontologies/business-support/tools/operations/compliant-path-design.yaml` | New output "That the matter is reserved, and to whom it goes" on `propose-compliant-alternatives`; `bss.undecided.reserved-matter-referral` moved from `hand-over-path-question` to `propose-compliant-alternatives`; guarantee 9 added; open question on the reserved matter reworded. |
| bss3-039 | `ontologies/business-support/knowledge-catalog/contracts/compliant-path-design.md` | New output row and guarantee 9 (the team is told the matter is reserved and refers it itself; Legal makes no referral, no gate); error row narrowed; open question 3 narrowed to the receiving Compliance capability. |
| bss3-039 | `ontologies/business-support/knowledge-catalog/specifications/compliant-path-design.feature` | New scenario "A reserved matter is named to the team, which refers it itself"; header's "not covered" line narrowed. |
| bss3-039 | `ontologies/business-support/knowledge-catalog/capabilities/compliant-path-design.md` | New settled bullet; open question 3 and the "not settled" list narrowed. |
| bss3-018 | `ontologies/business-support/tools/operations/compliant-path-design.yaml` | Open question on the missing consumer of `compliant-alternatives-given` dropped (the consumer is the Product Team's to add; see Other domains' files). |
| P-11 (bss3-058), P-31, P-62, P-63, R-02 | `ontologies/business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md` | New points 5 (form of the delegated signature limit), 6 (how a customer contract is measured), 7 (four results on a team's own vendor contract within its limits), all draft; sources line; open questions 1 and 2 narrowed (R-02: the Delegated contract signatory signs). |
| P-11, P-31, P-62, R-02 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Input rows "value and type" and "required results" updated; new guarantees 14 (P-11) and 15 (P-31, P-62); open questions 4 and 9 narrowed. |
| P-11, P-31, P-62 | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | Two scenarios added: "A team's own vendor contract within its limits needs four results on record"; "A customer contract with non-standard terms is above the delegated signature limit whatever its value". Sources and "not covered" header updated. |
| P-11, P-31, P-62, P-63, R-02 | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | New section "Decided in the third open register"; "not settled" list and open questions 1 and 3 narrowed. |
| R-02 (bss3-070), P-05 | `ontologies/business-support/knowledge-catalog/capabilities/outside-counsel-engagement.md`, `contracts/outside-counsel-engagement.md`, `specifications/outside-counsel-engagement.feature`, `tools/operations/outside-counsel-engagement.yaml` | The Regulatory advisor decides the need and buys outside counsel (bss-014 answered); no separate Business Support buying limit, above it the above-limit route (P-05); the limit's form set (P-31), dollar cap not. |
| R-02 (bss3-070) | `ontologies/business-support/knowledge-catalog/capabilities/delegated-contract-signing.md`, `contracts/delegated-contract-signing.md`, `specifications/delegated-contract-signing.feature`, `tools/operations/delegated-contract-signing.yaml`, `contracts/contract-support-to-sales-customer-contracts-signed-contract-within-limit.md` | The Delegated contract signatory signs within the limit (bss-014 and bss2-025 answered); who is on the list stays Governance's register; the limit's form set, dollar cap not. |
| R-07 (bss3-075) | `ontologies/business-support/knowledge-catalog/capabilities/dispute-case-support.md`, `capabilities/contract-obligation-advice.md` | The parked role question at stage 6 of `mgmt:journey/lawsuit-defence` answered: Regulatory advisor; Contract counsel contributes only where the claim concerns a contract. |
| P-65 (pt3-069, pt3-041) | `ontologies/business-support/knowledge-catalog/capabilities/ip-recording.md` | New settled bullet: recording before outside disclosure only, not before sharing inside Durion (draft; "needs evidence"). |
| bss3-041 | `ontologies/business-support/knowledge-catalog/capabilities/legal-awareness-training.md`, `specifications/legal-awareness-training.feature`, `contracts/legal-constraint-explanation.md` | How the advertising and consent constraints reach Marketing methods & training is settled: "explained constraints (on request)" on the existing, widened row; no new row, no separate message. |
| pt3-047 `licence-advice-before-shipping` | `ontologies/business-support/knowledge-catalog/capabilities/open-source-licence-advice.md` | New bullet: licence advice is an optional input before shipping, never a gate; the inventory marks "no licence advice on record"; the licence binds either way. |

Nothing to change for: bss3-036 (settled, S); bss3-020 (no Legal file cites the code; it is `bss-service-management`'s); bss3-047 ("no": no Legal file changes; the optional usage-count Proposal is parked); pt3-039 (the hand-back is a Product handover step; Legal's `contract-ending-and-transfer-support` already limits itself to the transaction contracts and the IP assignments, which fits).

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. **bss3-039:** `bss:journey/compliant-path-design`, stage 6: reword the gap to "The team refers a reserved matter to the Management Team's Compliance (Q-046: referred, not escalated). Legal's compliant alternatives say the matter is reserved and name Compliance. The Compliance capability that receives it is not named." Remove the stage 6 `uses` edge `bss:journey/compliant-path-design` to `pt:capability/deadlock-escalation`. Keep the stage 6 `uses` of `mgmt:capability/standards-exception-and-non-conformance-handling`.
2. **R-02 (bss3-070):** `bss:journey/outside-counsel-engagement`, stage 2 ("Choice and engagement of the law firm"): add `bss:role/regulatory-advisor` to the roles (it decides the need and buys). The role already `owned_by`s `bss:capability/outside-counsel-engagement`; no new edge. `bss:capability/delegated-contract-signing` is already `owned_by` `bss:role/delegated-contract-signatory`; no change.

Management graph (`ontologies/management/knowledge-graph/graph.yaml`; for the Management steward):

3. **R-07 (bss3-075):** `mgmt:journey/lawsuit-defence`, stage 6 ("Direction of the defence"): roles become `mgmt:role/disputes-and-claims-coordinator`, `bss:role/regulatory-advisor`, `bss:role/records-manager`, and `bss:role/contract-counsel` kept only with a note "contributes only where the claim concerns a contract" (the stage's `roles` list cannot hold a condition; if the schema allows a stage note, use it; otherwise drop Contract counsel and record the condition in the stage's gap text). Needs `mgmt-risk-compliance` as journey owner.

No new role node is needed: every role the answers name exists.

## Error codes needed

Business Support `errors.md`:

- **Narrow** `bss.undecided.reserved-matter-referral` (bss3-039) to: "A constraint on a team's plan can be settled only by the Management Team's Compliance, and the Compliance capability that receives a reserved matter the team refers is not named. The team is told the matter is reserved and refers it itself (Q-046); Legal makes no referral." Raised by: `bss:catalog/contract/compliant-path-design` (now on `propose-compliant-alternatives`). Keep the gap reference to `bss:journey/compliant-path-design`, stage 6.
- No code to retire or add. `bss.undecided.delegated-limit-values` stays (the dollar cap is not set); it may be narrowed by its owner (`bss-service-management`) to "the limit's dollar cap, or the team's budget figure it rests on, is not set (P-31)".

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Business Support, Regulatory & compliance advisory | Business Support, Marketing methods & training | Widen the existing row to add "explained constraints (on request)" | bss3-041 (cartographer; inside Business Support) |

No new row: bss3-037 and bss3-038 use rows already drawn (IP assignments and registrations for approval, and the decision back; the Q-084 research agreement row).

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| Product Team (`pt-product-evolution`, Product roadmap & improvement) | the tool design of the Product roadmap & improvement operation that asks for compliant-path design (no Product Team tool design cites compliant-path design today) | bss3-018: add a `consumes` entry for `bss:event/compliant-path-design/compliant-alternatives-given` under `bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design`. The exact operation is the Product Team's to name. |
| Technical Team (`tech-experimentation-innovation`) | the cross-domain contract for the Q-084 row with Contract support (tech3-013) | Write the contract and event ids for the research agreement request and the agreement back; Legal's `contract-drafting.yaml` input then takes the event. |
| Management (`mgmt-strategy-governance`) | `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml`, open question 1 | Drop "Intellectual property support's consuming operations are bss-legal's to name, so the tool check warns until they exist": they exist now (bss3-037). |
| Business Support steward | `ontologies/business-support/domain-models/domain-map.md`, open questions | Park the bss3-047 Proposal (Contract support reports each deal request to Service usage recording, count only, never deal terms or customer names) as R2-4.17 asks. |
| Product Team (`pt-product-development`) | `ontologies/product-team/knowledge-catalog/contracts/shipped-component-inventory.md` and `tools/operations/shipped-component-inventory.yaml` | pt3-047: replace `pt.undecided.licence-advice-before-shipping` with the guarantee (optional input, never a gate; "no licence advice on record" marked). Legal's side is written. |

## Collisions with points to confirm

1. **R-03 (bss3-071, financing documents) against Finance & Investor Relations 2.** Point 5 of FINAL-SET section 9. Legal's `contract-drafting.md` guarantee 12 says financing counsel drafts financing documents, instructed by Finance & Investor Relations, with Legal advising on request only. R-03 (the CEO signs, as the board authorises) does not collide with Legal's files; the collision is between R-03 and the Management decision, which is not Legal's to settle.
2. **R-52 (tech3-075) against Legal's licence capabilities.** R-52 sends unclear evaluation-licence terms to the Contract counsel and the trial waits. Legal's licence work (`open-source-licence-advice`, `licence-clearance-recording`) is owned by the IP recorder in Intellectual property support, and no Legal capability names the Contract counsel as receiver of evaluation-licence questions. Applied as given on the Technical side; which Legal capability takes the question (contract obligation advice, or open-source licence advice with the Contract counsel contributing) is not named by the source. Changes a capability's contributing role, not its owner.
3. **P-11 "needs evidence".** The legal basis for always screening a counterparty (US: OFAC sanctions rules; Canada's sanctions law differs) is not in the RAG. Written as decided, marked "needs evidence".

## Open points

1. bss3-039: which Compliance capability receives a reserved matter the team refers (`mgmt-risk-compliance`'s to name).
2. bss3-038 / tech3-013 / tech3-023: no event for the research agreement until the Technical contract exists; what a research agreement must settle (ownership of results, IP, data sharing) is not defined.
3. P-31: the delegated signature limit's dollar cap waits for The Board at the first operating budget, so no contract can be tested or signed under it yet.
4. P-62 covers customer contracts only; how a vendor or partner contract's value is measured against the signature limit is not stated.
5. P-11 covers a team's own vendor contract within its limits only; the required results for customer, partner and other contract types are still open (Signature routing open question 9).
6. bss3-083 and bss3-087 (E): parked under E-01 B (states and provinces not known); federal-only answers stand. No Legal file changed.
7. `mgmt.declined.ip-registration-not-approved` is not yet in the error table of the IP cross-domain contract; adding it needs `mgmt-strategy-governance`'s wording.
8. Checks not run in this pass: the steward should run `validate_tools.py` (new consumes entries, new guarantee 9 and 14/15 numbers) and `validate_catalog.py`.
