---
id: tech:catalog/capability/technical-risk-reporting
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/technical-risk-reporting]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Architecture decision practice (ADRs); scope decisions "Architecture & platform services" and "Security, identity & compliance"; Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "technical risk"; subdomain link Architecture decision practice (ADRs) to Technical standards)
  - ontologies/technical/domain-models/journey-map.md (Reporting technical risk found in architecture decisions)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (Technical Team, Enterprise risk)
  - ontologies/management/domain-models/journey-map.md (Reviewing the product portfolio; Reporting the enterprise risk position)
  - ontologies/business-support/domain-models/journey-map.md (Assessing security risk)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Technical risk reporting

Surfaces technical risk found in architecture decisions to the Management Team. It reports; it does not assess, rank, treat or accept the risk, and it changes no team's architecture decision.

## Where it sits

Subdomain **Architecture decision practice (ADRs)**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Management Team's **Enterprise risk** subdomain ("destination of technical risk"). The context maps carry it, in different words:

- Technical context map, Management Team: "Architecture decision practice (ADRs) | technical risk; risk insight back | Two-way".
- Management context map: "Technical Team | Enterprise risk | Technical risk (security is Business Support's; each product runs and owns its own reliability) | Into the Management Team".

The Management domain map describes Enterprise risk as "drawing delivery, financial, technical, security and aggregate people risk from every domain and team". The receiving capability in the journeys is the Enterprise risk register (`mgmt:capability/enterprise-risk-register`, candidate).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`), "accountable for what is put to the Management Team" (graph mode reason).
- **Contributing:** Standards proposer (`tech:role/standards-proposer`): "Technical risk arising from gaps in or exceptions to standards".
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- **Named in another team's journey stage, not on the capability:** `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, names the Technical Team's Work coordinator (`tech:role/work-coordinator`) among those who send risk reports (Open questions 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can spot and summarise risk in decision records; a role is accountable for what is put to the Management Team."

## Starts when

- "A recorded architecture decision, or a pattern across several, shows a technical risk" (`tech:journey/technical-risk-reporting`, trigger; stage 1, "Identification of the risk in recorded decisions").
- The Management Team collects risk signals for a review of the product portfolio (`mgmt:journey/portfolio-review-cycle`, stage 2, "Collection of risk signals"), or a reporting period for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, stage 1). Whether the capability reports on each risk as it is found, at these points, or both, is not recorded (Open questions 4).
- In `bss:journey/security-risk-assessment-cycle`, stage 2, "Gathering of inputs". What that stage asks of this capability is not recorded (Open questions 6).

## Ends when

The Reference architect has approved the report and the Management Team has it, in Enterprise risk (graph description and mode reason; `tech:journey/technical-risk-reporting`, stage 2, "Report to Enterprise risk"). Assessment and treatment of the risk are the Management Team's work (same journey, stage 3 and outcome: "its treatment is decided by the Management Team").

## Exceptions

Settled by a recorded decision, a domain map or a context-map row:

- **A drafted report reports nothing until the Reference architect approves it** (graph mode; candidate).
- **Reporting decides no treatment.** The risk's treatment is decided by the Management Team (`tech:journey/technical-risk-reporting`, outcome; Management domain map, Enterprise risk).
- **Reporting changes no architecture decision.** Product Teams carry out the work for their own products; the Technical Team owns practices and tooling only (Technical domain map, scope decision "Architecture & platform services") and demonstrates rather than polices (operating model; evidence, not policy).
- **Security risk is not reported here as technical risk.** "Security is Business Support's" (Management context map, the row above; Technical domain map, scope decision "Security, identity & compliance").
- **A Product Team's AI agents' risk is the Product Team's to report**, "as it does other product risk" (Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?").

Not settled; each is an open question:

- A risk the Technical Team sees in a Product Team's own decisions (Open questions 1).
- Whose recorded decisions the capability reads (Open questions 2).
- What a technical risk is, and how it is described so the register can take it (Open questions 3).
- A reliability risk (Open questions 5).

## Rules it depends on

No catalog policy or invariant governs this capability, and none was written: no domain map, decision or operating-model line states that technical risk must be reported, when, or in what form. What is recorded:

- Management domain map, Enterprise risk: enterprise risk reporting draws technical risk "from every domain and team". Recorded; no catalog entry.
- Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?": split by ownership. Recorded; no catalog entry.
- The wording of the Management context-map row ("security is Business Support's; each product runs and owns its own reliability"). A context-map row, not a decision.

## Used by

- `mgmt:journey/portfolio-review-cycle`, "Reviewing the product portfolio", stage 2, Collection of risk signals. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-risk-reporting` (stages 1 and 2), `mgmt:journey/enterprise-risk-reporting-cycle` (stage 1) and `bss:journey/security-risk-assessment-cycle` (stage 2).

## Specification

[`../specifications/technical-risk-reporting.feature`](../specifications/technical-risk-reporting.feature)

## Contract

[`../contracts/technical-risk-reporting.md`](../contracts/technical-risk-reporting.md) (draft). Cross-domain: [`../contracts/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk.md`](../contracts/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk.md) (draft).

## Personal data

None is needed. A report names a risk and the recorded decisions it was found in. A decision record may name the people who took the decision; a report does not need to carry them, and whether it may is not recorded. Where it did, that would be personal data held where the work sits, in Architecture decision practice (ADRs), and, once reported, in Enterprise risk; never in this repository.

No law is stated here.

## Open questions

1. **A risk seen in a Product Team's decisions.** "Product risk is reported by each Product Team; how a risk the Technical Team sees in a product's decisions is reported without taking over that team's report is not decided" (gap, `tech:journey/technical-risk-reporting`, stage 2). In a portfolio review this is the case that matters most, since the review is of products.
2. **Whose recorded decisions the capability reads.** The Technical Team's own, those Product Teams record with the method, or both; and how the Technical Team comes to see a Product Team's decision records. A Product Team's records come in only when the team chooses to share them, on the row "Architecture decision records the team chooses to share" (Architecture & Standards 2).
3. **What a technical risk is, and how it is described.** No definition is recorded. "The enterprise risk taxonomy itself is not yet defined" (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 2), and no rating scale is set. Until then nothing says what a report must hold for the register to take it.
4. **When reporting happens:** on each risk as it is found (`tech:journey/technical-risk-reporting` is an event journey), at each portfolio review, at each enterprise risk reporting period, or all three.
5. **Reliability.** The Management context-map row says "each product runs and owns its own reliability"; the Technical Team has a Reliability & observability practices subdomain in another domain. Whether a reliability risk visible in architecture decisions is reported here is not recorded. Needs agreement from `tech-delivery-practices-tooling`.
6. **What `bss:journey/security-risk-assessment-cycle`, stage 2, asks of this capability.** No context-map row runs from Architecture decision practice (ADRs) to Business Support's Security policy & risk, and security risk is Business Support's to report. Needs agreement from `bss-data-management-security`.
7. **Risk from standards.** The Standards proposer contributes "technical risk arising from gaps in or exceptions to standards"; the capability's description covers risk "found in architecture decisions". Whether a risk seen in a gap in the standards, with no recorded decision behind it, is reported here is not recorded.
8. **Which Technical Team role sends the report.** The graph makes the Reference architect accountable; `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, names the Technical Team's Work coordinator. Role question, parked in the Management domain map's open questions.
9. **What comes back.** The row carries "risk insight back"; `tech:journey/technical-risk-reporting`, stage 4, has the treatment followed through in standards or reference architectures; how the Management Team's decision on treatment reaches the Technical Team, and whether risk insight includes it, is not recorded.
10. **Model-provider risk.** The Technical Team's Automation & agent tooling watches model providers and tells the teams; whether what it sees is also reported to Enterprise risk, and through this capability, is not recorded. Needs agreement from `tech-ai-agent-engineering`.
