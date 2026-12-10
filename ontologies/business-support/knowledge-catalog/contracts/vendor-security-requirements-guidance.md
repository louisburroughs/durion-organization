---
id: bss:catalog/contract/vendor-security-requirements-guidance
status: draft
steward: TBD
version: 0.1.0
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
---

# Vendor security requirements guidance: capability contract

Promises a team that asks an explanation of the published security requirements a vendor must meet, and, where it asks for a check, a result of how the vendor's evidence stands against them that a role has approved before the team receives it. It sits in Vendor management advice. It explains and checks; it sets no requirement, chooses or refuses no vendor and approves or refuses no purchase. Written for `bss:journey/recruiting-partner-engagement`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for an explanation or a check | That a team asks which requirements a vendor must meet, or asks for help checking a vendor | The team that asks. Open: no context-map row carries it from a Product Team to Vendor management advice (Open question 3). In this journey the check runs for every recruiting partner the team would engage who handles personal data (People Enablement 10) | no | always |
| The data classification | The classification of the data the vendor will handle, which sets which vendor security requirements apply (Data Management & Security 12) | Data governance & stewardship (`bss:capability/data-classification`) | no | always |
| The vendor and what it will handle | Which vendor is considered, and for what purchase; in this journey, a recruiting partner that will handle candidate data | The team that asks; in this journey the fitting partners come from Recruiting partner sourcing (`bss:capability/recruiting-partner-search`) | no. Whether a vendor can be one person is not recorded (Open question 7) | always |
| The published vendor security requirements | The security requirements vendors must meet, as published | Security policy & risk, over the row "vendor security requirements" (cross-domain contract exists) | no | always |
| The vendor's evidence | What the vendor shows about its security | The team that asks; no external-party row links a vendor to this subdomain. Open: which evidence is acceptable (Open question 4) | Open: assumed no (Open question 7) | when a vendor is checked |
| Vendor security checklist | The checklist kept for self-service use (graph, Procurement guidance curator's contribution) | Vendor management advice. Not written | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Explanation of the requirements that apply | Which published vendor security requirements apply to the vendor and what they ask | The team that asked | no |
| The approved result of the vendor check | Which published requirements the vendor's evidence meets and what is missing | The team that asked | no (subject to Open question 7) |
| The record of the approval | That a role approved the result before it was passed on | Vendor management advice | no |

Whether a result also passes to Security policy & risk (for a risk assessment or a non-conformance) or to Privacy & data protection is Open: no context-map row carries it (Open question 4).

## Preconditions

1. A team has asked for the explanation or the check (scenarios "A team is told which published requirements apply to a vendor and what they ask" and "The result of a vendor check reaches the team only once it is approved"). The request is the team's; it is an input fact, never something this capability approves. For a recruiting partner who handles personal data the check is a condition of engaging the partner (People Enablement 10), so the team asks for it before it engages one.
2. Vendor security requirements have been approved and published (specification, Background); made true by Vendor security requirements (`bss:capability/vendor-security-requirements`, Security policy & risk), which is not a capability of this journey.
3. For a check: the team has named the vendor and provided the vendor's evidence (scenario "The result of a vendor check reaches the team only once it is approved").

## Guarantees

1. The team receives an explanation of the published requirements that apply, stated as published. Scenario: "A team is told which published requirements apply to a vendor and what they ask".
2. No security requirement is set, changed or waived, and a draft is never treated as a requirement. Same scenario; cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions.
3. No result of a vendor check reaches the team until a role has approved it. Scenario: "The result of a vendor check reaches the team only once it is approved".
4. An approved result says which published requirements the vendor's evidence meets and what is missing. Same scenario.
5. A result chooses or refuses no vendor and approves or refuses no purchase; the decision about the vendor is the team's; no order is placed, nothing is paid and the team is charged nothing. Scenario: "A result is not a purchase decision".
6. A result covers the published vendor security requirements only; it sets and checks no privacy requirement. Scenario: "Privacy requirements are not set or checked by this guidance".
7. The requirements explained or checked against are those the data classification makes apply. Scenario: "The data classification sets which requirements apply". Data Management & Security 12.
8. The approved result reaches the team before it chooses the vendor. Scenario: "The check comes before the team's choice". Data Management & Security 12; for the Management Team's own purchases the check is a condition of signature and a failed check returns the purchase to selection (Shared Operations 6).
9. For a recruiting partner who handles personal data, the result is stated as a condition of engaging the partner: a partner whose check is not met is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite; otherwise another partner is sought; a changed requirement starts a re-check. Scenarios: "A recruiting partner who handles personal data is engaged only after the check"; "A recruiting partner who fails the check is engaged only on a written risk acceptance or a recorded exception"; "A changed requirement starts a re-check of a recruiting partner". People Enablement 10. The acceptance and the exception are the owning team's and Security policy & risk's, never this capability's.
10. For any vendor, a result of "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. The result is signed off, not the purchase; this capability chooses none of the three for the team. Scenario: "A vendor that does not meet a requirement is a risk the owning team handles". decisions-steward-survey.md, Legal 3.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A requirement is to be explained or checked against and it is still a draft | `bss.not-ready.vendor-security-requirements-not-approved` (existing) | The draft is explained as nothing and applied to no vendor (guarantee 2) | Uses what is published; waits for the approval |
| No published requirement covers the vendor or the matter (precondition 2) | `bss.not-found.no-vendor-security-requirement-published` (existing) | No requirement is stated that has not been published as one (guarantees 1 and 2) | Raises the need with the Security risk architect |
| A check is asked for and the vendor's evidence has not been provided (precondition 3) | `bss.not-ready.vendor-evidence-not-provided` (existing) | Nothing is checked on a guess | Provides the evidence, then asks again |
| A result is to be relied on and no role has approved it | `bss.not-ready.vendor-check-result-not-approved` | No result is passed on (guarantee 3) | Waits for the approval |
| The approving role declines a proposed result | `bss.declined.vendor-check-result-not-accepted` | No result is passed on. Open: what happens beyond a new check | Has the evidence checked again |
| The capability is asked whether the team may buy from the vendor, or to choose or refuse it | `bss.declined.vendor-check-is-not-a-purchase-decision` | No vendor is chosen or refused and no purchase approved or refused (guarantee 5) | The team decides, with the result in hand |
| It cannot be told whether the vendor's evidence is of a kind that may be relied on | `bss.undecided.vendor-evidence-acceptable` (existing) | Open | Stops and raises the open question (Open question 4) |
| A request, the vendor's evidence or a result is to pass to or from a subdomain or team no context-map row links for it | `bss.undecided.vendor-security-requirements-handover-message` (existing) | Open | Stops and raises the open question (Open questions 3 and 4) |
| The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 5 |
| A result is looked for and none exists for the vendor | `bss.not-found.no-vendor-check-result` | Nothing is returned as a result | Asks for a check |

No longer errors (second open register, point 16, confirmed 10 December 2026; both codes retired):

- A vendor does not meet a requirement and the team asks what it must do: the team handles the risk by an exception in Security policy & risk, a compensating control, or not buying (guarantee 10; Legal 3). `bss.undecided.vendor-non-conformance-handling` is not used here.
- Which capability holds the vendor check: it is held in Security policy & risk, by Vendor security requirements (`bss:capability/vendor-security-requirements`), which assesses the vendor against versioned requirements and signs off the result, not the purchase (decisions-steward-survey.md, Legal 3; open register bss-041, for a recruiting partner). `bss.undecided.vendor-check-holder` is not used here. Which role approves is a role question, parked with the role items in Management open question 13. What this settlement leaves for this contract is Open question 1.

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 5 and the declined error `vendor-check-is-not-a-purchase-decision`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 6.
- Cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions: guarantees 1 and 2. Not a catalog rule.
- Graph mode reason ("a role approves each assessment"; candidate): guarantee 3 and the two approval errors. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/recruiting-partner-engagement` only. Precondition 2 rests on `bss:capability/vendor-security-requirements`, which this journey does not use, so no edge to it is reported here.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3. The partners to check come from the search, but a team may name a vendor itself, so not `requires` |
| `bss:capability/vendor-security-requirements-guidance` | parallel_with | `bss:capability/data-protection-impact-checks` | Same stage 3; no source orders them or joins their results (Open question 6) |
| `bss:capability/vendor-security-requirements-guidance` | precedes | `bss:capability/vendor-selection-guidance` | Stage 3 before stage 4. The check comes before the choice (Data Management & Security 12), but the choice is the team's (Team vendor management), not this guidance's, so not `requires` |
| `bss:capability/vendor-security-requirements-guidance` | precedes | `pt:capability/team-vendor-management` | Stage 3 before stage 4, "Choice of partner by the team" |

## Links

- Capability entry: [`../capabilities/vendor-security-requirements-guidance.md`](../capabilities/vendor-security-requirements-guidance.md)
- Specification: [`../specifications/vendor-security-requirements-guidance.feature`](../specifications/vendor-security-requirements-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: none recorded on this capability. Business Support domain map, Scope decisions, "Procurement" and "Data management & security"; Decisions from review, "Who buys, and who advises?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-vendor-management-vendor-security-requirements.md`](security-policy-risk-to-vendor-management-vendor-security-requirements.md), over the row "vendor security requirements" (exists; this capability is its customer side). Towards a Product Team: "sourcing and vendor advice", realized by [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (exists; its "Vendor advice" line is Open and its row names another subdomain), and "Vendor management advice", which carries the security part of supplier-risk guidance and the checklist out to the team (open register bss-022), realized by [`vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](vendor-management-to-purchasing-outside-services-vendor-management-advice.md) (second open register bss2-051).

## Open questions

Questions 1 and 6 are for the steward (the answer would change a stage, a capability's owner or a specification outcome); question 2 was settled by the steward survey; the rest are parked.

1. Settled where the check sits (Legal 3; open register bss-041): in Security policy & risk, by Vendor security requirements, which signs off the result. Not yet carried through, and listed for the steward (second open register, confirm-apply notes of `bss-procurement-advisory`): this contract, its specification ("The result of a vendor check reaches the team only once it is approved") and its tool design (propose-, approve-, decline- and read-vendor-check-result, and the event `vendor-check-result`) still describe a check prepared and approved here. Whether those parts are removed, leaving this capability the explanation of the requirements and the checklist, or kept as the team-facing side of the check held there, changes stage 3 of `bss:journey/recruiting-partner-engagement` and the other journeys that use this capability for a check; it needs agreement from `bss-data-management-security`. Which role approves is a role question (entry, open question 1).
2. Settled: the check comes before the team's choice (guarantee 8; Data Management & Security 12); for a recruiting partner who handles personal data it is a condition of engaging the partner (guarantee 9; People Enablement 10); for the Management Team's own purchases a condition of signature (Shared Operations 6). Whether the team's choice (`pt:capability/team-vendor-management`) `requires` the result waits for the holder of the check (question 1).
3. Settled in part: the row "Vendor management advice" carries the security part of supplier-risk guidance and the checklist out to a Product Team (bss-022; contract written, bss2-051). No row carries a request or evidence from a Product Team, or anything between Vendor management advice and the Technical Team or the Management Team (entry, open question 3).
4. Settled (Legal 3): what follows a result of "not met" (guarantee 10). Still open: which evidence is acceptable, and no row carries a result on to Security policy & risk (entry, open question 4).
5. Which teams may ask (entry, open question 5).
6. How the security check and the privacy impact check at stage 3 relate: one result to the team or two, and whether either waits for the other (entry, open question 6).
7. Whether a vendor's evidence holds personal data, and whether a vendor can be one person (entry, open question 7).
8. No requirement and no security policy is written yet, so precondition 2 cannot hold today (`bss:catalog/contract/vendor-security-requirements`, open question 7); how a changed requirement becomes known here (entry, open question 8).
9. The record of a check, the service level and the vendor security checklist (entry, open question 9).
10. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), standard or customer commitment obliges Durion to check a vendor's security, in particular a vendor that handles candidates' personal data. The RAG holds nothing on it.
