---
id: tech:catalog/contract/adopter-fault-notification
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/adopter-fault-notification
graph_nodes: [tech:capability/adopter-fault-notification]
sources:
  - tech:catalog/capability/adopter-fault-notification
  - tech:catalog/specification/adopter-fault-notification
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/component-advisory-and-withdrawal
  - tech:catalog/contract/component-maintenance-and-release
  - tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
---

# Adopter fault notification: capability contract

Promises the teams that adopted a packaged innovation that, when it is found faulty after adoption, they are warned, with guidance on what to do, only once the fault has been confirmed and the Innovation disseminator has approved the warning; and promises that the Technical Team fixes, deploys and runs nothing in their products and that the warning by itself requires nothing of them. Written for `tech:journey/adopter-fault-notification`, stage 4. The name "adopter fault warning" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The faulty packaged innovation | Which packaged innovation is faulty | Packaging & dissemination, same subdomain | no | always |
| The reported or found fault | What is wrong, and who reported or found it (a team, never a person) | An adopting team's Product engineering (journey stage 1; Open: no context-map row, entry, open question 5), or the Technical Team itself (journey trigger) | no | always |
| The confirmation of the fault | That re-testing in a tools-development sandbox confirmed the fault, and what it showed | Generalization & validation, Innovation generalizer (graph: "re-testing of the innovation and confirmation of the fault"; same domain) | no | always, before a warning is drafted |
| The adopting teams | Which teams the register shows as having adopted the packaged innovation | Reusable frameworks & components (register contract, Outputs, "The adopting teams of an item"). Open: no context-map row (entry, open question 5) | no | always |
| A drafted warning | The warning, drafted with AI, with guidance on what to do | Packaging & dissemination, same subdomain | no | always |
| The decision on the draft | The Innovation disseminator's approval or decline | Innovation disseminator (`tech:role/innovation-disseminator`) | no | always, before anything is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted warning, awaiting approval | The draft | Innovation disseminator | no |
| The adopter fault warning | That a packaged innovation the team adopted is faulty, what is wrong, and guidance on what to do | Each adopting team. Open: on which row it reaches Product engineering (entry, open question 5) | no |
| That a warning was issued, and to which teams | The record of the warning | Packaging & dissemination. Open: whether Reusable frameworks & components (Component maintenance and release, Component advisory and withdrawal) is told, for stage 5 (entry, open questions 1 and 5) | no |
| A security-relevant finding | The security-relevant part of a confirmed fault, sent once | Vulnerability tracking, Security operations & incident response (Business Support Team), which tells the owning team (steward survey decision, Experimentation & Innovation 5). Open: no context-map row yet (entry, open question 3) | no |

The warning names teams, never a person.

## Preconditions

1. The item is a packaged innovation that has not been taken into the maintained reusable set (graph description; first scenario, Given; steward survey decisions, Experimentation & Innovation 3 and 4). Faulty Technical Team tooling that is not a packaged innovation, and an item in the maintained reusable set, are warned about elsewhere (fifth and sixth scenarios).
2. A fault has been reported by an adopting team or found by the Technical Team (journey trigger; third scenario, Given).
3. The Innovation generalizer has confirmed the fault by re-testing in a tools-development sandbox (journey stage 2; graph `relates_to` Generalization & validation; first and third scenarios; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
4. The register shows the teams that adopted the packaged innovation (journey stage 3; register contract, guarantee 3; first scenario). Open: how teams not shown are reached (entry, open question 4).
5. For a warning to be sent: the Innovation disseminator has approved it (graph mode reason; owned_by; first and second scenarios).

## Guarantees

1. A warning is sent only once the Innovation disseminator has approved it; a drafted warning that is not approved, or is declined, reaches no team ("A drafted warning that is not approved reaches no team").
2. An approved warning is sent to every adopting team the register shows, and names teams, never a person ("An approved warning reaches every team the register shows as having adopted the packaged innovation"; register contract, guarantee 8).
3. The warning states the confirmed fault and gives guidance on what to do (graph description, "telling them what to do about it"; first scenario). What the guidance says is Open (entry, open question 6).
4. No warning goes out on a fault the Innovation generalizer has not confirmed ("No warning goes out on a fault that has not been confirmed").
5. The warning by itself requires nothing of a team; the Technical Team fixes, deploys and runs nothing in a product, and what binds a team comes only from an approved standard or a Business Support security or privacy policy ("A warning by itself requires nothing of a team"; `bss:catalog/policy/security-policies-published-once-for-every-team`, point 4).
6. The packaged innovation is not corrected or withdrawn by this capability. While it is only a packaged innovation, correcting or withdrawing it sits in Packaging & dissemination (steward survey decision, Experimentation & Innovation 3; which capability is open, entry open question 1); an item in the maintained reusable set is warned about, corrected and withdrawn by Reusable frameworks & components, and no warning about it is sent here ("A packaged innovation taken into the maintained reusable set is not warned about here").
7. Tracking a vulnerability, rating it and responding to an incident are not done here (Technical domain map, scope decision "Security, identity & compliance"). No scenario states it.
8. A security-relevant finding is sent once to Business Support's Vulnerability tracking, which tells the owning team; the warning to adopters covers everything else and does not repeat the security notice ("A security-relevant finding goes once to Vulnerability tracking"; steward survey decision, Experimentation & Innovation 5).
9. A fault in Technical Team tooling that is not a packaged innovation is not warned about here; it goes to the subdomain that supplied the tooling ("A fault in other Technical Team tooling goes to the subdomain that supplied it"; steward survey decision, Experimentation & Innovation 4).

It promises nothing about when a warning is sent, what the guidance says, what a team must do after it, or how teams not shown in the register are reached (entry, open questions 4, 6 and 7).

## Error behaviour

All codes but four are new and are reported in this run's notes. Existing: `tech.not-found.packaged-innovation-not-found`, `tech.not-found.recommendation-not-in-register`, `tech.declined.vulnerability-handling-sits-in-security-operations` (its "Raised by" to be extended to this contract), `tech.undecided.what-counts-as-a-recommendation`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A warning is asked for something that is not a packaged innovation outside the maintained reusable set (an item taken into that set, Technical Team tooling such as delivery, ontology validation, mandatory-change or agent tooling, a shared semantic model, a product's own component) | `tech.declined.fault-warning-only-for-packaged-innovations` | No warning is drafted (precondition 1; guarantees 6 and 9) | Reusable frameworks & components (Component advisory and withdrawal) for an item in the set; the subdomain that supplied the tooling; the model's governing team; the product's own team |
| A warning is asked for a packaged innovation that does not exist | `tech.not-found.packaged-innovation-not-found` (existing) | No warning is drafted | Checks which item is meant |
| A warning is to be drafted and the fault, or what shows it, is not stated | `tech.not-ready.innovation-fault-not-stated` | No warning is drafted (precondition 2) | States the item, the fault and the evidence |
| A warning is to be drafted or sent and the Innovation generalizer has not confirmed the fault by re-testing | `tech.not-ready.innovation-fault-not-confirmed` | Nothing is drafted or sent (precondition 3; guarantee 4) | Has the fault re-tested in Generalization & validation |
| The register does not show the packaged innovation | `tech.not-found.recommendation-not-in-register` (existing) | No recipients are given (precondition 4) | Has the recommendation entered, if the Technical Team recommends the item |
| It is needed whether the faulty item is a recommendation the register holds | `tech.undecided.what-counts-as-a-recommendation` (existing) | Nothing is sent on an assumption | Stops and raises the open question (register contract, open question 1) |
| A team that uses the packaged innovation is not shown in the register, or the register shows none | `tech.undecided.innovation-adopters-beyond-register` | Nobody is warned on an assumed list | Stops and raises the open question (entry, open question 4) |
| A warning is to be sent and the Innovation disseminator has not approved it | `tech.not-ready.adopter-fault-warning-not-approved` | Nothing is sent (guarantee 1) | Takes the draft to the Innovation disseminator |
| The Innovation disseminator declines a drafted warning | `tech.declined.adopter-fault-warning-not-accepted` | Nothing is sent (guarantee 1) | Changes the draft and proposes it again |
| A drafted or issued warning is asked about, approved or declined and none exists | `tech.not-found.adopter-fault-warning-not-found` | Nothing is changed | Has the warning drafted |
| The capability is asked to fix, correct, withdraw or deploy the component, act in a product, or require a team to act on the warning | `tech.declined.outside-adopter-fault-notification` | Nothing is changed in any product or release, and nothing is required (guarantees 5 and 6) | The adopting team acts in its own product; stage 5 in Reusable frameworks & components; a requirement comes only from an approved standard or a Business Support security or privacy policy |
| The capability is asked to track a vulnerability, rate it or respond to an incident | `tech.declined.vulnerability-handling-sits-in-security-operations` (existing) | None of it is done here (guarantee 7) | Security operations & incident response, or Security policy & risk, in Business Support |
| A confirmed fault is security-relevant and it is needed whether, or how, it also goes to Data Management & Security | `tech.undecided.adopter-fault-security-referral` | Nothing crosses on an assumed path; the warning to adopters is not held back on an assumption either | Stops and raises the open question (entry, open question 3) |
| The packaged innovation is also a shared component in the maintained reusable set and it is needed whether this capability or Component advisory and withdrawal warns the adopters | `tech.undecided.adopter-fault-warning-and-component-advisory-overlap` | No second warning is sent on an assumption | Stops and raises the open question (entry, open question 1) |
| A fault report is to come from a Product Team, the adopting teams from Reusable frameworks & components, or the warning go to Product engineering, and no context-map row is shown to carry it | `tech.undecided.adopter-fault-warning-route` | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 5) |
| It is needed what the guidance says, or whether, or by when, an adopting team must act | `tech.undecided.adopter-action-on-fault-warning` | The warning states no duty to act | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): precondition 4, guarantee 2.
- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): precondition 3 (re-testing only in a sandbox), guarantee 5.
- [bss:catalog/policy/security-policies-published-once-for-every-team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (point 4): guarantee 5; its content is not in the repository.
- Technical domain map, purpose "Demonstrate, don't police" and scope decisions "Security, identity & compliance" and "Production operations": guarantees 5 and 7. Domain-map statements, not yet catalog rules.
- The capability's candidate mode: precondition 5, guarantee 1. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/adopter-fault-notification`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Adopter fault notification | requires | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Precondition 4 holds only because the register gives the adopting teams (register contract, guarantee 3; stage 3 before stage 4) |
| Cross-context validation (`tech:capability/cross-context-validation`) | precedes | Adopter fault notification | Order only: stage 2 before stage 4. The graph relates re-testing and confirmation to Generalization & validation, but that contract states no guarantee about confirming a fault, so not `requires` |
| Adopter fault notification | precedes | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | Order only: stage 4 before stage 5; no source says the warning starts a corrected release |
| Adopter fault notification | precedes | Component advisory and withdrawal (`tech:capability/component-advisory-and-withdrawal`) | Order only: stage 4 before stage 5; whether both warn is open (entry, open question 1) |

No edge is reported from Incident intake and reporting (stage 1): the journey also starts on a fault the Technical Team finds itself, and no row carries the report (entry, open question 5). Stage 6 is reached through stage 5.

## Links

- Capability entry: [`../capabilities/adopter-fault-notification.md`](../capabilities/adopter-fault-notification.md)
- Specification: [`../specifications/adopter-fault-notification.feature`](../specifications/adopter-fault-notification.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [security policies](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"), scope decisions "Security, identity & compliance" and "Production operations", Decisions from review "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. [`packaging-dissemination-to-product-engineering-packaged-reusable-assets.md`](packaging-dissemination-to-product-engineering-packaged-reusable-assets.md) carries packaged assets and adoption help, and is not recorded as carrying a fault warning (entry, open question 5).

## Open questions

1. Which subdomain warns adopters when the packaged innovation has become a shared component (entry, open question 1). Needs agreement from `tech-architecture-standards`.
2. Whether faulty delivery tooling and ontology validation tooling are in scope (entry, open question 2).
3. Whether, and how, a security-relevant fault goes to Data Management & Security (entry, open question 3).
4. How teams not shown in the register are reached (entry, open question 4).
5. The hand-overs with no context-map row: a fault report in, the adopting teams in, the warning out (entry, open question 5).
6. What the guidance says, whether or by when a team must act, and whether a second notice follows stage 5 (entry, open question 6).
7. No period for sending a warning; what follows a warning found wrong (entry, open question 7).
8. Which role approves the advice (entry, open question 8).
9. No law is stated. Whether any law or customer contract requires notice of a defect in software to those who use it (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
