---
id: tech:catalog/capability/agent-tooling-fault-notification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-tooling-fault-notification]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "Who owns AI governance for product AI agents?", "Who watches the risk from AI agents and from the AI model providers they depend on?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (section 1; section 4, Product Teams and Business Support Team rows)
  - ontologies/product-team/domain-models/context-map.md (Technical Team rows)
  - ontologies/technical/domain-models/journey-map.md (Learning from a product agent incident; Correcting faulty agent tooling; Retiring agent tooling or a generator; Revising the customer off-boarding automation)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and relations; basis "proposal"; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/recommendation-and-adoption-register
  - tech:catalog/capability/component-advisory-and-withdrawal
  - pt:catalog/contract/post-incident-review
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-039)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-004)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-039; P-14, bss3-061; P-78, tech3-061)
---

# Agent tooling fault notification

Warns the teams that adopted an agent framework, automation tool or model integration when it is found faulty, and supplies the corrected version (graph description). It warns and supplies; each adopting team decides and applies the correction in its own product.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

The graph relates it to three other subdomains:

- **Reusable frameworks & components** (Architecture & Standards): "the one register of what the Technical Team recommended and who adopted it, which shows whom to warn". Every version of an agent framework, automation tool or model integration that AI & Agent Engineering releases is entered there, with the teams that adopted it (decisions-steward-survey, AI & Agent Engineering 1). No context-map row runs between AI & Agent Engineering and that subdomain (Open questions 4).
- **Packaging & dissemination** (Experimentation & Innovation): "help for adopting teams to take up the corrected version". No context-map row runs from Automation & agent tooling to it (Open questions 4).
- **Product engineering** (Product Team): "receipt of the warning and application of the correction in its product". Neither the Technical nor the Product Team context map has a row carrying a fault warning or a corrected version of agent tooling to a Product Team; the only Automation & agent tooling row to Product engineering carries the notice of a model change or end of support, which is Model provider watch's (Open questions 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`), whose responsibility includes "fault notices to adopting teams".
- **Contributing:** Model provider watcher (`tech:role/model-provider-watcher`): "Notice channels to dependent teams shared with the provider watch".
- **Named beside it in other journeys:** Component maintainer and Model provider watcher (`tech:journey/agent-tooling-fault-correction`, stage 4); Off-boarding automation engineer (`tech:journey/off-boarding-automation-revision`, stages 1 and 4).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts the warning and corrected version; a role holder confirms the fault and approves what is sent to teams." The graph does not name the role holder; this entry takes the accountable role, the Agent tooling engineer (Open questions 7).

## Starts when

In `tech:journey/agent-incident-learning` ("Learning from a product agent incident"), at stage 4, "Correction of tooling and notice to adopters", after the Technical Team has analysed what a Product Team's post-incident review shows against its tooling, methods and integrations (stage 3). The journey's trigger is that "a Product Team's post-incident review finds that its AI agent, its tools or its model contributed to an incident". The lesson goes directly into Incident practice guidance at stage 2 (decisions-steward-survey, Delivery Practices & Tooling 3); how findings about agent tooling then reach this subdomain is open (Open questions 1).

Elsewhere the trigger is wider: "A Product Team, a test or a provider notice shows that recommended agent tooling is faulty" (`tech:journey/agent-tooling-fault-correction`).

## Ends when

The Agent tooling engineer has confirmed the fault and approved the warning, with the risk and a workaround, and it has been sent at once to every team the register shows as having adopted the tooling; the corrected version follows once it is ready (decisions-steward-survey, AI & Agent Engineering 2). Or the Agent tooling engineer has not confirmed the fault, or has declined the draft, and nothing is sent. Applying the correction is each team's, in its own product (graph relation to Product engineering). The journey goes on to input to revised AI agent requirements (stage 5, Agent requirements drafting).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Nothing is sent before a person confirms and approves.** A drafted warning or corrected version reaches no team until the Agent tooling engineer has confirmed the fault and approved what is sent (graph mode reason).
- **Only agent tooling the Technical Team recommended.** An agent framework, automation tool or model integration (graph description). A fault in a product's own agent is the Product Team's ("Each Product Team owns and oversees its own agent", Technical domain map, Decisions from review); a fault in a shared component is warned of in Component advisory and withdrawal ([entry](component-advisory-and-withdrawal.md)).
- **The corrected version is built and tested only in the Technical Team's tools-development sandboxes, and changes no product.** ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decision "Production operations"). The adopting team applies it (graph relation to Product engineering).
- **The warning goes at once and does not wait for the corrected version.** It carries the risk and a workaround; the corrected version follows (decisions-steward-survey, AI & Agent Engineering 2).
- **The warning requires nothing of a team.** Adopting teams are advised, not required, to take up the corrected version (decisions-steward-survey, AI & Agent Engineering 2). Only standards approved by the Management Team's Standards subdomain are binding (Technical domain map, purpose, "Demonstrate, don't police").
- **A fault confirmed from an incident goes on to fault correction.** Incident learning hands a confirmed fault to `tech:journey/agent-tooling-fault-correction`, which warns the adopters (decisions-steward-survey, AI & Agent Engineering 2).
- **It does not judge or oversee a team's agent, and does not replace the team's own risk report.** "Each Product Team owns and oversees its own agent"; "Each Product Team reports its own agents' risk to Enterprise risk" (Technical domain map, Decisions from review).
- **Security handling is not done here.** Tracking a vulnerability and responding to a security incident moved to Business Support (Technical domain map, scope decision "Security, identity & compliance").
- **A security-relevant finding is referred once.** A confirmed fault with a security effect goes once, from this capability, to Business Support's Vulnerability tracking, which tells the owning team; the warning to adopters about everything else is not held back (decisions-steward-survey, Experimentation & Innovation 5). It goes as the event `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred`, on a proposed cross-domain contract, and Vulnerability tracking's `record-advisory` takes it in (tech3-039, third open register). A fault is security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent (P-14, third open register; draft).
- **Only synthetic data in a sandbox.** A fault is reproduced, and a corrected version tested, only with synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data from the incident (P-78, third open register; draft).

Not settled; each is an open question:

- How adopters the register does not show are reached (Open questions 6).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?" and "Who watches the risk from AI agents and from the AI model providers they depend on?": recorded decisions; no catalog entry.
- No law is stated. Whether any law or customer contract requires notice of a fault in AI tooling to those who use it has no source in the RAG (see the notes' evidence needed).

## Used by

- `tech:journey/agent-incident-learning`, "Learning from a product agent incident", stage 4. The specification and contract are written for this journey.
- Also, in the Technical graph, not taken through phase 5 here: `tech:journey/agent-tooling-fault-correction` (stages 1 and 4), `tech:journey/agent-tooling-retirement` (stage 3) and `tech:journey/off-boarding-automation-revision` (stages 1 and 4).

## Specification

[`../specifications/agent-tooling-fault-notification.feature`](../specifications/agent-tooling-fault-notification.feature)

## Contract

[`../contracts/agent-tooling-fault-notification.md`](../contracts/agent-tooling-fault-notification.md) (draft). Cross-domain: [`../contracts/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md`](../contracts/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md) (proposed, tech3-039). No other cross-domain contract is written: no context-map row carries a fault warning or a corrected version of agent tooling to a Product Team, nor the adopting teams from the register, nor help to Packaging & dissemination.

## Personal data

None is needed. A warning names the tooling, the fault and the corrected version, and the teams it goes to are teams, never persons (as the register names teams: register contract, guarantee 8). A Product Team's incident findings may touch customer or member data; that stays with the team. No incident data that is customer or personal data enters a sandbox: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (P-78, third open register).

## Open questions

1. **How the incident findings arrive.** Partly decided: a lesson from an incident goes directly into Incident practice guidance (Reliability & observability practices), and Product Team innovation intake leaves the route, so stage 2 of the journey uses Incident practice guidance (decisions-steward-survey, Delivery Practices & Tooling 3 and 7; this domain agrees to the stage change). Still open: no context-map row carries the findings about agent tooling on from there to Automation & agent tooling. Needs agreement from `tech-delivery-practices-tooling`. Decided (open-register-2 tech2-004): the journey's stage 2 keeps a gap, worded "Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). No context-map row carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3."; stage 2 keeps its use of Incident practice guidance and does not use Product Team innovation sharing. Drawing the row is not decided.
2. **This journey or the fault-correction journey.** Decided: incident learning hands confirmed faults to `tech:journey/agent-tooling-fault-correction` (decisions-steward-survey, AI & Agent Engineering 2). Closed (open-register tech-039): there is no new capability `agent-tooling-fault-correction`; the correction of agent tooling is that existing journey, which runs from report to corrected version using this capability, widened to warn at once, supply the corrected version and take confirmed faults handed over from incident learning. The graph's stage 4 of `tech:journey/agent-incident-learning` still names "Correction of tooling and notice to adopters"; renaming it is a graph change listed in the open-register notes.
3. **Route to the Product Team.** No context-map row in either team carries a fault warning or a corrected version of agent tooling to Product engineering. Needs agreement from `pt-product-development`.
4. **Rows inside the Technical Team.** No row carries the adopting teams from Reusable frameworks & components, or the corrected version to Packaging & dissemination for adoption help. Needs agreement from `tech-architecture-standards` and `tech-experimentation-innovation`.
5. **No corrected version yet.** Decided: the warning goes at once with the risk and a workaround, and the corrected version follows (decisions-steward-survey, AI & Agent Engineering 2). Still open: when the recommendation is withdrawn instead (`tech:journey/agent-tooling-fault-correction`, outcome; Component advisory and withdrawal).
6. **What the register shows.** Decided: every released version of an agent framework, automation tool or model integration is in the one register with its adopting teams (decisions-steward-survey, AI & Agent Engineering 1). Still open: models used outside an integration are not recorded anywhere (`tech:journey/model-integration-provision`, stage 6, gap), so their users are not shown.
7. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role. Whether the Component maintainer, who keeps the register, also approves is not recorded.
8. **Security effect.** Decided: a security-relevant finding goes once, from the Technical side, to Business Support's Vulnerability tracking, which tells the owning team (decisions-steward-survey, Experimentation & Innovation 5); `tech.undecided.agent-tooling-fault-security-referral` is no longer raised (open-register-2 CONFIRMATIONS point 16). The row is now drawn (Technical context map, section 5, Q-082). Decided (third open register): the referral is an emitted event on a proposed cross-domain contract (tech3-039), and the tests for "security-relevant" are P-14 (bss3-061).
9. **Incident data in a sandbox.** Decided: holding forbidden data is a breach (decisions-steward-survey, AI & Agent Engineering 12). Decided (P-78, third open register, tech3-061; draft): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data.
10. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
