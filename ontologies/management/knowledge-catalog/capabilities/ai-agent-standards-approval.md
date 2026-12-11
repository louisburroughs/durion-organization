---
id: mgmt:catalog/capability/ai-agent-standards-approval
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/ai-agent-standards-approval]
sources:
  - "ontologies/management/domain-models/domain-map.md (Shared Operations, Standards row; Decisions from review, \"Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked?\")"
  - ontologies/management/domain-models/context-map.md (Other Durion teams, "Technical Team | Standards | AI agent and backup-and-recovery requirements proposed for approval")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technical standards | AI agent and backup-and-recovery requirements proposed for approval")
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and mode; none agreed)
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - mgmt:catalog/capability/standards-publication-and-versioning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
---

# AI agent standards approval

Reviews and approves the requirements the Technical Team proposes for how product AI agents behave, how much autonomy they have and how they are checked, as standards each Product Team's agent works within.

It is a review step: it reviews the proposal and passes the review to Technical standards approval (`mgmt:capability/technical-standards-approval`), where every standard, these requirements included, is decided by Management Team consensus with the CTO's agreement and recorded with its reasons (decisions-steward-survey.md, Shared Operations 1). It does not approve or return a proposal itself, draft the requirements, publish them or oversee any agent. The requirements are drafted and proposed in the Technical Team (`tech:capability/ai-agent-standards-proposal`); approved requirements are published in Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`); each Product Team owns and oversees its own agent within them (`pt:capability/production-ai-agent-oversight`).

## Where it sits

Standards subdomain, Shared Operations domain, Management Team. The domain map's Standards row ("Approving the technical standards the Technical Team proposes ... Only approved standards bind teams") and its decision on AI governance ("It follows the standards path: the **Technical Team proposes, Standards approves**. Each Product Team owns and oversees its own agent within those standards") place it here. A subdomain says where the responsibility lives; it does not act.

The graph relates it to Technical standards ("proposal of the agent requirements for approval"), to Domain-agent methods ("source of the agent methods the requirements build on") and to the Product Team's Product engineering ("building and oversight of the product's own agent within the approved standards"). The proposal reaches Standards on the context-map row "AI agent and backup-and-recovery requirements proposed for approval" (Technical Team to Standards, into the Management Team, in both teams' maps).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical judgement on the proposed agent requirements".
- Upstream, not in this capability: the Standards proposer (`tech:role/standards-proposer`) puts the proposal forward.

## How it is done

Candidate. Mode: AI-assisted, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: setting how much autonomy product agents have is an accountability judgement a person must make; AI only supports the review.

So AI may prepare the review of a proposal (for example against the agent methods it builds on), and the decision to approve or return it is the Management Team's, in Technical standards approval. The review includes the check against Business Support's security policies and Compliance's obligations and the Product Teams' comments the Technical Team's proposal records; Standards runs no consultation of its own (Shared Operations 2).

## Starts when

The Technical Team puts forward proposed AI agent requirements, new or revised, through Technical standards (`mgmt:journey/technical-standard-approval`, trigger; context-map row above).

## Ends when

The review is passed to Technical standards approval for the decision (Shared Operations 1). The decision there has one of two outcomes (`mgmt:journey/technical-standard-approval`, outcome):

- the requirements are approved and pass to Standards publication and versioning, to bind every Product Team's agent; or
- the proposal is returned to the Technical Team with reasons.

## Exceptions

Settled by the sources:

- A proposal that is not approved binds no team; a Product Team's agent is not held to it (domain map, Standards row, "Only approved standards bind teams").
- Approving the requirements does not move the oversight of any agent to Standards: each Product Team owns and oversees its own agent (decision on AI governance; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, point 1).

- Nothing is approved or returned here; the decision is taken in Technical standards approval by Management Team consensus with the CTO's agreement, so without the CTO's agreement nothing is approved (Shared Operations 1).
- The review is not complete without the check against Business Support's security policies and Compliance's obligations (Shared Operations 2).
- A returned proposal is put forward again: it may be, as a new version through the same route, answering each of Standards' recorded reasons, with no limit; one that does not answer each reason is declined (third open register, tech3-046, 10 December 2026).

## Rules it depends on

- [The team owns and oversees its own AI agent, within approved AI standards, and reports its agents' risk](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft): points 1 and 2 say what is approved here and what is not.
- [Security policies are published once, for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft) and [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): approved requirements do not restate or change a security policy or an obligation.
- "Only approved standards bind teams" (Management domain map, Standards row). Recorded in the domain map; no catalog entry yet.

Laws: none is stated here. Whether any US federal or state law, or Canadian law, bears on how AI agents must behave or be checked is not in the RAG (`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, "What this entry does not say").

## Used by

- `mgmt:journey/technical-standard-approval`, stage 2, "Receipt and review of the proposal".
- `mgmt:journey/ai-agent-risk-reporting`, stage 4, "Check against approved AI agent standards and obligations".
- `tech:journey/agent-requirements-proposal`, stage 6, "Approval decision".
- `tech:journey/ai-agent-requirements-proposal`, stage 3, "Decision in Standards".
- `tech:journey/agent-action-observability-provision`, stage 1, "Intake of agent requirements and frameworks".
- `pt:journey/agent-tool-exposure-request`, stage 2, "Check against the approved AI standards" (gap: until AI agent standards are approved there is nothing to check against).

## Specification

[`../specifications/ai-agent-standards-approval.feature`](../specifications/ai-agent-standards-approval.feature)

## Contract

[`../contracts/ai-agent-standards-approval.md`](../contracts/ai-agent-standards-approval.md) (draft). No cross-domain contract is written here: the proposal is exposed by the Technical Team, which owns that side of the row; approved requirements reach teams through Standards publication and versioning ([`standards-to-product-engineering-approved-standards`](../contracts/standards-to-product-engineering-approved-standards.md)).

## Open questions

1. **This capability and Technical standards approval.** Decided (Shared Operations 1): reviewed here, decided in Technical standards approval. Still open: the Technical Team's journeys use this capability as the approval decision (`tech:journey/ai-agent-requirements-proposal`, stage 3; `tech:journey/agent-requirements-proposal`, stage 6), and the label "approval" now names a review step; both are for the graphs.
2. **How a proposal is reviewed.** Decided (Shared Operations 2): no consultation of Standards' own; Product Teams' comments come in the Technical Team's proposal.
3. **Security and obligations check.** Decided (Shared Operations 2): required before the decision; made in this review.
4. **Who decides.** Decided (Shared Operations 1): Management Team consensus with the CTO's agreement, in Technical standards approval. By when Standards decides is parked as policy content (survey, #1327).
5. **The decision back.** No context-map row carries Standards' decision on these requirements back to the Technical Team; the row is one-way, into the Management Team.
6. **After a return.** Decided (third open register, tech3-046, 10 December 2026): it may be redrafted and put forward again as a new version, answering each recorded reason.
7. **What the requirements hold.** None is proposed or approved; what "behaviour, autonomy and checks" must cover is not written.
8. **Use as a check.** Three journeys use this capability to check something against approved requirements or to take them in (`mgmt:journey/ai-agent-risk-reporting`, `pt:journey/agent-tool-exposure-request`, `tech:journey/agent-action-observability-provision`) rather than to approve; whether that check sits here or in reading the published standards is not stated.
