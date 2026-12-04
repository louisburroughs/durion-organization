---
id: pt:catalog/contract/member-selection-and-hiring
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/member-selection-and-hiring
graph_nodes: [pt:capability/member-selection-and-hiring]
sources:
  - pt:catalog/capability/member-selection-and-hiring
  - pt:catalog/specification/member-selection-and-hiring
  - pt:catalog/policy/team-selects-its-own-members
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Member selection and hiring: capability contract

Promises the team that the choice of its new member is its own, made by consensus, and promises the Management Team that a hire is handed over for employment only when the team has selected that person. It sits in **Membership & hiring** (Product Team, Management domain) and is used at stage 5 of `pt:journey/member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed need for a new member | A decision of the team | Consensus decisions & escalation | no | always |
| The open vacancy | A vacancy opened within corporate hiring procedures, for a published role | Talent acquisition, Management Team (context map, "hiring procedures & conditions ⇄ hires") | no | always |
| Candidates | Applications and what interviews show | Candidates, an external party, through an anti-corruption layer (context map, "applications, interviews") | yes; held in Membership & hiring, the team's own records | always |
| Screened candidates | The result of preliminary screening | Candidate screening support, Business Support Team (context map, "screened candidates") | yes; held in Candidate screening support, and by the team once handed back | when the team asked for screening |
| Hiring and interviewing training and materials | How to hire and interview | People Enablement, Business Support Team (context map, "people-practice training") | no | when the team asked for it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the vacancy (published role) the person was selected for. What else is handed over is Open | Talent acquisition, Management Team (New-hire intake) | yes; held in Membership & hiring until hand-over, then in Human Resources |
| No selection | That nobody was selected | The team | no |

## Preconditions

1. The team has agreed by consensus that it needs a new member (specification, Background; made true by `pt:capability/consensus-decision-making`).
2. A vacancy has been opened within corporate hiring procedures (specification, Background; made true by `mgmt:capability/hiring-procedures`).
3. The team has interviewed the candidates (specification, scenarios 1 and 3).
4. Preliminary screening is not a precondition: it happens only at the team's request (`bss:catalog/policy/screening-is-advisory`).

## Guarantees

1. The candidate the team reaches consensus on is the team's selection, and the selected hire is handed over to the Management Team for employment (scenario "The team selects its new member").
2. The selection is the team's decision; a screening result never decides it (scenario "The hiring decision stays with the team after preliminary screening").
3. Without consensus no candidate is selected and no hire is handed over (scenario "Nobody is selected without consensus").
4. Selection never employs the person: the employment agreement is handled in the Management Team, and the person is a member of the team once employed by Durion (scenario "Selection by the team does not itself employ the person").
5. After hand-over, the Management Team approves the hire against specific published conditions of employment only and does not otherwise substitute its judgment for the team's (domain map, Decisions from review; policy `team-selects-its-own-members`, point 4). This is promised to the team by intake, not by this capability; the scenarios are in the Management Team's New-hire intake specification.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus that it needs a new member | `pt.not-ready.membership-need-not-agreed` | No selection is made | Take the need to Consensus decision-making |
| No vacancy has been opened within corporate hiring procedures | `pt.not-ready.vacancy-not-opened` | No selection is made | Open the vacancy (Hiring procedures, Management Team) |
| The team does not reach consensus on any candidate | `pt.declined.consensus-not-reached` | No candidate is selected; no hire is handed over | Open for hiring specifically (keep looking, ask Business Support for facilitation, or escalate) |
| The hire does not fit corporate personnel and budget procedures | `pt.undecided.hire-outside-corporate-procedures` | Open: the procedures are not defined | Stop and raise the open question (domain map, open question 3) |

A hire declined at intake on a published condition is the Management Team's error to define (`mgmt:catalog/contract/new-hire-intake`). What this capability does when it comes back is Open.

## Rules enforced

- `pt:catalog/policy/team-selects-its-own-members`: guarantees 1, 2, 4 and 5.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 and the third error row.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` and `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2 and the last error row.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 5.
- `bss:catalog/policy/screening-is-advisory`: precondition 4 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the limit of the delegation; guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/member-selection-and-hiring` | requires | `pt:capability/consensus-decision-making` | Preconditions 1 and guarantee 1: the need and the selection are both consensus decisions |
| `pt:capability/member-selection-and-hiring` | requires | `mgmt:capability/hiring-procedures` | Precondition 2: the vacancy is opened there |
| `bss:capability/preliminary-candidate-screening` | precedes | `pt:capability/member-selection-and-hiring` | Stage 4 before stage 5; not required (precondition 4) |
| `bss:capability/hiring-and-interviewing-training` | precedes | `pt:capability/member-selection-and-hiring` | Delivered when the team is about to interview (its specification, scenario 1); offered, not a condition |
| `mgmt:capability/new-hire-intake` | requires | `pt:capability/member-selection-and-hiring` | Intake starts when the team passes on the person it has selected |
| `pt:capability/member-selection-and-hiring` | precedes | `bss:capability/non-hire-record-disposal` | Stage 7 follows; disposal starts when the team's hiring has ended |

## Links

- Capability entry: [`../capabilities/member-selection-and-hiring.md`](../capabilities/member-selection-and-hiring.md)
- Specification: [`../specifications/member-selection-and-hiring.feature`](../specifications/member-selection-and-hiring.feature)
- Rules: [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Product Team domain map, Decisions from review, "Can the Management Team decline to employ a person the team has selected?" (4 December 2026); "What the team decides, and what is reserved".
- Cross-domain contracts it relies on (written by the owning teams): `mgmt:catalog/contract/new-hire-intake`, `bss:catalog/contract/preliminary-candidate-screening`, `bss:catalog/contract/hiring-and-interviewing-training`.

## Open questions

1. What the team hands over at intake beyond the selected person's identity and the vacancy: no agreed message exists (New-hire intake entry, open question 4). To be checked against `mgmt:catalog/contract/new-hire-intake`.
2. Whether "hiring" here covers more than the selection and the hand-over. *Decided (4 December 2026):* the Management Team makes the offer, in Talent acquisition, on the team's selection (Product Team domain map, Decisions from review; `mgmt:capability/offer-of-employment`, candidate).
3. What the team does when a hire is declined at intake on a published condition, or when the selected person withdraws: neither is recorded.
4. Corporate personnel and budget procedures are not defined, so a hire that does not fit them has no outcome (domain map, open question 3).
5. Who interviews, what record of interviews the team keeps and for how long; and who tells unsuccessful candidates the outcome.
6. What AI may do in comparing candidates, and which selection criteria are lawful: no rule is in a catalog. US federal law first, then the states involved, which are not yet listed; Canada differs by province.
7. Whether the team's own records of candidates it did not hire are handed to Business Support or disposed of by the team (the disposal specification covers both holders; which records sit where is not recorded).
