---
id: mgmt:catalog/contract/pre-employment-background-check
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/pre-employment-background-check
graph_nodes: [mgmt:capability/pre-employment-background-check]
sources:
  - mgmt:catalog/capability/pre-employment-background-check
  - mgmt:catalog/specification/pre-employment-background-check
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/research-note-background-checks
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-091)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-092)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-43, mgmt3-083)
---

# Pre-employment background check: capability contract

Promises new-hire intake one answer about a selected person, whether the published condition that calls for a background check is met, and nothing more. The capability was accepted in approval round 3. It does not approve or decline the hire.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The selected hire | The selected person's identity, as needed for the check. Open: which facts (entry, open question 1) | New-hire intake (Talent acquisition); held in Employment & separation (candidate placement) | yes | always |
| The published condition that calls for the check | What the check tests and may cover | Conditions of employment publication (Talent acquisition) | no | always |
| *Proposed.* The person's part in the check | Open: what the law requires of and for the person (entry, open questions 1 and 11; US federal and state first, then Canada) | The selected person | yes | Open |
| The provider's findings | What an outside screening provider reports | A screening provider, an external party on the Management context map through an anti-corruption layer from Employment & separation (open register mgmt-091; Management context map, external parties, "Screening provider (background check)"), bought by Procurement, subject to the vendor security and privacy checks and the sanctions check as conditions of signature | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome of the background check | Whether the published condition is met (met / not met). The findings themselves do not leave the holding subdomain | New-hire intake (Talent acquisition) | yes |

## Preconditions

1. A team has handed over the person it has selected (`mgmt:capability/new-hire-intake`, receipt; Management journey, stage 1).
2. A background check is a published condition of employment (`mgmt:capability/conditions-of-employment-publication`; specification, every scenario). It is an example in the decision, not yet a published condition (entry, open question 2).
3. The check sits only in Human Resources, after selection; preliminary screening by Business Support never includes it (decision "Where does a background check on a hire sit?").
4. The selected person has accepted the conditional offer of employment (open register mgmt-094; entry, "Starts when").

## Guarantees

1. Intake is told that the condition is met when the check finds it met ("A met condition is reported to intake").
2. Intake is told that the condition is not met when the check finds it unmet; the decline itself is intake's, on that condition ("An unmet condition is reported to intake, which declines on that condition").
3. A finding that no published condition covers is not a ground to decline, and the choice of person remains the team's ("A finding outside the published conditions is not a ground to decline").
4. The outcome is reported before any employment agreement is prepared (decision "Do the checks and the approval of a hire come before or after the employment agreement?").
5. Check results are never recorded in this repository (entry, "Rules it depends on").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No published condition calls for a background check | `mgmt.not-ready.no-published-condition` | No check is started and the hire is not tested on it (conditions specification, "Only a published condition can be tested at intake") | Intake proceeds on the conditions that are published |
| The check finds the condition not met | `mgmt.declined.published-condition-not-met` (raised by intake on this outcome) | Intake has been told "not met"; no employment agreement is prepared | See the intake contract |
| *Proposed.* The screening provider cannot deliver, or the check is late | `mgmt.provider-unavailable.background-check-not-delivered` | No outcome is reported, so no approval and no agreement rest on it. Open: what happens to the hire | Open (entry, Exceptions) |
| *Proposed.* The person does not agree to the check, or disputes its result | `mgmt.undecided.background-check-consent-or-dispute` | Open | Stops and raises the open question (entry, open questions 1 and 11) |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions`: precondition 2, guarantees 2 to 4.
- "Personal data stays inside this domain" (Management domain map, Human Resources; no catalog entry): the shape of the output and guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pre-employment background check | requires | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | The check starts only where a published condition calls for one |
| Pre-employment background check | precedes | Employment agreements (`mgmt:capability/employment-agreements`) | The check and the approval come before the agreement (decision; Management journey, stages 3 and 4) |
| Pre-employment background check | parallel_with | Employment eligibility verification (`mgmt:capability/employment-eligibility-verification`) | Neither uses the other's outcome; each reports only to intake |

Intake `triggers` this capability; that edge is in the intake contract.

## Links

- Capability entry: [`../capabilities/pre-employment-background-check.md`](../capabilities/pre-employment-background-check.md)
- Specification: [`../specifications/pre-employment-background-check.feature`](../specifications/pre-employment-background-check.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md)
- Decisions: Management domain map, Decisions from review (4 December 2026): hire approval; order of checks and agreement; "Where does a background check on a hire sit?"
- Cross-domain contracts it relies on: none. Talent acquisition and Employment & separation are in one domain and may share a model; no context-map row exists between them for the hire, and none is needed by the design rules.

## Open questions

1. Settled (open register mgmt-090, mgmt-091, mgmt-092, mgmt-094): the screening provider is an external party bought by Procurement; the check sits in Employment & separation; the employee record holds only the outcome, and the check reports stay in a restricted store inside Human Resources held by Employment & separation under the retention schedule of Records management & retention; the check runs after the conditional offer is accepted. *Settled (third open register, P-43, mgmt3-083, The Board, 10 December 2026):* background-check and other hiring records are kept one year from the record or action (the longest US federal period); a legal hold suspends disposal; only Employment & separation reads the restricted store. US federal only; state and Canadian periods are not checked. Still open: a provider holding results outside Human Resources.
2. *Decided* (open register mgmt-094): conditional offer first; the check starts after the offer is accepted (precondition 4). Still open: whether to add the error `mgmt.not-ready.offer-not-accepted` (not defined in the record).
3. What the team is told when a hire is declined on this condition, given that the outcome is personal data (entry, open question 9).
4. What the law allows and requires is evidenced at US federal and Canadian federal level only (`mgmt:rag/research-note-background-checks`); the US states where people work are not listed. Evidence, not legal advice.
