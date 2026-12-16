---
id: tech:catalog/contract/agent-tooling-fault-notification
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-tooling-fault-notification
graph_nodes: [tech:capability/agent-tooling-fault-notification]
sources:
  - tech:catalog/capability/agent-tooling-fault-notification
  - tech:catalog/specification/agent-tooling-fault-notification
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/component-advisory-and-withdrawal
  - pt:catalog/contract/post-incident-review
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-039)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-004)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-039; P-14, bss3-061; P-78, tech3-061)
  - tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding
---

# Agent tooling fault notification: capability contract

Promises the teams that adopted an agent framework, automation tool or model integration the Technical Team recommended that, when it is found faulty, they are sent a warning and a corrected version only once the Agent tooling engineer has confirmed the fault and approved both; and promises that the corrected version was built and tested only in the Technical Team's tools-development sandboxes, that the Technical Team changes nothing in their products, and that the warning by itself requires nothing of them and judges no team's agent. Written for `tech:journey/agent-incident-learning`, stage 4. The grouping of inputs and outputs, and the names "suspected fault", "drafted fault notice" and "agent tooling fault notice", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The suspected fault | Which recommended agent tooling (framework, automation tool or model integration) and which version, what is wrong with it and what shows it; in this journey, the analysis of a Product Team's post-incident findings (stage 3) | Automation & agent tooling, same subdomain (Agent evaluation tooling, Model integration); Domain agent methods, same domain (Agent-led domain research). A Product Team's lesson from the incident goes directly into Incident practice guidance (Reliability & observability practices), not through Product Team innovation intake (decisions-steward-survey, Delivery Practices & Tooling 3). Open: no context-map row carries the findings on to this subdomain (entry, open question 1) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building and testing the corrected version | Tools-development sandboxes (Sandbox provisioning), on the row "a ready sandbox" (Technical context map, section 1) | no | to build the corrected version |
| Data to reproduce the fault | Data used to reproduce the fault in a sandbox | Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data from the incident goes into the sandbox (P-78, third open register, 10 December 2026; AI & Agent Engineering 12) | no | to reproduce |
| The adopting teams | Which teams the register shows as having adopted the tooling | Reusable frameworks & components (register contract, Outputs, "The adopting teams of an item"). Every released version of agent tooling is in the register (decisions-steward-survey, AI & Agent Engineering 1). On the row "released versions for the one register; adopting teams back" (Technical context map, section 1) | no | to send |
| The decision on the draft | The Agent tooling engineer's confirmation of the fault and approval of the warning and corrected version, or the decline | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before anything is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted fault notice, awaiting approval | The suspected fault, the warning and the corrected version, drafted with AI; available to no team | Agent tooling engineer | no |
| *Proposed.* The agent tooling fault notice | That agent tooling the team adopted is faulty, what is wrong, and the corrected version | Each adopting team. Open: no context-map row carries it to Product engineering (entry, open question 2) | no |
| *Proposed.* That the corrected version is available for adoption help | The corrected version, for help to adopting teams to take it up | Open: Packaging & dissemination (graph relation; no context-map row; entry, open question 3) | no |
| That a notice was issued, and to which teams | The record of the notice | Automation & agent tooling, same subdomain | no |
| That nothing is sent | The fault was not confirmed, or the draft was declined | Automation & agent tooling, same subdomain | no |
| A security-relevant finding about the tooling | That a confirmed fault has a security effect, what it is and which tooling and version it affects; no personal data | Business Support, Security operations & incident response (Vulnerability tracking), once, as the event `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred` on the cross-domain contract [`automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding`](automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md) (tech3-039, third open register); Vulnerability tracking (`record-advisory`) tells the owning team (decisions-steward-survey, Experimentation & Innovation 5). Row: Technical context map, section 4 ("A security-relevant finding about recommended agent tooling, once, to Security operations & incident response") | no |

The notice names teams, never a person.

## Preconditions

1. The tooling is an agent framework, automation tool or model integration that the Technical Team recommended and teams adopted (graph description; entry, Exceptions; `tech:journey/agent-tooling-fault-correction`, description, "found faulty after adoption").
2. To draft: the suspected fault is stated, with what shows it (specification, first scenario, Given; journey stage 3).
3. To build or test the corrected version: a tools-development sandbox is ready (sandbox policy, point 1).
4. To send: the register shows the teams that adopted the tooling (third scenario, Given; register contract, guarantee 3). Every released version of agent tooling is entered there (decisions-steward-survey, AI & Agent Engineering 1).
5. *Proposed.* To send: the Agent tooling engineer has confirmed the fault and approved the warning and the corrected version (first and third scenarios; graph mode reason).

## Guarantees

1. *Proposed.* No warning and no corrected version reaches any team until the Agent tooling engineer has confirmed the fault and approved both ("Nothing reaches a team until the Agent tooling engineer confirms the fault and approves the notice"; graph mode reason).
2. A fault the Agent tooling engineer does not confirm, or a draft declined, is not notified, and the recommended tooling stands as it was ("A fault the Agent tooling engineer does not confirm is not notified").
3. An approved notice is sent to every adopting team the register shows, with the corrected version, and names teams, never a person ("An approved notice reaches every team the register shows as having adopted the tooling"; graph description).
4. The corrected version is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team changes nothing in any product, and the adopting team applies the correction itself ("The adopting team applies the correction in its own product"; sandbox policy, point 1; graph relation to Product engineering).
5. The notice by itself requires nothing of a team: it is advised, not required, to take up the corrected version (same scenario; decisions-steward-survey, AI & Agent Engineering 2; Technical domain map, purpose, "Demonstrate, don't police").
6. The notice judges no team's agent, reviews no incident and does not stand in for the Product Team's own report of its agent risk ("The team keeps oversight of its own agent and its own risk report"; Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?" and "Who watches the risk from AI agents...").
7. Tracking a vulnerability and responding to a security incident are not done here (Technical domain map, scope decision "Security, identity & compliance"). No scenario states it.
8. An approved warning goes at once, with the risk and a workaround, without waiting for the corrected version, which follows when it is ready ("The warning goes at once with the risk and a workaround, before the corrected version"; decisions-steward-survey, AI & Agent Engineering 2).
9. A fault confirmed from a Product Team's agent incident is handed to the correction of faulty agent tooling (`tech:journey/agent-tooling-fault-correction`) ("A fault confirmed from an incident goes on to fault correction"; decisions-steward-survey, AI & Agent Engineering 2).
10. A confirmed fault with a security effect is referred once, from this capability, to Business Support's Vulnerability tracking, which tells the owning team; this capability does not tell the team about the security effect itself, and it still warns adopters of everything else; the warning is not held back for the referral (decisions-steward-survey, Experimentation & Innovation 5). A fault counts as security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent (P-14, third open register, 10 December 2026). The referral is the event `security-relevant-finding-referred`, emitted once by `approve-agent-tooling-fault-notice` and carrying no personal data (tech3-039; scenarios "A security-relevant fault is referred once to Vulnerability tracking" and "A fault in doubt is referred").
11. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to reproduce a fault or test a corrected version in a sandbox; no customer or personal data from the incident goes in (P-78, third open register; "Only allowed data is used to reproduce a fault").

It promises nothing about when the recommendation is withdrawn instead of corrected, or how teams the register does not show are reached (entry, open questions 4 and 5).

## Error behaviour

`tech.not-found.recommendation-not-in-register`, `tech.not-ready.tooling-sandbox-not-ready` and `tech.declined.vulnerability-handling-sits-in-security-operations` exist; `tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed). The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A notice is asked for something that is not agent tooling the Technical Team recommended (a product's own agent, or a shared component) | `tech.declined.fault-notice-only-for-recommended-agent-tooling` | No notice is drafted (precondition 1) | The Product Team for its own agent; Component advisory and withdrawal for a shared component |
| A notice is to be drafted and the suspected fault, or what shows it, is not stated | `tech.not-ready.agent-tooling-fault-not-stated` | Nothing is drafted (precondition 2) | States the tooling, the fault and the evidence |
| A corrected version is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 4) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (for example customer or personal data from the incident) is to be used to reproduce the fault (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register) | The data does not go into the sandbox (guarantee 11) | Reproduces the fault with synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| The register does not show the tooling | `tech.not-found.recommendation-not-in-register` | No recipients are given (precondition 4) | Has the recommendation entered, if the Technical Team recommends the tooling |
| *Proposed.* A team that uses the tooling is not shown in the register, or the register shows none | `tech.undecided.agent-tooling-adopters-beyond-register` | Nobody is warned on an assumed list | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A notice is to be sent and the Agent tooling engineer has not confirmed the fault and approved it | `tech.not-ready.agent-tooling-fault-notice-not-approved` | Nothing is sent (guarantee 1) | Puts the draft to the Agent tooling engineer |
| The Agent tooling engineer does not confirm the fault | `tech.declined.agent-tooling-fault-not-confirmed` | Nothing is sent; the tooling stands as it was (guarantee 2) | Closes the report, or gathers more evidence and proposes again |
| The Agent tooling engineer declines the drafted warning or corrected version | `tech.declined.agent-tooling-fault-notice-not-accepted` | Nothing is sent (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A drafted or issued notice is asked about, approved or declined and none exists | `tech.not-found.agent-tooling-fault-notice-not-found` | Nothing is changed or returned | Checks what is meant, or has the notice drafted |
| *Proposed.* Withdrawing the recommendation is proposed instead of a corrected version, and no rule says when withdrawal replaces correction (narrowed, second confirmation cycle, Q-124) | `tech.undecided.agent-tooling-notice-without-corrected-version` | Nothing is withdrawn on an assumption; an approved warning is still sent at once (guarantee 8) | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The notice is to go to a Product Team, or the corrected version to Packaging & dissemination, and no context-map row carries it | `tech.undecided.agent-tooling-fault-notice-route` | Nothing crosses on an assumed link; the approved notice stays recorded here | Stops and raises the open question (entry, open questions 2 and 3) |
| *Proposed.* Post-incident findings are to come from a Product Team and no context-map row carries them | `tech.undecided.agent-incident-findings-route` | Nothing is taken in on an assumed link | Stops and raises the open question (entry, open question 1) |
| The capability is asked to track a vulnerability or respond to a security incident | `tech.declined.vulnerability-handling-sits-in-security-operations` | None of it is done here (guarantee 7) | Security operations & incident response, or Security policy & risk, in Business Support |
| The capability is asked to apply the correction in a product, halt or judge a team's agent, review an incident, report a team's agent risk, or require a team to take the corrected version | `tech.declined.outside-agent-tooling-fault-notification` | None of it is done here (guarantees 4, 5 and 6) | The Product Team acts in its own product and reports its own risk; a requirement comes only from an approved standard |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), point 1: precondition 3 and guarantee 4.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md), point 1: precondition 4 and guarantee 3.
- Technical domain map, purpose "Demonstrate, don't police": guarantee 5. Decisions from review, "Who owns AI governance for product AI agents?" and "Who watches the risk from AI agents and from the AI model providers they depend on?": guarantee 6. Scope decision "Security, identity & compliance": guarantee 7. Domain-map statements, not yet catalog rules.
- Guarantee 1 and precondition 5 rest on the graph's candidate mode and a @proposed scenario; guarantee 2 rests on the accepted specification, second scenario.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-incident-learning` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent evaluation tooling (`tech:capability/agent-evaluation-tooling`) | precedes | Agent tooling fault notification | Order only: stage 3 before stage 4. The analysis may show the fault, but a fault can also come from a test or a provider notice (`tech:journey/agent-tooling-fault-correction`, trigger), so not `requires` |
| Agent-led domain research (`tech:capability/agent-led-domain-research`) | precedes | Agent tooling fault notification | Order only: stage 3 before stage 4; same reason |
| Model integration (`tech:capability/model-integration`) | precedes | Agent tooling fault notification | Order only: stage 3 before stage 4; same reason |
| Agent tooling fault notification | precedes | Agent requirements drafting (`tech:capability/agent-requirements-drafting`) | Order only: stage 4 before stage 5. The journey's outcome is revised tooling, methods "or" a proposal to revise the requirements; no source shows either using the other's output |

Not reported: an edge with Incident practice guidance, which replaces Product Team innovation intake at stage 2 (Delivery Practices & Tooling 3 and 7), because the findings reach this capability from there through no recorded route (entry, open question 1); and with Recommendation and adoption register, which this journey does not use (precondition 4 is shown by `tech:journey/agent-tooling-fault-correction`, stage 3, not here).

## Links

- Capability entry: [`../capabilities/agent-tooling-fault-notification.md`](../capabilities/agent-tooling-fault-notification.md)
- Specification: [`../specifications/agent-tooling-fault-notification.feature`](../specifications/agent-tooling-fault-notification.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "Who owns AI governance for product AI agents?", "Who watches the risk from AI agents and from the AI model providers they depend on?", "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md`](automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md) (proposed, tech3-039). No contract carries the findings in, the notice out to a Product Team, the adopting teams from the register, or the corrected version to Packaging & dissemination.

## Open questions

1. How a Product Team's post-incident findings reach this subdomain (entry, open question 1); the first input's source is open. Decided (open-register-2 tech2-004): the gap at stage 2 of `tech:journey/agent-incident-learning` is kept, worded "Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). No context-map row carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3."; stage 2 keeps its use of Incident practice guidance and does not use Product Team innovation sharing. The row itself is not drawn, so `tech.undecided.agent-incident-findings-route` stays.
2. Decided: stage 4 hands a confirmed fault to `tech:journey/agent-tooling-fault-correction` (decisions-steward-survey, AI & Agent Engineering 2); the graph's stage name is not yet changed (entry, open question 2). Closed (open-register tech-039): no new capability `agent-tooling-fault-correction`; the correction is the existing journey, using this capability.
3. The route of the notice to Product engineering (entry, open question 2); the second output is open.
4. The row to Packaging & dissemination for the corrected version (entry, open question 3).
5. Decided: a warning goes before a corrected version exists (decisions-steward-survey, AI & Agent Engineering 2); when a withdrawal comes instead is open (entry, open question 4).
6. Decided: agent tooling is in the register (decisions-steward-survey, AI & Agent Engineering 1); adopters it does not show are open (entry, open question 5).
7. Who approves besides the Agent tooling engineer (entry, open question 7).
8. Decided: a security-relevant finding goes once, from this capability, to Business Support's Vulnerability tracking, which tells the owning team (decisions-steward-survey, Experimentation & Innovation 5; guarantee 10); `tech.undecided.agent-tooling-fault-security-referral` is no longer raised (open-register-2 CONFIRMATIONS point 16). The row is drawn (Technical context map, section 4, Q-082). Decided (tech3-039, third open register): the referral is an emitted event, `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred`, on a proposed cross-domain contract, consumed by `bss:operation/vulnerability-tracking/record-advisory`. Decided (P-14, third open register, bss3-061): the tests for "security-relevant" (guarantee 10).
9. Decided (P-78, third open register, tech3-061): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used in a sandbox (guarantee 11).
10. No period for sending a notice is recorded. No law is stated: whether any law or customer contract requires notice of a fault in AI tooling to those who use it (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
