---
id: pt:catalog/contract/emergency-referral-and-response
status: accepted
steward: pt:role/team-governance-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/emergency-referral-and-response
graph_nodes: [pt:capability/emergency-referral-and-response]
sources:
  - pt:catalog/capability/emergency-referral-and-response
  - pt:catalog/specification/emergency-referral-and-response
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-011)
---

# Emergency referral and response: capability contract

Promises the team's members and the Management Team's Enterprise risk that a situation which crosses teams or cannot wait for consensus is referred to the Management Team only on a person's judgement, that the team declares nothing and keeps handling its product incident, and that what comes back (no declaration, a declaration, a binding decision) is recorded in the team and binding decisions are taken into its planned work. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `mgmt:journey/cross-team-emergency` uses it at stage 1. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The situation | A product incident or other situation, and what is known of it | SRE (graph relation "source of the product incident that may need referral"; `pt:capability/incident-response`, Incident coordinator); or the team's members | *Proposed:* Open: may concern people affected or involved; held in the team (open question 8) | always |
| *Proposed.* Signals that the situation may need referral | What an AI agent flags as a sign that the situation may cross teams or not wait for consensus | Drafted with AI assistance (graph mode reason) | no | when available; never sufficient alone |
| A person's judgement to refer | That a person in the team has judged that the situation crosses teams or cannot wait for consensus | *Proposed:* Open: who may judge and refer (open question 2); the criteria are open (open question 1) | no | always, for a referral |
| The Management Team's answer | That the referral is declared an emergency, or is not declared | Enterprise risk, Management Team (`mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`, Exposed) | no | after a referral |
| A binding decision | What the Management Team decided in coordinating the emergency and that it binds the team | Enterprise risk (same contract, Exposed) | Open (as in that contract) | during a declared emergency |
| The closure | That the emergency is closed and the matter returned to the team; event `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`, consumed by `record-management-answer` (third open register, pt3-037) | Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`) | no | when Enterprise risk closes the emergency |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted referral | A draft of the emergency referral, kept in the team | Team governance liaison (`pt:role/team-governance-liaison`) | Open (as the situation) |
| The emergency referral | That the team has a situation that crosses teams or cannot wait for consensus, and what is known of it | Enterprise risk, Management Team (context-map row "Emergency referrals to the Management Team; its emergency declaration and coordination back", two-way) | *Proposed:* Open (open question 8) |
| The team's record of the referral and of the answer | That the referral was made, and whether it was declared | Consensus decisions & escalation (Consensus facilitator; graph role "Recording of the referral and of the binding decisions received") | no |
| A binding decision as received | The binding decision, recorded as received from the Management Team | Consensus decisions & escalation (Consensus facilitator); Project management (Work coordinator, graph role "Fitting of the binding decisions into the team's planned work") | *Proposed:* Open |
| A binding decision for the incident | A declared emergency's binding decision that bears on the product incident; it prevails over the Incident coordinator's own decisions | SRE (Incident coordinator, `pt:role/incident-coordinator`; `pt:capability/incident-response`; steward survey, Product Development 1) | *Proposed:* Open |

## Preconditions

1. For a referral: a person in the team has judged that the situation crosses teams or cannot wait for consensus (scenarios "A situation that crosses teams is referred to the Management Team and the team keeps handling its incident" and "A drafted referral is not a referral"; graph mode reason, a candidate). The criteria and who may judge are Open (open questions 1 and 2).
2. For recording the Management Team's answer: the team has made a referral (scenario "A referral that is not declared an emergency stays with the team", Given).
3. For recording a binding decision: the Management Team has declared an emergency on the team's referral (scenario "A binding decision from a declared emergency is carried out in the team", Given; `mgmt:catalog/contract/emergency-declaration-and-coordination`, precondition 2).

## Guarantees

1. A situation that meets precondition 1 is referred to the Management Team (Enterprise risk), and the team keeps handling its product incident meanwhile (scenario "A situation that crosses teams is referred ..."; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?").
2. The team declares no emergency, coordinates none across teams and makes no binding decision for other teams (same scenario; same decision; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, points 1 to 3).
3. *Proposed.* Nothing is referred on a draft alone: an AI agent may flag signals and draft the referral, and a person judges and refers (scenario "A drafted referral is not a referral"; graph mode reason, a candidate).
4. *Proposed.* A referral that is not declared is recorded, and the incident stays with the team below the level of a declared emergency (scenario "A referral that is not declared an emergency stays with the team"; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3).
5. A binding decision that binds the team is recorded as a decision received, never as a decision the team reached, and is taken into the team's planned work (scenario "A binding decision from a declared emergency is carried out in the team"; `pt:catalog/invariant/consensus-not-voting`; graph roles of the Consensus facilitator and the Work coordinator).
6. No outside message about a declared emergency is approved in the team; the team delivers approved messages to its own customers, from Customer support (scenario "The team does not approve outside messages in a declared emergency"; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3).
7. Nothing here uses or grants break-glass access, or notifies a regulator, insurer or customer of a breach: those sit in Workplace technology & support, Regulatory filings and inspections, Insurance programme management and Breach notification (Product Team domain map, same decision; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 5; stages 3 to 5 of `mgmt:journey/cross-team-emergency`). No scenario.
8. A declared emergency's binding decisions reach the Incident coordinator through this capability, and prevail over the coordinator's own decisions in the product incident until the emergency is closed; at closure the binding decisions stop prevailing and the incident is the Incident coordinator's again (steward survey, Product Development 1; open register 2, pt2-011). Only irreversible outside commitments (a contract signed, a payment made, a notice sent) and the emergency records outlast closure (P-23, third open register, Enterprise risk's policy content, draft). No scenario.

## Error behaviour

Codes with the prefix `pt` are new with this contract unless marked (exists); the others exist in the named team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A referral is to go to the Management Team and no person has judged that the situation cannot wait (a draft exists, or only signals) | `pt.not-ready.emergency-referral-not-judged-by-a-person` | Nothing is referred; the draft stays in the team (guarantee 3) | Bring the draft to a person in the team |
| *Proposed.* Whether the situation crosses teams or cannot wait for consensus must be decided, and no criteria are set | `mgmt.undecided.emergency-declaration-criteria` (exists) | Nothing is referred on an assumed criterion; the team keeps handling its incident | Stop and raise the open question (open question 1) |
| *Proposed.* It matters who in the team may decide to refer when the situation cannot wait for consensus | `pt.undecided.emergency-referral-decision-without-consensus` | Open | Stop and raise the open question (open question 2) |
| The team is asked to declare, or to coordinate across teams, an emergency | `pt.not-permitted.team-does-not-declare-emergency` | Nothing is declared by the team (guarantee 2) | Refer the situation to the Management Team (Enterprise risk) |
| *Proposed.* The team would act beyond handling its product incident while a referral awaits a declaration | `pt.undecided.action-pending-emergency-declaration` | Open; the team keeps handling its product incident | Stop and raise the open question (open question 3) |
| *Proposed.* An answer or a binding decision is to be recorded and no referral or declared emergency is known to the team | `pt.not-found.emergency-referral-not-found` | Nothing is recorded | Check which referral is meant |
| A binding decision is to be recorded as a decision the team reached by consensus | `pt.declined.binding-decision-not-the-teams-decision` | It is recorded as received only (guarantee 5) | Record it as a decision received; take anything the team must still decide to its consensus |
| *Proposed.* A binding decision would reach into what the team decides for itself | `mgmt.undecided.emergency-binding-decision-scope` (exists) | Nothing is recorded as binding | Stop and raise the open question (open question 4) |
| An outside message about a declared emergency is to be approved in the team | `pt.not-permitted.emergency-outside-message-approved-outside-team` | Nothing is approved in the team (guarantee 6) | Take it to Brand & corporate communications (Management Team) |
| Emergency access to a critical account is asked for here | `pt.not-permitted.break-glass-access-held-by-management-team` (exists) | Nothing is granted (guarantee 7) | Take it to Workplace technology & support (Management Team) |
| *Proposed.* The situation is also a security incident, and it must be known whether the team or Business Support refers it | `pt.undecided.security-incident-referral-route` | Open; the team keeps handling its product incident | Stop and raise the open question (open question 6) |
| *Proposed.* It matters what the referral may hold about people affected or involved | `pt.undecided.emergency-referral-content` | Only what the situation is and what is known of it is passed on, with no facts about people added | Stop and raise the open question (open question 8) |

That the Management Team does not declare an emergency (`mgmt.declined.incident-not-declared-an-emergency`) is an answer this capability records (guarantee 4), not an error it raises.

## Rules enforced

- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantees 1, 2, 4 and 7 and the `not-permitted` error on declaring.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: guarantee 6 and its `not-permitted` error (point 3).
- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: the security incident route (point 3), left open here (open question 6).
- `pt:catalog/invariant/consensus-not-voting`: guarantee 5 and the `declined` error.
- Precondition 1 and guarantee 3 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/cross-team-emergency` only. All three are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/emergency-referral-and-response` | triggers | `mgmt:capability/emergency-declaration-and-coordination` | Guarantee 1: the referral makes that contract's precondition 1 true and starts the decision to declare or not (stage 1 to stage 2; graph relation "destination of the referral") |
| `pt:capability/emergency-referral-and-response` | parallel_with | `pt:capability/incident-response` | Same stage 1; the team "keeps handling its own product incident" while it refers and carries out the binding decisions (graph description; guarantee 1) |
| `pt:capability/emergency-referral-and-response` | triggers | `pt:capability/incident-response` | Guarantee 8: a declared emergency's binding decisions are carried to the Incident coordinator (steward survey, Product Development 1). Confirmed by `pt-management` as the right Consensus decisions & escalation capability |

No edge to `bss:capability/security-incident-escalation` or `tech:capability/emergency-referral-and-response` (same stage): they are other teams' referrals of their own situations; how a security incident in a product is referred is open (open question 6). No edge to the stage 3 to 7 capabilities: no source ties this capability to them beyond the order of the stages.

## Links

- Capability entry: [`../capabilities/emergency-referral-and-response.md`](../capabilities/emergency-referral-and-response.md)
- Specification: [`../specifications/emergency-referral-and-response.feature`](../specifications/emergency-referral-and-response.feature)
- Rules: [`cross-team-emergencies-declared-in-enterprise-risk`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`outside-communications-in-the-corporations-name`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), [`security-incidents-coordinated-below-declared-emergency`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?". Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?".
- Cross-domain contracts it relies on: [`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (draft, owned by Enterprise risk), for the referral going out and the declaration, binding decisions and closure coming back. Management's capability contract: [`emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/emergency-declaration-and-coordination.md).

## Open questions

1. The criteria for "crosses teams or cannot wait for consensus" are not set.
2. Who in the team may judge and refer when the situation cannot wait for the team's consensus, and whether one person may refer alone.
3. What the team may do between referral and declaration beyond handling its product incident.
4. What a binding decision may require of the team, how it sits with the team's consensus and autonomy, and whether it is also entered in the team's decision record (`pt:capability/team-decision-record`).
5. Closed (open register 2, pt2-011): the closure is an input from Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`); the emergency stays declared for the team until it arrives, and no code replaces `mgmt.undecided.emergency-closure`.
6. Whether a product incident that is also a security incident is referred by the team, by Business Support's Security operations & incident response, or both.
7. The Management graph relates the Management capability to SRE, the Product Team's maps to Consensus decisions & escalation.
8. What a referral may hold about people affected or involved.
9. Guarantee 7 has no scenario. No legal point is stated; none has a source in the RAG.
