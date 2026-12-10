---
id: bss:catalog/contract/non-hire-record-disposal
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/non-hire-record-disposal
graph_nodes: [bss:capability/non-hire-record-disposal]
sources: [bss:catalog/capability/non-hire-record-disposal, bss:catalog/specification/non-hire-record-disposal, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)]
---

# Non-hire record disposal: capability contract

Promises that the records Candidate screening support holds of candidates who were not hired are kept for the period the retention schedule sets, then disposed of with evidence. It sits in Candidate screening support. The capability is a proposal in the graph; no domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| End of the hiring | That a team's hiring for a vacancy has finally ended and some candidates were not hired; the vacancy and the reason only (among the reasons, "given up with nobody selected"). Arrives as the team's event `pt:event/member-selection-and-hiring/hiring-ended`, from `pt:operation/member-selection-and-hiring/record-hiring-ended` (second confirmation cycle, Q-113 and C-06), sent only once the team's consensus to end the hiring is in its decision record (third open register, bss3-027) | Membership & hiring (Product Team) | no | always |
| Non-hire records | The records of candidates who were not hired; what they contain is not defined (glossary, "Non-hire record") | Already held in Candidate screening support | yes; held in Candidate screening support | always |
| Retention schedule | How long such records are kept: 2 years from the end of the hiring, unless a legal hold applies (The Board, third open register P-18; draft) | Records management & retention | no | always |
| Legal hold | That a hold covers the records, or has been lifted | Records management & retention | no | when a hold is requested |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Disposal | That the records no longer exist in Candidate screening support | Candidate screening support | no (the fact of disposal, not the records) |
| Evidence of disposal | That disposal took place; its form is Open (entry, open question 2) | Open: no source names who receives it | Open |

## Preconditions

1. A team's hiring has ended (scenario "Records of candidates who were not hired are disposed of when retention ends"); in `pt:journey/member-hiring`, after the selected hire is handed over at stage 6. The hand-over itself is not the end: a hiring ends when the selected person has been taken on (Human Resources' `mgmt:event/new-hire-intake/employee-handed-back`, after eligibility is verified), when nobody is selected and the vacancy is given up, or when the vacancy is withdrawn (Q-113). Every case arrives on the same event, `hiring-ended`, with its reason (third open register, bss3-027).
2. Candidate screening support holds records of candidates who were not hired (same scenario), which is so only where `bss:capability/preliminary-candidate-screening` ran for the role.
3. The retention schedule sets a period for those records (Records management & retention): 2 years from the end of the hiring (P-18).

## Guarantees

1. When the period has passed, the records are disposed of and there is evidence of the disposal (scenario "Records of candidates who were not hired are disposed of when retention ends").
2. Until then the records are kept (scenario "Records are kept until the retention period has passed").
3. Records under a legal hold are not disposed of while it applies, and return to the retention schedule when it is lifted (scenario "A legal hold suspends disposal").
4. Only what Candidate screening support holds is disposed of here. A team disposes of the records it keeps itself, under the same schedule and holds (scenario "The team carries out the rule for the records it keeps itself").
5. The record of the person who was hired is never disposed of here (entry, "Exceptions").
6. Retention starts when `hiring-ended` arrives, whatever its reason, and never before the team's decision not to hire; the records are kept 2 years from then and are then due for disposal, unless a legal hold applies (scenarios "Retention starts when the hiring has ended, whatever the reason" and "Records are kept 2 years from the end of the hiring"; third open register, bss3-027 and P-18).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The retention period has not passed | `bss.not-ready.retention-period-not-passed` | The records are kept | Waits |
| A legal hold covers the records | `bss.declined.records-under-legal-hold` | The records are kept while the hold applies | Waits for Records management & retention to lift the hold |
| Candidate screening support holds no record for that hiring (the team kept its own) | `bss.not-found.no-non-hire-records-held` | Nothing is disposed of here | The team carries out the rule for what it holds |

`bss.undecided.candidate-record-retention-period` is no longer raised here: The Board set the period (third open register, P-18).

## Rules enforced

No rule entry of People Enablement's own. The rules sit in Data Management & Security and are recorded in the domain map, not yet as catalog entries (entry, "Rules it depends on"):

- The retention schedule and legal holds reach everything Durion holds; whoever holds the record carries out the rule (domain map, Records management & retention; Decisions from review): guarantees 1 to 4. Candidate screening support holds applicant records during screening and carries out the disposal of non-hire records itself (steward survey People Enablement 2).
- Who may request a legal hold (domain map, Decisions from review): guarantee 3.
- Records of candidates not hired are kept 2 years from the end of the hiring (never before the decision not to hire), then disposed of, unless a legal hold applies (The Board, third open register P-18, 10 December 2026; draft, marked "needs evidence"): guarantees 1, 2 and 6.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/non-hire-record-disposal` | requires | `bss:capability/preliminary-candidate-screening` | Candidate screening support holds non-hire records only because screening ran |
| `pt:capability/member-selection-and-hiring` | precedes | `bss:capability/non-hire-record-disposal` | Stage 5 before stage 7; who was not hired is known once the team has selected |
| `mgmt:capability/new-hire-intake` | precedes | `bss:capability/non-hire-record-disposal` | The entry starts it "after the selected hire is handed over for employment" (stage 6) |

## Links

- Capability entry: [`../capabilities/non-hire-record-disposal.md`](../capabilities/non-hire-record-disposal.md)
- Specification: [`../specifications/non-hire-record-disposal.feature`](../specifications/non-hire-record-disposal.feature)
- Rules: none in the catalog yet (see Rules enforced).
- Decisions: Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" and "Who may request a legal hold?".
- Cross-domain contracts it relies on: none exists. See open questions 1 and 2.

## Open questions

1. No context-map row carries the retention schedule or a legal hold from Records management & retention to Candidate screening support, or the retention rules for hiring records to a Product Team's Membership & hiring (the only Product Team row is for customer off-boarding). Contracts for these are for `bss-data-management-security`.
2. No capability and no context-map row hands the selected person's applicant record from Candidate screening support to Human Resources; the entry says only that it "is outside this capability". This runs into the Management domain map, open question 8, second point.
3. *Set 10 December 2026 (third open register, P-18):* 2 years from the end of the hiring, unless a legal hold applies. Still open: whether law requires a longer or shorter period (bss3-089, evidence; US federal only can be checked, the states are not listed (E-01 parked); Canada after), and listing the period in Records management & retention's schedule (`bss-data-management-security`).
4. What counts as a non-hire record, and whether a recruiting partner must dispose of its copies (entry, open question 3).
5. One term is still to be chosen between "non-hire record" and "unsuccessful candidates' records" (Business Support glossary).
6. Whether a candidate may ask for earlier deletion or a copy: Privacy & data protection; depends on the jurisdiction (entry, open question 4).
7. A hiring that ends with nobody selected sends no `hiring-ended` until the Product Team decides whether a team may give up the vacancy (open question 8 of `pt:catalog/contract/member-selection-and-hiring`); for that case the retention of non-hire records does not start (second confirmation cycle, Q-113: left open in both designs). When retention starts stays Records management & retention's rule (`bss.undecided.candidate-record-retention-period`).
