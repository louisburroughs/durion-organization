---
id: bss:catalog/contract/vendor-security-requirements-guidance
status: accepted
steward: bss:role/vendor-security-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/vendor-security-requirements-guidance
graph_nodes: [bss:capability/vendor-security-requirements-guidance]
sources:
  - bss:catalog/capability/vendor-security-requirements-guidance
  - bss:catalog/specification/vendor-security-requirements-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements
  - bss:catalog/contract/vendor-security-requirements
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (bss-041)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100, Q-067)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27, C-28, C-31)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-021, bss3-022, bss3-023, bss3-024, R-11)
---

# Vendor security requirements guidance: capability contract

Promises a team that asks an explanation of the published security requirements a vendor must meet and of the vendor security checklist, help working out which evidence to gather for the vendor check, and an explanation of a check result once Security policy & risk has signed it off. It sits in Vendor management advice. It explains; it checks nothing, produces, approves or declines no check result, sets no requirement, chooses or refuses no vendor and approves or refuses no purchase. The vendor check is held in Security policy & risk by Vendor security requirements (`bss:capability/vendor-security-requirements`), which signs off the result (Legal 3; bss-041; second confirmation cycle, Q-100 option (a) and C-27 A, 10 December 2026). Written for `bss:journey/recruiting-partner-engagement`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for an explanation | That a team asks which requirements a vendor must meet, which evidence to gather, or what a signed-off result means | *Proposed:* The team that asks. Open: no context-map row carries it from a Product Team to Vendor management advice (Open question 3). The request for the check itself goes to Security policy & risk (Q-100) | no | always |
| The data classification | The classification of the data the vendor will handle, which sets which vendor security requirements apply (Data Management & Security 12) | Data governance & stewardship (`bss:capability/data-classification`) | no | always |
| The vendor and what it will handle | Which vendor is considered, and for what purchase; in this journey, a recruiting partner that will handle candidate data | The team that asks; in this journey the fitting partners come from Recruiting partner sourcing (`bss:capability/recruiting-partner-search`) | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 7) | always |
| The published vendor security requirements | The security requirements vendors must meet, as published | Security policy & risk, over the row "vendor security requirements" (cross-domain contract exists) | no | always |
| The signed-off result of the vendor check | Which published requirements the vendor's evidence meets and what is missing, as signed off in Security policy & risk | Security policy & risk (`bss:capability/vendor-security-requirements`); read here, never made here (Q-100). Signed off by the Security risk architect (R-11). Carried read-only by the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved` on the existing "vendor security requirements" contract, with no second contract (third open register bss3-024) | no (subject to Open question 7) | only to explain a result |
| *Proposed.* Vendor security checklist | The checklist kept for self-service use (graph, Procurement guidance curator's contribution) | Vendor management advice. Not written | no | Open |

The vendor's evidence is no longer an input here: the team gives it to Security policy & risk with its request for the check, on the two-way row Purchasing & outside services to Security policy & risk (Q-100; drawn by the cartographer).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Explanation of the requirements that apply | Which published vendor security requirements apply to the vendor and what they ask | The team that asked | no |
| Which evidence to gather | What the published requirements ask a vendor to show, so the team can gather it for the check | The team that asked | no |
| Explanation of a signed-off result | What the result signed off in Security policy & risk says, explained to the team | The team that asked | no (subject to Open question 7) |

This capability passes no result anywhere: the signed-off result reaches the team from Security policy & risk.

## Preconditions

1. A team has asked for the explanation (scenario "A team is told which published requirements apply to a vendor and what they ask"). The request is the team's; it is an input fact, never something this capability approves.
2. Vendor security requirements have been approved and published (specification, Background); made true by Vendor security requirements (`bss:capability/vendor-security-requirements`, Security policy & risk), which is not a capability of this journey.
3. To explain a result: Security policy & risk has signed off a result of the check for the vendor (scenario "A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk"); made true by `bss:capability/vendor-security-requirements`.

## Guarantees

1. The team receives an explanation of the published requirements that apply, stated as published. Scenario: "A team is told which published requirements apply to a vendor and what they ask".
2. No security requirement is set, changed or waived, and a draft is never treated as a requirement. Same scenario; cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions.
3. No vendor is checked here and no check result is produced, approved or declined here; a team that asks whether a vendor meets the requirements is told which evidence the requirements ask for and pointed to the check in Security policy & risk. Scenario: "A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk". Legal 3; bss-041; Q-100.
4. A result is explained only once Security policy & risk has signed it off, and as signed off: it is never changed, re-approved or relayed here. Same scenario.
5. Neither an explanation nor a signed-off result chooses or refuses a vendor or approves or refuses a purchase; the decision about the vendor is the team's; no order is placed, nothing is paid and the team is charged nothing. Scenario: "A result is not a purchase decision".
6. The explanation covers the published vendor security requirements only; it sets and explains no privacy requirement. Scenario: "Privacy requirements are not set or checked by this guidance".
7. The requirements explained are those the data classification makes apply. Scenario: "The data classification sets which requirements apply". Data Management & Security 12.
8. The team is told that the check comes before its choice of vendor. Scenario: "The check comes before the team's choice". Data Management & Security 12; for the Management Team's own purchases the check is a condition of signature and a failed check returns the purchase to selection (Shared Operations 6).
9. For a recruiting partner who handles personal data, the check is explained as a condition of engaging the partner: a partner whose check is not met is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite; otherwise another partner is sought; a changed requirement starts a re-check. Scenarios: "A recruiting partner who handles personal data is engaged only after the check"; "A recruiting partner who fails the check is engaged only on a written risk acceptance or a recorded exception"; "A changed requirement starts a re-check of a recruiting partner". People Enablement 10. The check, the acceptance and the exception are Security policy & risk's and the owning team's, never this capability's.
10. For any vendor, a result of "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. The result is signed off, not the purchase; this capability chooses none of the three for the team. Scenario: "A vendor that does not meet a requirement is a risk the owning team handles". decisions-steward-survey.md, Legal 3.

## Error behaviour

Codes are defined in [`errors.md`](errors.md). The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A requirement is to be explained and it is still a draft | `bss.not-ready.vendor-security-requirements-not-approved` (existing) | The draft is explained as nothing and applied to no vendor (guarantee 2) | Uses what is published; waits for the approval |
| *Proposed.* No published requirement covers the vendor or the matter (precondition 2) | `bss.not-found.no-vendor-security-requirement-published` (existing) | No requirement is stated that has not been published as one (guarantees 1 and 2) | Raises the need with the Security risk architect |
| A result is to be explained and Security policy & risk has not signed it off | `bss.not-ready.vendor-check-result-not-approved` (existing) | Nothing is explained as a result (guarantee 4) | Waits for the sign-off in Security policy & risk |
| The capability is asked whether the team may buy from the vendor, or to choose or refuse it | `bss.declined.vendor-check-is-not-a-purchase-decision` (existing) | No vendor is chosen or refused and no purchase approved or refused (guarantee 5) | The team decides, with the result in hand |
| *Proposed.* A request or a result is to pass to or from a subdomain or team no context-map row links for it | `bss.undecided.vendor-security-requirements-handover-message` (existing) | Open | Stops and raises the open question (Open question 3) |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 5 |
| *Proposed.* A result is looked for and none has been signed off for the vendor | `bss.not-found.no-vendor-check-result` (existing) | Nothing is returned as a result | Asks for the check in Security policy & risk |

No longer errors here (second confirmation cycle, 10 December 2026; Q-100 option (a)): the check operations left this capability, so a missing piece of evidence (`bss.not-ready.vendor-evidence-not-provided`), evidence of uncertain kind (`bss.undecided.vendor-evidence-acceptable`) and a declined proposed result (`bss.declined.vendor-check-result-not-accepted`) are not raised here. The first two stay in use by `bss:catalog/contract/vendor-security-requirements`, where the check is held; a declined assessment there is `bss.declined.vendor-assessment-result-not-accepted`. `bss.declined.vendor-check-result-not-accepted` is cited by no other contract or tool design and retires (Q-100).

No longer errors (second open register, point 16, confirmed 10 December 2026; both codes retired):

- A vendor does not meet a requirement and the team asks what it must do: the team handles the risk by an exception in Security policy & risk, a compensating control, or not buying (guarantee 10; Legal 3). `bss.undecided.vendor-non-conformance-handling` is not used here.
- Which capability holds the vendor check: it is held in Security policy & risk, by Vendor security requirements (`bss:capability/vendor-security-requirements`), which assesses the vendor against versioned requirements and signs off the result, not the purchase (decisions-steward-survey.md, Legal 3; open register bss-041, for a recruiting partner). `bss.undecided.vendor-check-holder` is not used here. The Security risk architect (`bss:role/security-risk-architect`) signs off, and the Privacy officer contributes where personal data is involved (The Board, third open register R-11, bss3-079, 10 December 2026); neither is a role of this capability. What this left for this contract was carried through in the second confirmation cycle (Open question 1).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 5 and the declined error `vendor-check-is-not-a-purchase-decision`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 6.
- Cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions: guarantees 1 and 2. Not a catalog rule.
- Legal 3 and bss-041 (decisions-steward-survey.md; open register), as carried through by Q-100 option (a) and C-27 A: guarantees 3 and 4. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/recruiting-partner-engagement` only. Precondition 2 rests on `bss:capability/vendor-security-requirements`, and precondition 3 on the result it signs off; under C-27 A that capability is at stage 3 of this journey, but no typed edge between it and this capability is recorded or proposed here.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3, before the explanation of the check (note reworded with Q-067). A team may name a vendor itself, so not `requires` |
| `bss:capability/sourcing-options-advice` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3; not `requires` |

Moved away from this capability (third open register bss3-021, 10 December 2026; Q-067 rule, C-27 A): the edges `precedes` `bss:capability/vendor-selection-guidance` and `parallel_with` `bss:capability/data-protection-impact-checks` (both directions) now start from `bss:capability/vendor-security-requirements`, which holds the check. This capability only explains the check, so it orders nothing; its `uses` at stage 3 stay. The optional edge `sourcing-options-advice` `precedes` `vendor-security-requirements` is not drawn (C-31 B).

The edge to `pt:capability/team-vendor-management` now starts from `bss:capability/vendor-security-requirements` (Q-067; J10).

## Links

- Capability entry: [`../capabilities/vendor-security-requirements-guidance.md`](../capabilities/vendor-security-requirements-guidance.md)
- Specification: [`../specifications/vendor-security-requirements-guidance.feature`](../specifications/vendor-security-requirements-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: decisions-steward-survey.md, Legal 3, Data Management & Security 12 and People Enablement 10; Management decisions-steward-survey.md, Shared Operations 6; open register bss-041; second confirmation cycle Q-100 option (a); The Board, C-27 A, C-28 A and R-11. Business Support domain map, Scope decisions, "Procurement" and "Data management & security"; Decisions from review, "Who buys, and who advises?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-vendor-management-vendor-security-requirements.md`](security-policy-risk-to-vendor-management-vendor-security-requirements.md), over the row "vendor security requirements" (exists; this capability is its customer side). Towards a Product Team: "sourcing and vendor advice", realized by [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (exists; its "Vendor advice" line is Open and its row names another subdomain), and "Vendor management advice", which carries the security part of supplier-risk guidance and the checklist out to the team (open register bss-022), realized by [`vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](vendor-management-to-purchasing-outside-services-vendor-management-advice.md) (second open register bss2-051).

## Open questions

Question 6 is for the steward (the answer would change a stage, a capability's owner or a specification outcome); questions 1 and 2 are settled; the rest are parked.

1. Settled and carried through (second confirmation cycle, 10 December 2026; Q-100 option (a), C-27 A, C-28 A): the check is held in Security policy & risk by Vendor security requirements, which signs off the result (Legal 3; bss-041). The propose-, approve- and decline- operations and the event `vendor-check-result` were removed from the tool design; the read of the signed-off result stays (Q-100, `bss-data-management-security`'s addition). The five stages that carry out the check also `uses` `bss:capability/vendor-security-requirements`, keeping this capability's own `uses` (C-27). The capability's mode moves to AI-autonomous (C-28), with the mode reason in the graph agreed by Business Support (third open register bss3-023). The Security risk architect signs off in Security policy & risk, with the Privacy officer contributing where personal data is involved (R-11, bss3-079).
2. Settled: the check comes before the team's choice (guarantee 8; Data Management & Security 12); for a recruiting partner who handles personal data it is a condition of engaging the partner (guarantee 9; People Enablement 10); for the Management Team's own purchases a condition of signature (Shared Operations 6). The Product Team consumes Security policy & risk's signed-off result as a conditional input of `outside-service-contracting/request-contract`, never a precondition (Q-100, `pt-finance`).
3. Settled in part: the row "Vendor management advice" carries the security part of supplier-risk guidance and the checklist out to a Product Team (bss-022; contract written, bss2-051). The request for a check, the vendor's evidence and the signed-off result travel on the two-way row Purchasing & outside services to Security policy & risk (Q-100), not through this subdomain. No row carries a request for an explanation from a Product Team, or anything between Vendor management advice and the Technical Team or the Management Team (entry, open question 3).
4. Settled (Legal 3): what follows a result of "not met" (guarantee 10). Which evidence is acceptable is now a question of `bss:catalog/contract/vendor-security-requirements`, where the check is held; this capability only names what the published requirements ask for. Whether the row "vendor security requirements" (Security policy & risk to Vendor management advice) also carries a signed-off result to be explained is not stated in its contract (for `bss-data-management-security`).
5. Which teams may ask (entry, open question 5).
6. How the security check and the privacy impact check at stage 3 relate: one result to the team or two, and whether either waits for the other (entry, open question 6). Their `parallel_with` edge now joins `bss:capability/vendor-security-requirements` and `bss:capability/data-protection-impact-checks` (bss3-021), so the question is `bss-data-management-security`'s; it no longer turns on this capability.
7. Whether a vendor's evidence holds personal data, and, since a vendor may be a sole trader recorded by trading name only (C-02, bss5-061), whether such a vendor's evidence is personal data (entry, open question 7).
8. No requirement and no security policy is written yet, so precondition 2 cannot hold today (`bss:catalog/contract/vendor-security-requirements`, open question 7); how a changed requirement becomes known here (entry, open question 8).
9. The record of a check, the service level and the vendor security checklist (entry, open question 9).
10. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), standard or customer commitment obliges Durion to check a vendor's security, in particular a vendor that handles candidates' personal data. The RAG holds nothing on it.
