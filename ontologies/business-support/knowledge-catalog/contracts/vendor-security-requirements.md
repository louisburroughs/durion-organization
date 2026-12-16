---
id: bss:catalog/contract/vendor-security-requirements
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/vendor-security-requirements
graph_nodes: [bss:capability/vendor-security-requirements]
sources: [bss:catalog/capability/vendor-security-requirements, bss:catalog/specification/vendor-security-requirements, bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/privacy-requirements-published-once-for-every-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-073)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-067, Q-100)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-067)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27, C-31)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-021, bss3-024, bss3-025, P-13, R-11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2, Legal 3, People Enablement 10)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 18)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-033)"]
---

# Vendor security requirements: capability contract

Promises that the security requirements a vendor must meet are published only after the Security risk architect has approved them, and promises a team that asks an approved result of how a vendor's evidence stands against them. It sits in Security policy & risk. It defines and assesses; it chooses no vendor, approves or refuses no purchase, and drafts or signs no contract.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The published security policies | The security policies and standards the vendor requirements are drawn from | Security policy & risk (same subdomain; `bss:capability/security-policy-and-standards`). None is in the repository (entry, open question 10) | no | when requirements are drafted or changed |
| Privacy requirements for vendors | The published privacy requirements that bear on a vendor handling personal data | Privacy & data protection, through the Privacy officer (graph; same domain, shared model) | no | when a requirement or an assessment concerns personal data |
| A request for an assessment | Which vendor is to be assessed, and for what purchase or renewal | The team that asks. For a Product Team, Purchasing & outside services, on the two-way row "request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase" (second confirmation cycle, 10 December 2026: Q-100, The Board's C-27; row drawn; contract `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`). For the Management Team, Procurement (open register mgmt-073 and bss-041). Open: no row carries it from the Technical Team (open question 2) | no | when a vendor is assessed |
| The vendor's evidence | What the vendor shows about its security | The team that asks, on the same rows; no external-party row links a vendor to this subdomain. Open: which evidence is acceptable (entry, open question 4) | Open: assumed no (entry, open question 9) | when a vendor is assessed |
| The contract request | What kind of contract is asked for and with what kind of counterparty | Contract support, in `bss:journey/contract-request-to-signature`. Open: no context-map row carries it (open question 2) | no | when the requirements that bear on a contract are identified |
| The data classification | Which classes of data the vendor would touch, which set the requirements that apply | Data governance & stewardship (`bss:capability/data-classification`; same domain, shared model) (Data Management & Security 12) | no | when a vendor is assessed or a contract's requirements identified |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The published vendor security requirements | The security requirements vendors must meet | Vendor management advice (context map, section 1, "vendor security requirements"). For every other destination, Open (open question 2) | no |
| The approved assessment result | Which published requirements the vendor's evidence meets and what is missing | The team that asked, before it chooses the vendor (Data Management & Security 12). For a Product Team, Purchasing & outside services on the row named under Inputs, as a conditional input of `pt:operation/outside-service-contracting/request-contract`, never a precondition (Q-100), by the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved` on the cross-domain contract `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check` (third open register, bss3-024). Vendor management advice reads the same event, read-only, on `bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements`, to explain the result (`vendor-security-requirements-guidance`, `read-vendor-check-result`); it produces no result of its own (C-27). For a recruiting partner the team gets passed, not passed or not yet done, with no assessment detail (bss3-025) | no |
| Recommended contract terms | The terms the approved result recommends, which the team decides whether to adopt | Contract drafting (Legal, Contract support) (Data Management & Security 12). Open: no context-map row yet | no |
| The requirements that bear on a contract | Which published requirements a vendor contract concerns | The Vendor security liaison; onward to Contract support is Open (open question 2) | no |
| *Proposed.* The record of the approval | That the Security risk architect approved the requirements, or the assessment result, before it was published or passed on | Security policy & risk | no |

## Preconditions

1. *Proposed.* For drafting or changing requirements: there is a published security policy to draw them from (entry, Starts when and open question 10). *Proposed shape:* no scenario covers its absence.
2. For an assessment: a team has asked for a vendor to be assessed and has provided the vendor's evidence (scenario "An assessment result reaches the team only once it is approved"). The request is the team's; it is an input fact, never something this capability approves.
3. For an assessment, and for identifying the requirements that bear on a contract: vendor security requirements have been approved and published (scenarios "A draft that is not approved is not a vendor security requirement" and "The published requirements that bear on a vendor contract are identified before it is drafted").
4. For identifying the requirements that bear on a contract: a request for a vendor contract has been taken in (same scenario; `bss:capability/service-request-intake`, journey stage 1).

## Guarantees

1. *Proposed.* Approved vendor security requirements are published, and Vendor management advice has them for its guidance (scenario "Vendor security requirements are published once the Security risk architect has approved them").
2. No assessment result is passed on until the Security risk architect has reviewed and approved it ("An assessment result reaches the team only once it is approved"). *Proposed:* Nothing is a vendor security requirement until the Security risk architect has reviewed and approved it. A draft is applied to no vendor and no contract; what was already published still stands ("A draft that is not approved is not a vendor security requirement").
3. An approved assessment result says which published requirements the vendor's evidence meets and what is missing (scenario "An assessment result reaches the team only once it is approved").
4. An assessment chooses no vendor and approves or refuses no purchase (same scenario; `bss:catalog/policy/procurement-advice-is-advisory`).
5. Only approved and published requirements are named for a contract (scenario "The published requirements that bear on a vendor contract are identified before it is drafted").
6. It drafts, changes and signs no contract: the contract is drafted in Contract support (same scenario).
7. The requirements named for a vendor or a contract are those the data classification calls for (scenario "The data classification sets which vendor security requirements apply"; Data Management & Security 12).
8. The approved result reaches the team before it chooses the vendor, and reaches contract drafting as recommended terms; the team decides which it adopts, and chooses and buys itself (scenario "The vendor check comes before the team's choice and its results reach contract drafting as recommended terms"; Data Management & Security 12).
9. Security policy & risk signs off the result, not the purchase. A result of "not met" is a risk the owning team handles by an exception recorded in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. The security check binds the vendor choice (Business Support steward survey, Legal 3; Product Team steward survey, Go-to-Market 18).
10. For a recruiting partner who will handle personal data, the vendor security check is held here and, with the privacy impact check, is a condition of engaging the partner; a partner who fails is not engaged unless the owning team accepts the risk in writing, time-limited and within appetite where the policy allows, or an exception is recorded in Security policy & risk; a changed requirement starts a re-check (Business Support steward survey, People Enablement 10, as amended).
11. The vendor security check is held here, and only here: the evidence is checked and the result signed off in Security policy & risk. Vendor security requirements guidance (Vendor management advice) explains the requirements, helps work out which evidence to gather and reads the signed-off result; it produces no check result and approves or declines none ("The vendor check is held here and Vendor security requirements guidance only explains it"; The Board, 10 December 2026, C-27; Q-100 option (a)).
12. A Product Team that asks gets the signed-off result back on its own row, as advice before its choice and not an approval of the purchase; its contract request does not wait on the result as a precondition ("A Product Team receives the signed-off result as advice before its choice"; Q-100).
13. A vendor that receives no personal or restricted data is checked by a self-declaration only, recorded with the purchase; a renewal is re-checked only if what the vendor receives or reaches has changed, 24 months have passed, or an incident has occurred (The Board, 10 December 2026, P-13; policy content, draft; "A vendor that receives no personal or restricted data is checked by a self-declaration" and "A renewal is re-checked only when something has changed", added in the fourth open register, bss4-033).
14. The Security risk architect signs off each check; the Privacy officer contributes where personal data is involved (The Board, 10 December 2026, R-11; "The Security risk architect signs off each check, with the Privacy officer where personal data is involved", added in the fourth open register, bss4-033).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted requirement is to be relied on and the Security risk architect has not approved it | `bss.not-ready.vendor-security-requirements-not-approved` | The draft is applied to nothing; what was already published still stands (guarantee 2) | Takes the draft to approval; uses what is published meanwhile |
| *Proposed.* The Security risk architect declines a drafted requirement | `bss.declined.vendor-security-requirements-draft-not-accepted` | The draft does not stand; what was already published still stands. Open: what happens beyond a new draft | Changes the draft and proposes it again |
| An assessment is asked for and the vendor's evidence has not been provided | `bss.not-ready.vendor-evidence-not-provided` | Nothing is assessed on a guess (precondition 2) | Provides the evidence, then asks again |
| An assessment result is to be relied on and the Security risk architect has not approved it | `bss.not-ready.vendor-assessment-result-not-approved` | No result is passed on (guarantee 2) | Waits for the approval |
| *Proposed.* The Security risk architect declines a proposed assessment result | `bss.declined.vendor-assessment-result-not-accepted` | No result is passed on. Open: what happens beyond a new assessment | Has the evidence assessed again |
| *Proposed.* A vendor is to be assessed, or a contract's requirements identified, and no published requirement covers the matter | `bss.not-found.no-vendor-security-requirement-published` | No requirement is stated that has not been published as one (guarantees 2 and 5) | Raises the need with the Security risk architect |
| *Proposed.* It cannot be told whether the vendor's evidence is of a kind that may be relied on | `bss.undecided.vendor-evidence-acceptable` | Open | Stops and raises the open question (entry, open question 4) |
| A vendor does not meet a requirement and the risk is to be accepted above appetite, or not in writing, or without a time limit | `bss.declined.security-risk-acceptance-outside-appetite` | The result stands as approved (guarantee 3); the risk is not accepted (guarantee 9) | The owning team asks for an exception in Security policy & risk, puts a compensating control in place, or does not buy |
| The requirements are asked for a customer or partner contract, where the counterparty is not a vendor | `bss.declined.vendor-security-requirements-for-vendors-only` (replaces `bss.undecided.vendor-security-requirements-for-non-vendor-contract`, settled by Legal 2) | Nothing is identified or assessed for that contract; Business Support's published security and privacy policies still apply to it as conditions of signature where its contract type calls for them (Legal 2) | Takes the contract to Contract support without vendor security requirements |
| *Proposed.* The requirements, a request or a result are to pass to or from a subdomain or team that no context-map row links to Security policy & risk for it | `bss.undecided.vendor-security-requirements-handover-message` | Open | Stops and raises the open question (open question 2) |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 4.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Privacy requirements for vendors"; this capability sets no privacy requirement.
- Graph mode reason ("a role approves the requirements and each assessment result"; candidate): guarantee 2 and the four approval errors. Not a catalog rule.
- Business Support domain map, Legal, Contract support ("Drafting and negotiating customer, partner and vendor contracts"): guarantee 6. Not a catalog rule of this domain.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`, and (last three rows) the edges confirmed for the vendor-check move (The Board, 10 December 2026, C-27 and C-31 option B; Q-067).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/vendor-security-requirements` | Stage 1 (intake of the contract request) before stage 3 |
| `bss:capability/contract-template-maintenance` | precedes | `bss:capability/vendor-security-requirements` | Stage 2 (choice of a starting template) before stage 3 |
| `bss:capability/vendor-security-requirements` | parallel_with | `bss:capability/legal-constraint-explanation` | Both at stage 3; no source orders them |
| `bss:capability/vendor-security-requirements` | parallel_with | `bss:capability/trade-compliance-advice` | Both at stage 3; no source orders them |
| `bss:capability/vendor-security-requirements` | parallel_with | `bss:capability/privacy-requirements-publication` | Both at stage 3; no source orders them |
| `bss:capability/vendor-security-requirements` | precedes | `bss:capability/contract-drafting` | Stage 3 before stage 4; the results reach drafting as recommended terms (Data Management & Security 12). Not `requires`: the team decides what it adopts |
| `bss:capability/data-classification` | precedes | `bss:capability/vendor-security-requirements` | The classification sets which requirements apply (Data Management & Security 12). Now in the graph |
| `bss:capability/vendor-security-requirements` | precedes | `bss:capability/purchase-requirements-definition` | Stage 3 before stage 4 |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements` | Stage 2 before stage 3 of the two recruiting-partner journeys. The partners to check come from the search, but a team may name a vendor itself, so not `requires` (C-31 item 2; in the graph) |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-security-requirements` | `external-training-programme-adoption` stage 2 before 3; `external-programme-adoption` stage 1 before 2. A judgment that no provider fits needs no check (Q-101), so not `requires` (C-31 item 2; in the graph) |
| `bss:capability/vendor-security-requirements` | precedes | `bss:capability/vendor-selection-guidance` | The check before the vendor choice the guidance supports; redrawn from `vendor-security-requirements-guidance`, which no longer holds the check (third open register, bss3-021 option A). Not `requires`. In the graph |
| `bss:capability/vendor-security-requirements` | parallel_with | `bss:capability/data-protection-impact-checks` | The security and privacy checks run side by side at stage 3 of `bss:journey/recruiting-partner-engagement`; redrawn from the guidance capability (bss3-021 option A). The optional extra edge stays out (C-31 B). In the graph |
| `bss:capability/vendor-security-requirements` | precedes | `pt:capability/team-vendor-management` | `pt:journey/product-purchase-to-payment`: the check before the team's vendor choice; re-pointed from `vendor-security-requirements-guidance`, which no longer holds the check (Q-067; C-27). Not `requires`: the result is advice |

## Links

- Capability entry: [`../capabilities/vendor-security-requirements.md`](../capabilities/vendor-security-requirements.md)
- Specification: [`../specifications/vendor-security-requirements.feature`](../specifications/vendor-security-requirements.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 12 (7 December 2026). Business Support domain map, Scope decisions, "Data management & security" and "Procurement"; Decisions from review, "Who buys, and who advises?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-vendor-management-vendor-security-requirements.md`](security-policy-risk-to-vendor-management-vendor-security-requirements.md), written with this contract for the row "vendor security requirements" (it now also carries the signed-off result, read-only, bss3-024); [`security-policy-risk-to-purchasing-outside-services-vendor-check.md`](security-policy-risk-to-purchasing-outside-services-vendor-check.md), for a Product Team's vendor check (bss3-024). No contract exists towards Contract support, the Management Team's Procurement or the Technical Team.

## Open questions

1. Decided (Business Support steward survey, Legal 2; confirmed 10 December 2026 under The Board's point 16): vendor security applies to vendors only, so the capability does not apply to a customer or partner contract whose counterparty is not a vendor; such a request is declined with `bss.declined.vendor-security-requirements-for-vendors-only` (new) and `bss.undecided.vendor-security-requirements-for-non-vendor-contract` is retired (entry, open question 1). Precondition 4 and guarantee 5 are written for a vendor contract only.
2. No context-map row carries the requirements, a request for an assessment or a result between Security policy & risk and Contract support or the Technical Team (entry, open question 2). For a Product Team it is decided (second confirmation cycle, 10 December 2026, Q-100; The Board's C-27): a two-way row Purchasing & outside services to Security policy & risk carries the request and the vendor's evidence in and the signed-off result back, as advice. Its cross-domain contract is now written (third open register, bss3-024): [`security-policy-risk-to-purchasing-outside-services-vendor-check.md`](security-policy-risk-to-purchasing-outside-services-vendor-check.md), with the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved`. The inbound request and evidence still have no event id (the Product Team's to name). For the Management Team's Procurement it is decided (open register mgmt-073 and bss-041, 9 December 2026) that two links run into Procurement, from Security policy & risk (the security check) and from Privacy & data protection (the privacy check), carrying the requirements and the assessment result before the buying choice as advice and not an approval gate; the rows are drawn by the cartographer. No cross-domain contract was written for these.
3. Decided (Legal 3): what follows when a vendor does not meet a requirement (guarantee 9). Still open for a recruiting partner: no operation starts the re-check when a requirement changes, and no error code is defined for a failed check as a condition of engaging.
4. Which evidence is acceptable, and whether it holds personal data (entry, open questions 4 and 9).
5. Decided (Data Management & Security 12): the check comes before the team's choice, and the data classification sets which requirements apply. The contract journey's stages are to be brought in line (entry, open question 5).
6. Decided (The Board, 10 December 2026, C-27; Q-100 option (a)): this capability holds the assessment and the Security risk architect signs off its result (guarantee 11); the guidance capability keeps explanation, help gathering evidence and the read-only `read-vendor-check-result`, and its check operations and its event `vendor-check-result` are removed. The five journey stages that carry out the check gain a `uses` edge to this capability (C-27). Which role signs off stays a role question (Management open question 13).
7. No requirement and no security policy is written yet, so preconditions 1 and 3 cannot hold today (entry, open question 10).
8. Whether a statement of the requirements that bear on one contract needs the Security risk architect's approval. The graph names approval for "the requirements and each assessment result" only, so this contract asks none for it.
9. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), industry standard or customer commitment obliges Durion to set or check security requirements for its vendors. The RAG holds nothing on it.
10. Decided (The Board, 10 December 2026, P-13, bss3-060): a vendor or provider that receives no personal or restricted data gets a light check, a self-declaration recorded with the purchase; a renewal is re-checked only on a change in what the vendor receives or reaches, after 24 months, or after an incident (guarantee 13). The open code that once stood for this question was retired in the fourth open register (bss4-022); this contract cites it no longer (fifth open register, bss5-014).
