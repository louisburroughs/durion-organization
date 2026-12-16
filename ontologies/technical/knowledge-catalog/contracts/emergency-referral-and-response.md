---
id: tech:catalog/contract/emergency-referral-and-response
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/emergency-referral-and-response
graph_nodes: [tech:capability/emergency-referral-and-response]
sources:
  - tech:catalog/capability/emergency-referral-and-response
  - tech:catalog/specification/emergency-referral-and-response
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
---

# Emergency referral and response: capability contract

Promises the Technical Team's members and Enterprise risk that a matter crossing teams or unable to wait for consensus is referred to the Management Team only on a person's judgement, that the team never declares or leads an emergency itself, that a referral not declared stays with the team, and that a binding decision of a declared emergency is carried out and recorded in the team. It sits in **Consensus decisions & escalation** (Technical Team, Team Management domain). Written for `mgmt:journey/cross-team-emergency`, stage 1; the response half is covered because the same capability carries it (graph description). It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter | A matter in the Technical Team that crosses teams or cannot wait for consensus, and what is known of it | Consensus decisions & escalation (the team's own records) | *Proposed:* Open: may concern people; held by the team (cross-domain contract, Required) | always, for a referral |
| A person's judgement | That a person in the team judges the matter crosses teams or cannot wait for consensus | Consensus facilitator (scenario "A matter that crosses teams is referred to the Management Team") | no | always, for a referral |
| The declaration, or the decision not to declare | That the referred matter is, or is not, a declared emergency | Enterprise risk, Management Team (cross-domain contract, Exposed) | no | when Enterprise risk decides |
| A binding emergency decision | What was decided and that it binds the Technical Team | Enterprise risk, Management Team (cross-domain contract, Exposed; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 6) | *Proposed:* Open (as there) | when made |
| The closure | That the emergency is closed and the matter returned | Enterprise risk, Management Team (cross-domain contract, Exposed; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9, operation `record-emergency-closure`) | no | when Enterprise risk closes it; until it arrives the emergency stays declared for the team (open register 2, mgmt2-046) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The emergency referral | That a matter crosses teams or cannot wait for consensus, and what is known of it | Enterprise risk, Management Team (context-map row; cross-domain contract, Required) | *Proposed:* Open (as the input) |
| *Proposed.* A drafted referral | A draft kept in the team; not a referral | Consensus facilitator | Open (as the input) |
| The outcome as recorded in the team | That the matter is declared an emergency, or stays with the team | Consensus decisions & escalation | no |
| The record of a binding decision carried out | The binding decision, that it binds the team, and what the team did to carry it out | Consensus decisions & escalation; replanning with the Work coordinator (Project management) | *Proposed:* Open |

## Preconditions

1. For a referral: a matter has arisen in the Technical Team that crosses teams or cannot wait for consensus (journey triggers; scenario "A matter that crosses teams is referred to the Management Team", Given). *Proposed:* The criteria are Open (open question 3), and what kind of matter the Technical Team can have is Open (open question 1).
2. *Proposed.* For a referral: a person in the team has judged that the matter meets precondition 1; an AI draft is not that judgement (scenario "A drafted referral is not a referral"; graph mode reason, a candidate).
3. For recording that a referral was not declared: the Technical Team has referred the matter (scenario "A referral that is not declared an emergency stays with the team", Given).
4. For carrying out a binding decision: the Management Team has declared an emergency and made known a binding emergency decision that binds the Technical Team (scenario "A binding decision in a declared emergency is carried out and recorded in the team", Given; made true by `mgmt:capability/emergency-declaration-and-coordination`, its guarantee 6).

## Guarantees

1. A matter that meets preconditions 1 and 2 is referred to Enterprise risk, and the Technical Team has declared nothing ("A matter that crosses teams is referred to the Management Team"; context-map row; cross-domain contract, Permitted interactions).
2. The Technical Team never declares or leads an emergency itself; asked to, it refers the matter instead ("The Technical Team does not declare or lead an emergency itself"; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 1).
3. *Proposed.* Nothing is referred on a draft alone: an AI agent may draft a referral and track actions, and a person judges and refers ("A drafted referral is not a referral"; graph mode reason).
4. When Enterprise risk decides not to declare, no declared emergency exists for the matter and it stays with the Technical Team; the outcome is recorded in the team ("A referral that is not declared an emergency stays with the team"; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3).
5. A binding emergency decision that binds the team is carried out, with the team's work replanned by the Work coordinator, and the decision and what the team did are recorded in the team ("A binding decision in a declared emergency is carried out and recorded in the team"; graph description and contributing role; `tech:journey/emergency-referral-and-response`, stage 3 and outcome).
6. Nothing said outside is approved here, and no emergency (break-glass) access is held or used here (no scenario; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 5).

## Error behaviour

Codes with the prefix `tech` are in the Technical Team's [`errors.md`](errors.md). Codes with the prefix `mgmt` exist in the Management Team's vocabulary.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A referral is to be made and no person in the team has judged that the matter crosses teams or cannot wait (only a draft exists) | `tech.not-ready.emergency-referral-not-judged-by-a-person` | Nothing is referred; a draft stays in the team (guarantee 3) | Put the matter to a person in the team |
| The team is asked to declare or lead an emergency itself | `tech.declined.emergency-not-declared-by-the-team` | No emergency is declared by the team (guarantee 2) | Refer the matter to the Management Team (Enterprise risk) |
| *Proposed.* It must be known whether the matter crosses teams or cannot wait for consensus | `mgmt.undecided.emergency-declaration-criteria` (existing) | Nothing is referred on an assumed criterion | Stop and raise the open question (open question 3) |
| *Proposed.* It must be known whether a matter of the Technical Team, which runs nothing in production, can be referred as an emergency | `tech.undecided.emergency-referral-matter-kind` | Open; nothing is referred on an assumption | Stop and raise the open question (open question 1) |
| Enterprise risk decides not to declare the referred matter an emergency | `mgmt.declined.incident-not-declared-an-emergency` (existing) | No declared emergency exists; the matter stays with the team (guarantee 4) | Keep handling the matter in the team |
| An outcome not to declare is to be recorded and the team made no referral | `tech.not-found.emergency-referral-not-found` | Nothing is recorded | Check which referral is meant |
| A binding decision is to be carried out and no declared emergency is known for it | `tech.not-found.declared-emergency-not-known` | Nothing is carried out as binding (precondition 4) | Check with Enterprise risk which emergency is meant |
| *Proposed.* A binding decision would reach into what the team decides for itself by consensus | `mgmt.undecided.emergency-binding-decision-scope` (existing) | Nothing is recorded as carried out on an assumption | Stop and raise the open question (open question 5) |
| *Proposed.* A binding decision would have the Technical Team operate something in production | `tech.undecided.binding-decision-needs-production-operation` | Open; nothing is operated on an assumption | Stop and raise the open question (open question 5) |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantees 1, 2, 4 and 6 (points 1, 3 and 5) and the `declined` errors.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: guarantee 6 (point 3).
- The Technical domain map's scope decision "Production operations: None" shows as the `undecided` error on a binding decision that needs production operation; it is a recorded decision with no catalog entry.
- Guarantee 3 and precondition 2 rest on the graph's mode and mode reason and a proposed scenario. Guarantee 5 rests on the specification's decided scenario and the accepted journey.

## Related capabilities

Edges to capabilities of `mgmt:journey/cross-team-emergency` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/emergency-referral-and-response` | triggers | `mgmt:capability/emergency-declaration-and-coordination` | Guarantee 1: the referral makes that contract's precondition 1 true (stage 1 to stage 2; journey trigger; context-map row). Not `requires`: a declaration may rest on a referral from another team, Business Support or a Management domain |

Not reported as an edge: the binding decision coming back makes precondition 4 here true (stage 3 to the team), but that is the reverse direction of the same pair and the Management journey has no stage for carrying it out in a team; listed in the notes for the steward to judge. No edge to the other stage-1 capabilities (`pt:capability/emergency-referral-and-response`, `pt:capability/incident-response`, `bss:capability/security-incident-escalation`): each is another source of a referral; no source joins or orders them.

## Links

- Capability entry: [`../capabilities/emergency-referral-and-response.md`](../capabilities/emergency-referral-and-response.md)
- Specification: [`../specifications/emergency-referral-and-response.feature`](../specifications/emergency-referral-and-response.feature)
- Rules: [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md); [Communications in the corporation's name](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md)
- Decisions: Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?". Technical domain map, scope decision "Production operations".
- Cross-domain contracts it relies on: [`enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (Management Team, draft), owned by Enterprise risk.

## Open questions

1. What kind of matter the Technical Team refers, given that it runs nothing in production (cross-domain contract, open question 1).
2. *Closed:* the Consensus facilitator refers (scenario "A matter that crosses teams is referred to the Management Team").
3. The criteria for "crosses teams or cannot wait for consensus", and how a person in the team judges them without the team's consensus.
4. Closed (open register 2, mgmt2-046, as for the Product Team's pt2-011): the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`), and the emergency stays declared for the team until it arrives. No code replaces `mgmt.undecided.emergency-closure`; it is no longer used here.
5. What a binding decision may cover, how it sits with the team's consensus, and whether it may have the Technical Team operate something in production.
6. Whether a referral can be withdrawn before Enterprise risk decides. No operation withdraws one.
7. Whether a referral or the record of a binding decision may hold facts about people.
8. Guarantee 6 has no scenario; guarantee 3 rests on candidates.
