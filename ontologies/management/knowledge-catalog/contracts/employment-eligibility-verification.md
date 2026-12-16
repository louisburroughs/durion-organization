---
id: mgmt:catalog/contract/employment-eligibility-verification
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/employment-eligibility-verification
graph_nodes: [mgmt:capability/employment-eligibility-verification]
sources:
  - mgmt:catalog/capability/employment-eligibility-verification
  - mgmt:catalog/specification/employment-eligibility-verification
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/research-note-employment-eligibility
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-092)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-43, mgmt3-083)
---

# Employment eligibility verification: capability contract

Promises new-hire intake one answer about a selected person, whether the published condition on the right to work in the jurisdiction is met, after the offer is accepted and before the hire approval and the employment agreement (open register mgmt-094). It does not approve or decline the hire.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The selected person, with the conditional offer accepted | The selected person's identity, and that the person holds an accepted offer conditional on the published conditions (conditional offer first; open register mgmt-094) | New-hire intake (Talent acquisition); held in Employment & separation | yes | always |
| That the offer is accepted | A fact about the hire. The Management Team makes the offer, in Talent acquisition, on the team's selection (decision of 4 December 2026) | Offer of employment (Talent acquisition; proposed capability), through new-hire intake | yes | always |
| The published condition on the right to work | What the verification tests | Conditions of employment publication (Talent acquisition) | no | always |
| The jurisdiction where the person will work | The place the right to work is tested for. Open: the US states are not listed | Open: the work-location record sits in Employment & separation | yes | always |
| *Proposed.* Evidence of the right to work | Evidence of the right to work in that jurisdiction. Open: what the law requires, and whether a person must examine it (entry, open questions 1 and 5) | The selected person | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome of the verification | Whether the published condition is met (met / not met), and nothing else. The verification record stays in the holding subdomain | New-hire intake (Talent acquisition) | yes |

## Preconditions

1. The right to work in the jurisdiction is a published condition of employment (`mgmt:capability/conditions-of-employment-publication`; specification, first two scenarios). It is an example in the decision, not yet a published condition (entry, open question 2).
2. New-hire intake has received the selected person (`mgmt:capability/new-hire-intake`). Eligibility is verified after the offer is accepted and before the hire approval and the employment agreement (open register mgmt-094); the hire is approved on the published conditions only, once the results are in.
3. The selected person has accepted the offer (same scenario; decision "When is employment eligibility verified ...?"). The offer is the Management Team's, made in Talent acquisition on the team's selection (decision "Who makes the offer to the person a team has selected: the team or the Management Team?"; `mgmt:capability/offer-of-employment`, proposed capability).

## Guarantees

1. Intake is told that the condition is met when the verification finds it met ("A met condition is reported to intake").
2. Intake is told that the condition is not met when the verification finds it unmet; the decline is intake's, on that condition ("An unmet condition is reported to intake, which declines on that condition").
3. The result says only whether the published condition is met, and the choice of person remains the team's ("The verification does not weigh the team's choice of person").
4. Eligibility is verified after the offer is accepted and before the hire approval and the employment agreement; the approval and the agreement follow the outcome ("Eligibility is verified after the offer is accepted and before the hire is approved"; open register mgmt-094).
5. Verification records are never recorded in this repository (entry, "Rules it depends on").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No published condition calls for the verification | `mgmt.not-ready.no-published-condition` | No verification is started and the hire is not tested on it | Intake proceeds on the conditions that are published |
| The offer is not accepted yet | `mgmt.not-ready.offer-not-accepted` | No verification is started | Waits for the acceptance |
| The verification finds the condition not met, *Proposed:* or cannot be completed | `mgmt.declined.published-condition-not-met` (raised by intake on this outcome) | Intake has been told "not met". Intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no employment agreement is prepared and nothing is handed to the team (open register mgmt-095) | The team is told the hire does not proceed; its hiring journey returns to selection, then sourcing (Product Team route) |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions` (points 2, 3 and 5): preconditions 1 to 3, guarantees 2 to 4.
- "Hiring must be lawful" (Management context map, Compliance to Talent acquisition; no catalog entry): the condition this capability tests.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): the shape of the output and guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Employment eligibility verification | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | It verifies a person intake has received, and intake approves the hire on the published conditions only once the outcome is in (open register mgmt-094) |
| Employment eligibility verification | requires | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | It starts only where a published condition calls for it |
| Employment eligibility verification | requires | Offer of employment (`mgmt:capability/offer-of-employment`; proposed capability) | It starts only after the offer is accepted (precondition 3; decisions of 4 December 2026) |
| Pre-employment background check (`mgmt:capability/pre-employment-background-check`) | parallel_with | Employment eligibility verification | Written in the graph edge's direction. Neither uses the other's outcome; each reports only to intake |
| Employment eligibility verification | precedes | Employment agreements (`mgmt:capability/employment-agreements`) | The checks and the approval come before the agreement (open register FINAL-SET mgmt-094, conditional offer first); replaces the earlier row in the agreements contract that had the opposite order |

## Links

- Capability entry: [`../capabilities/employment-eligibility-verification.md`](../capabilities/employment-eligibility-verification.md)
- Specification: [`../specifications/employment-eligibility-verification.feature`](../specifications/employment-eligibility-verification.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md)
- Decisions: Management domain map, Decisions from review (4 December 2026), "When is employment eligibility verified, given that the other checks come before the employment agreement?" and "Who makes the offer to the person a team has selected: the team or the Management Team?"; open register mgmt-090, mgmt-092, mgmt-093, mgmt-094 and mgmt-095; third open register P-43.
- Cross-domain contracts it relies on: none (Talent acquisition and Employment & separation are in one domain).

## Open questions

1. Settled (open register mgmt-095): when eligibility is not verified, intake declines the hire on that published condition, the conditional offer lapses, no agreement is prepared and nothing is handed to the team. `mgmt.undecided.eligibility-unverified-after-agreement` is retired once no contract or tool design cites it (mgmt-099 rule). The legal effect on an offer already accepted is evidence, not decided here.
2. What the law requires of the employer is evidenced at US federal and Canadian federal level only (`mgmt:rag/research-note-employment-eligibility`; evidence, not legal advice). The US states where people work are not listed. Work outside the US and Canada would need its own rule.
3. Settled in part (open register mgmt-090, mgmt-092, mgmt-093): the employee record holds only the outcome; verification documents stay in a restricted store inside Human Resources held by Employment & separation; the capability stays in Employment & separation; a transfer or member exchange needs no verification, and every journey reaching intake for a person new to Durion as an employee uses it. *Settled (third open register, P-43, mgmt3-083, The Board, 10 December 2026):* each record is kept for the longest US federal period for it: Form I-9 until three years after hire or one year after employment ends, whichever is later; other hiring records one year from the record or action. A legal hold suspends disposal. Only Employment & separation reads the restricted store. US federal only: state and Canadian periods are not checked (E-01 parked), and the evidence behind the figures is still to be added (E-05).
4. What Compliance tracks and reports about verifications, never as individual data (entry, open question 7).
