---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Round 1: mgmt-human-resources (L1 and L2)

Proposals only until The Board confirms. No figure is invented.

## L1. Which Technical Team capability records admission and decline

**Answer.** Neither existing candidate fits, so a new capability is proposed in Membership & hiring: "Placement admission" (proposed id `tech:capability/placement-admission`). It records the Technical Team's admission consensus for a placed person and, on a decline, the team-level reason, and it gives the decline to Talent acquisition. `tech:capability/consensus-decision-making` stays the way the team reaches the decision.

**Basis.**
- `ontologies/technical/domain-models/decisions-steward-survey.md`: Conflict 7 (a placed person is admitted by consensus, no comparison) and Open point 1 (decline returns to `mgmt:capability/technical-team-placement`; the decline is given from Membership & hiring).
- `tech:capability/membership-change-handling` (Technical graph.yaml, about line 1811) covers a member leaving or being selected away, not joining. `tech:capability/member-selection` chooses who joins and compares candidates, which admission must not do. `tech:capability/consensus-decision-making` sits in Consensus decisions & escalation, not Membership & hiring. `tech:capability/graduate-intake` receives graduate hires into onboarding and is not about admission.
- `ontologies/management/knowledge-catalog/capabilities/technical-team-placement.md` (item 10) and `ontologies/management/domain-models/context-map.md` line 353 (the link into Talent acquisition).

**Proposal.** One new Technical capability, `tech:capability/placement-admission`, `part_of` `tech:subdomain/membership-hiring`, `relates_to` `mgmt:capability/technical-team-placement`, and `requires` `tech:capability/consensus-decision-making`. Its decline output is the message already on the context-map row (uncompleted placement, team-level reason, no comparison). It would need a Technical entry, specification and contract. This is the Technical Team's capability, and its domain agents decide its mode and owner role (needs agreement from `tech-team-management`).

**What I could not accept.** Widening `member-selection` to cover admission, because selection compares people and admission carries no comparison. Putting the record in Employment & separation: it holds the record of where people work only, and the decline does not change employment.

**Changes in my domain if adopted.** Small. In the Management graph, add an edge from `mgmt:capability/technical-team-placement` to the new capability (a `triggers` or `relates_to` edge, to be settled). Change nothing in the placement entry except to name the new capability as the source of the decline in the Exceptions. The context-map row stays as it is and gains the source capability's name.

## L2. Is there a rule limiting repeated declines or repeated asks

**Answer.** Yes, as a rule with no number, sitting in the Technical Team's admission capability and not in Human Resources. A further ask into the same team is allowed only when the Technical Team has said, in its recorded reason or later, what it would need to see differently, and the role holder shows that this has changed. Without that, the Technical Team may refuse to take up the ask. How many declines or how long a wait count as "too many" is the Technical Team's policy content and is not set here.

**Basis.**
- Open point 1 (`ontologies/technical/domain-models/decisions-steward-survey.md`): a further placement into the same team is a new admission consensus, not an appeal, and the Technical Team decides whether and when one may be asked.
- The same decision: the person's employment is unchanged and Employment & separation holds the record only. So a decline never harms the person's employment, and a repeated ask is a burden on the team, not a protection issue for the person.
- `ontologies/management/knowledge-catalog/capabilities/technical-team-placement.md`, item 10: a limit and the time before asking again are policy content, the Technical Team's to decide.

**Proposal.** Two rules, each without a number.
1. The Technical Team states, with a decline, whether it would take a further ask and what would have to change. This rule sits in `tech:capability/placement-admission`.
2. Talent acquisition does not put the same person to the same team again until that statement is met. The role holder remains free to place the person in another team or leave them where they are. This rule sits in `mgmt:capability/technical-team-placement`, as a precondition on the next placement.

**What I could not accept.** A fixed count or waiting period set by Human Resources, which would be invented policy content and would take the decision from the Technical Team. A rule that treats repeated declines as a mark against the person, since nothing about the person is compared.

**Changes in my domain if adopted.** One added precondition and one scenario in the placement's contract and specification, plus a note in the Management catalog log. No new error code needed if the existing `mgmt.not-ready.placement-not-decided` is reused (to be checked against the contract).

## Cross-team conflicts

None found in the files read. Two points to watch, both parked in the Technical domain map's open questions and not changing a journey's stages: (1) where `placement-admission` sits in `tech:journey/developing-employee-placement` stages, which `tech-talent-development` knows better; (2) the Technical agents may prefer to treat admission as a stage of an existing capability instead of a new one, which would change a capability's owner and so goes to the steward if they disagree.
