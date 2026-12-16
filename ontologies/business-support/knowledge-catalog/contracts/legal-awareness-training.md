---
id: bss:catalog/contract/legal-awareness-training
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/legal-awareness-training
graph_nodes: [bss:capability/legal-awareness-training]
sources: [bss:catalog/capability/legal-awareness-training, bss:catalog/specification/legal-awareness-training, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management, bss:catalog/contract/legal-obligation-tracking, mgmt:catalog/contract/mandatory-cross-team-change-coordination, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-076)", mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 16 and 23)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-106)"]
---

# Legal awareness training: capability contract

Promises the teams it serves that training on the legal constraints recurring in their work is delivered only once its legal content has come from or been checked by the third-party expert service and the Regulatory advisor has approved the release, that it names the jurisdiction of every constraint, and that it is offered help, never a condition of their work and never a declaration of a mandatory change. It sits in Regulatory & compliance advisory. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training need | That recurring questions, a change in the law or a team's request show a need for training on a legal constraint | Service usage & demand reporting (recurring questions; `bss:journey/legal-awareness-training`, stage 1); a team (its request). Open: no context-map row carries either to this subdomain (entry, open question 3) | no | always |
| Approved change in the obligations view | A change in the law as recorded in a published version of Compliance's obligations register, the single source, with its jurisdiction (the fact name still says "view") | Compliance (Management Team), `mgmt:capability/obligations-register-publication`, which publishes each version to Regulatory & compliance advisory under [`mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations`](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md) (Legal 14); `bss:capability/legal-obligation-tracking` only feeds the register | no | when the need is a change in the law |
| Recurring contract, IP and licence topics | Which contract, IP and licence constraints keep coming up | Contract counsel (`bss:role/contract-counsel`); IP recorder (`bss:role/ip-recorder`); inside Legal, shared model | no | when training is prepared |
| *Proposed.* Training format and materials practice | How training and materials are designed | People-practice training & materials (graph relation). Open: no context-map row (entry, open question 3) | no | Open |
| The outside service's legal content | The legal content of the training, supplied or checked by the service, in its own terms | External party: the third-party expert service (`bss:catalog/policy/legal-advice-from-third-party-expert-service`) | no | always |
| *Proposed.* The jurisdictions involved | Which US states, and whether Canada, Durion's people and customers are in | Open: the states are not listed (entry, open question 9) | no | when known |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request to the outside service | What legal content is to be supplied or checked, and for which constraints | External party: the third-party expert service | no |
| Proposed training release | Drafted new or revised legal awareness training | Regulatory advisor (`bss:role/regulatory-advisor`) | no |
| Approved legal awareness training | Training whose release the Regulatory advisor approved, each constraint with its jurisdiction | The teams taught. Open: no context-map row carries it (entry, open question 2) | no |
| Notice of a change in the law | That an approved change in the obligations view affects the team, with its jurisdiction; no date and no mandatory change | Affected teams. Open: no context-map row carries it (entry, open questions 1 and 2) | no |
| Training delivered | That the training was delivered, with a count of participants per team and session; no participant is named (Q-106, second confirmation cycle, 10 December 2026) | Regulatory & compliance advisory, which holds it | no |
| *Proposed.* The record of the Regulatory advisor's approval | That the release was approved before teams were taught | Regulatory & compliance advisory | no |

## Preconditions

1. A training need exists: recurring questions, a change in the law or a team's request (`bss:journey/legal-awareness-training`, trigger), or a change is in Compliance's obligations register and teams are to be told (`bss:journey/legal-obligation-tracking`, stage 5; Legal 14). Scenario "Approved training on a recurring legal constraint is delivered to teams".
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before a release is delivered: the service has supplied or checked its legal content, and the Regulatory advisor has approved it (scenarios "Approved training on a recurring legal constraint is delivered to teams" and "Training that is not approved is not delivered").
4. For a change in the law: Compliance has recorded the change in the obligations register, the single source (Legal 14; scenario "A change in the law is taught only once it is in the obligations register").

## Guarantees

1. The teams have current training on the recurring legal constraint, and *Proposed:* each constraint taught names the jurisdiction it comes from; where it depends on a US state that is not recorded, that is named as an open point and no state is chosen (scenario "Approved training on a recurring legal constraint is delivered to teams"; repository jurisdiction convention).
2. Training whose legal content the service has not supplied or checked, or that the Regulatory advisor has not approved, is never delivered; the last approved release stays the one teams take (scenario "Training that is not approved is not delivered").
3. Training is offered on request, never a condition, except where the law requires it and Compliance publishes that requirement: then it is required of the team members the requirement names. Nothing here otherwise holds a team's work back or approves it, and the legal constraints still reach the team as published constraints with an explanation and help to meet them (Legal 6; scenarios "Training is offered and is not a condition of a team's work" and "Training is required only where the law requires it and Compliance publishes it").
4. A change in the law is never taught as a constraint before Compliance has recorded it in the obligations register, and training keeps no version of an obligation of its own: obligations are as Compliance publishes them (Legal 14; scenario "A change in the law is taught only once it is in the obligations register"; `mgmt:catalog/policy/obligations-published-once-for-every-domain`, point 2).
5. No team is told here that it must make a change by a fixed date; a mandatory change and its date reach a team only from the Management Team (scenario "A notice of a change in the law declares no mandatory change"). Compliance declares a change that comes from a legal obligation, and Shared services management publishes it, tracks it and takes later-date requests (Legal 14; conflict 13, answer B). A change in the law that needs teams to change their work therefore becomes a mandatory change only through Compliance's declaration; the notice here states the change and no date, and `bss.undecided.legal-change-to-mandatory-change` is retired (second open register, confirmation 16, 10 December 2026).
6. It promises nothing about which laws are covered: the repository does not record which laws bind Durion or which states are involved (entry, Evidence; no scenario).
7. A delivery is recorded as a count of participants per team and session, held in Regulatory & compliance advisory, and no participant is named; a named record of who completed training a law requires is an employer's record and is not kept here (Q-106, `bss-legal`'s own decision naming this capability, second confirmation cycle; scenario "Only a count of participants per team and session is recorded").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Training is to be delivered and the Regulatory advisor has not approved its release | `bss.not-ready.legal-awareness-training-not-approved` (*new*) | Only approved training is delivered (guarantee 2) | Takes the release to approval, or uses the last approved training |
| A release is put forward whose legal content the outside service has not supplied or checked | `bss.not-ready.legal-training-content-not-checked` (*new*) | Nothing is delivered (guarantee 2) | Has the service supply or check the content |
| *Proposed.* The Regulatory advisor declines a proposed release | `bss.declined.legal-awareness-training-release-not-accepted` (*new*) | The draft does not stand; the last approved release stays | Changes the draft and proposes it again |
| *Proposed.* Training is looked for and none is approved for the need | `bss.not-found.no-legal-awareness-training-published` (*new*) | Nothing is presented as approved training | States the training need |
| A change in the law is to be taught and it is not yet in Compliance's obligations register | `bss.not-ready.obligation-change-not-in-register` (*new*; open register bss-076) | The change is not taught (guarantee 4) | Waits for Compliance to record it |
| Taking the training is to be made a condition of, or an approval for, a team's work | `bss.not-permitted.legal-awareness-training-as-a-condition` (*new*) | The team's work is not held back (guarantee 3) | Offers the training; for a team's own plan, uses legal constraint explanation or compliant-path design |
| A team is to be told here that it must make a change by a fixed date | `bss.not-permitted.mandatory-change-declared-in-shared-services-management` (*new*) | No mandatory change or date is given (guarantee 5) | Takes it to the Management Team's Shared services management |
| Training is to be required of a team by anything other than a law Compliance has published in the obligations register | `bss.not-permitted.legal-awareness-training-as-a-condition` | The training stays offered on request (guarantee 3; Legal 6) | Asks for the training if wanted |
| *Proposed.* Training, a notice, recurring questions, the training format or the advertising and consent constraints are to cross a boundary no context-map row carries | `bss.undecided.legal-awareness-training-handover-message` (*new*) | Open | Stops and raises the open question (entry, open questions 2 and 3) |
| *Proposed.* The outside service does not supply or check the content | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is delivered in its place (guarantee 2). Open: what happens next | Open (entry, open question 6) |
| *Proposed.* A constraint depends on a US state or Canadian province and it is not recorded whether Durion is there | `bss.undecided.jurisdictions-involved-not-listed` | No state or province is assumed (guarantee 1) | Stops and raises the open question (entry, open question 9) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2 and 3, guarantee 2 and the provider-unavailable error.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain` (points 2 and 4): guarantee 4; the training is the help point 4 assigns to Business Support.
- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management` (points 1 and 4): guarantee 5 and its error.
- Business Support context map, design principles 1 and 2: guarantee 3. No catalog entry states them yet.
- Repository jurisdiction convention (`CLAUDE.md`): guarantee 1. Not a catalog rule.
- No external constraint is enforced: this contract states no law.

## Related capabilities

Only edges to capabilities of `bss:journey/legal-obligation-tracking`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/legal-obligation-tracking` | precedes | `bss:capability/legal-awareness-training` | Stages 1 and 2 before stage 5; precondition 4 rests on its guarantee 2. Not `requires`: recurring questions or a team's request also start training |
| `bss:capability/legal-awareness-training` | parallel_with | `mgmt:capability/mandatory-cross-team-change-coordination` | Both at stage 5; no source orders them, and a mandatory change from a legal obligation is declared by Compliance and published by Shared services management (Legal 14; conflict 13, answer B) |
| `bss:capability/legal-awareness-training` | parallel_with | `pt:capability/mandatory-change-planning` | Both at stage 5; no source orders them. The team's planning starts from Shared services management's declaration, not from this notice (guarantee 5) |

No edge is reported to the stage 3 and 4 capabilities (obligations register publication, regulatory requirements translation, contract template maintenance, privacy requirements publication, security policy and standards): no source makes their output an input here.

## Links

- Capability entry: [`../capabilities/legal-awareness-training.md`](../capabilities/legal-awareness-training.md)
- Specification: [`../specifications/legal-awareness-training.feature`](../specifications/legal-awareness-training.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md`](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md); [`../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"; Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?".
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations`](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), for the published register version a notice of a change in the law rests on (precondition 4). No context-map row carries training or a notice from Regulatory & compliance advisory to a team.

## Open questions

1. *Closed by Legal 14 and conflict 13 (answer B):* Compliance declares a change that comes from a legal obligation; Shared services management publishes it, tracks progress and takes later-date requests. The Management policy `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management` is for the Management Team to bring into line.
2. No context-map row carries the training or a notice to Product Teams, the Technical Team or the Management Team, or recurring questions, the training format or the advertising and consent constraints inside Business Support (entry, open questions 2 and 3).
3. *Closed by Legal 6:* training is required only where the law requires it and Compliance publishes it (guarantee 3).
4. Whether the service supplies, checks or both, and which outside party it is (entry, open question 5).
5. What happens when the service cannot deliver or the Regulatory advisor declines (entry, open question 6).
6. *Closed (second confirmation cycle, 10 December 2026, Q-106):* not as an extension of Marketing & Analytics Enablement 6, but by Legal's own decision for this capability: a count of participants per team and session, held in Regulatory & compliance advisory, with no named participants (guarantee 7). `bss.undecided.training-participant-record` is retired with no replacement. Still open as evidence (E): which US states (and Canadian provinces) require a named record of who completed required training; where such an employer's record sits is for `mgmt-human-resources` and `bss-data-management-security`.
7. Which US states and Canadian provinces the training must cover (entry, open question 9); accessibility of training material (entry, open question 10).
