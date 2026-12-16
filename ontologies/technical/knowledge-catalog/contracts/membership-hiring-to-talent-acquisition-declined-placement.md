---
id: tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/membership-hiring
  to: mgmt:subdomain/talent-acquisition
  carries: A declined placement, returned as an uncompleted placement with a team-level reason
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/membership-hiring, mgmt:subdomain/talent-acquisition, tech:capability/placed-person-admission, mgmt:capability/technical-team-placement]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/capability/placed-person-admission
  - tech:catalog/contract/placed-person-admission
  - mgmt:catalog/contract/technical-team-placement
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/register-technical.md (tech-019)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-73, P-74)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-29)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-068)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-041, tech5-018)
---

# Membership & hiring to Talent acquisition, a declined placement: cross-domain contract

Promises Talent acquisition (Management Team) that when the Technical Team declines a person it has been asked to take in, the decline reaches it as an uncompleted placement with a team-level reason, a statement of whether another ask would be considered and what would have to change, and no comparison of people; and promises the Technical Team that the record limits the asking and not the person. Written under the open register (work row tech-019, 9 December 2026). A proposal to the template `ontologies/_templates/contract.md`; the Management side's capability contract is `mgmt:catalog/contract/technical-team-placement`, which states the same crossing from the receiving side and may be read with this one.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Membership & hiring | A declined placement (recorded by Placed person admission), returned to Talent acquisition as an uncompleted placement with a team-level reason, whether another ask would be considered and what would have to change, and no comparison of people | Out to the team" (`ontologies/technical/domain-models/context-map.md`, Management Team table, Membership & hiring).
- Management Team context map, Technical Team: "Technical Team | Talent acquisition | A declined placement ... | Into the Management Team" (`ontologies/management/domain-models/context-map.md`, Technical Team table, Talent acquisition).

## Owner

Membership & hiring (Technical Team, Team Management) owns what is exposed: the decline as the team decided it. Talent acquisition (Management Team) receives it and owns the placement and any further ask. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The decline | That the Technical Team, having decided by consensus, has declined the placed person | yes; held in Membership & hiring, and in Talent acquisition once passed on | Once the team has decided and the outcome is recorded by `tech:capability/placed-person-admission` |
| The team-level reason | Why the team declines, stated without comparing people and without describing the person | yes | With the decline |
| The statement on a further ask | Whether the team would consider another ask, and what would have to change | no | With the decline |
| The date | When the team declined | no | With the decline |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The placement | That Talent acquisition placed the person with the Technical Team (`mgmt:capability/technical-team-placement`) | yes | Before a decline can be recorded (`tech.not-ready.placement-not-received`) |
| A further ask that states what has changed | For the same person into the same team, what has changed against the record. It is never a readiness finding: a readiness review is made only on a Technical Team member, so the change is a new assessment made outside the Technical Team, or any other change measured against what the decline record says would have to change (fourth open register, tech4-068) | yes | Before a further ask is made; a precondition on Talent acquisition's side (L2) |

## Permitted interactions

An **agreed message** from the team to the Management Team. It is not an approval gate on either side: the role holder decides the placement and the team admits by consensus (conflict 7).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Technical Team) | Pass on the decline, the team-level reason, the statement on a further ask and the date | Compare people, mark the person unfit, keep a count of declines or a profile of the person, start onboarding or a development plan for a declined person |
| Talent acquisition (Management Team) | Take the decline as an uncompleted placement; place the person elsewhere or leave the person where they are; make a further ask that states what has changed | Treat the decline as an appeal, put the same person to the same team again without a stated change, or hand the person over for employment on the placement alone |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Uncompleted placement | Management Team | Proposed term; the placement stays uncompleted until the role holder decides again |
| *Proposed.* Team-level reason | Technical Team | Proposed term; a reason about the team's capacity or fit, not about the person |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A decline is to be recorded and no placement has been received | `tech.not-ready.placement-not-received` | Talent acquisition makes or confirms the placement |
| A decline is to be recorded and the team has not decided by consensus | `tech.not-ready.admission-consensus-not-reached` | Nothing is passed on |
| A decline is offered without a team-level reason, or with a comparison of people | `tech.not-ready.decline-reason-not-team-level` | Not recorded; the team restates the reason |
| A further ask of the same person into the same team states no change (Management Team's code) | `mgmt.not-ready.repeat-ask-without-stated-change` | The person is not put to the Technical Team |

## Links

- Capability contracts on each side: [`placed-person-admission.md`](placed-person-admission.md); Management Team side: `mgmt:catalog/contract/technical-team-placement`.
- Specification: [`../specifications/placed-person-admission.feature`](../specifications/placed-person-admission.feature)
- Decisions: open points `OUTCOME.md`, point 1; leftovers `OUTCOME.md`, L1 and L2 (9 December 2026).

## Open questions

1. *Settled as draft (The Board, P-74, 10 December 2026; P-29, fourth open register):* a decline record is kept 2 years from the decline, or until 1 year after employment ends if later; a legal hold overrides disposal, keeping the record unchanged until the hold is lifted, then disposed of at the later of the hold's end and that date. Evidence still needed.
2. *Settled as draft (The Board, P-73, 10 December 2026):* no waiting period; a further ask states what changed (row above; tech4-068).
3. *Closed (tech5-041, fifth open register, 11 December 2026):* the decline record is kept in Placed person admission (Team Management); Talent Development keeps no copy. The realization is build (open register tech-070).
4. Whether this contract and the Management capability contract should be one document; the Management side may carry the crossing instead, with a cross-reference here.
5. Law on keeping a decline record: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
6. *Proposed.* The event for the decline: *Proposal (`tech-team-management`, tech5-018), agreed from the Human Resources side (its `consumes` entry is written):* `tech:event/placed-person-admission/placement-declined`, emitted by `tech:operation/placed-person-admission/record-decline` and consumed by `mgmt:operation/technical-team-placement/record-placement-decline`.
