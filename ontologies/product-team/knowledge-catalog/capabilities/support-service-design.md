---
id: pt:catalog/capability/support-service-design
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/support-service-design]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support and Customer onboarding & education; Product Development, SRE; Finance, Purchasing & outside services; Decisions from review)
  - ontologies/product-team/domain-models/context-map.md (section 1, rows "reported incidents", "grounded answers" and "approved knowledge"; section 2, Customer Experience shared kernel; section 3, row "support requests")
  - ontologies/product-team/domain-models/journey-map.md (Designing and reviewing the support service; Preparing customers and support for a release; Designing the customer experience)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/customer-support-to-sre-reported-incidents
  - pt:catalog/capability/on-call-and-operating-procedures
  - pt:catalog/contract/support-demand-planning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-092)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
---

# Support service design

Defining how the product's support works: its channels, hours, priorities, escalation procedures and tools, and reviewing them as the product and its customers change. (Graph description; candidate capability, `props.status: candidate`, `basis: proposal`.) The design is proposed with AI help and takes effect only when the team has agreed it (see Exceptions).

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team (`pt:subdomain/customer-support`): "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- **SRE** (Product Development domain), for the "alignment of support escalation procedures with incident handling". The context-map row "Customer support | SRE | reported incidents" carries customer reports of an incident to SRE (cross-domain contract `pt:catalog/contract/customer-support-to-sre-reported-incidents`); no row carries the alignment of escalation procedures themselves (open question 4).
- **Customer onboarding & education** (same domain), as the "source of the help content used as the self-service channel". Both subdomains are in the Customer Experience domain, which shares one model (context map, section 2); no cross-domain contract is needed.

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Incident coordinator (`pt:role/incident-coordinator`): "Alignment of support escalation with incident handling". Education content author (`pt:role/education-content-author`): "Help content as the self-service channel".
- In the journeys, beside it: the Consensus facilitator at stage 5 of *Designing and reviewing the support service*, where the team agrees the changes (Consensus decision-making); the Onboarding specialist and the Customer success partner at stage 5 of *Designing the customer experience*.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Choosing channels, hours, priorities and escalation is a team judgement and commitment; AI can supply analysis and drafts." So AI drafts and analyses for a person; no part of the design is made without one.

*Proposed* (shape only): what it records is a **support service design**: the channels, hours, priorities, escalation procedures and tools of the product's support, as proposed and, once the team agrees, as agreed.

## Starts when

- The support service is set up for a product or comes up for review as the product and its customers change (`pt:journey/support-service-review`, stage 3, after measurement at stage 1 and the forecast of demand at stage 2).
- Launch coordination asks Customer Experience to prepare for a launch or major release (`pt:journey/release-education-readiness`, stage 3, "Readiness of support").
- The team has agreed a customer experience design and improvement plan, to be carried into support (`pt:journey/customer-experience-design`, stage 5).

## Ends when

A support service design is proposed for the team's agreement and, once the team has agreed it by consensus (*Designing and reviewing the support service*, stage 5), it is recorded in Customer support as the way the product's support works, for Support request handling to work to. The effort it needs is matched to members' commitments in Commitment and capacity matching (stage 4).

## Exceptions

Settled by the sources:

- **A proposed design is to take effect before the team agrees it.** It does not: changes to support channels, priorities and escalation are agreed by the team ("Team agreement of the changes", stage 5; journey outcome "agreed and matched to the effort the team has committed"; [consensus, not voting](../invariants/consensus-not-voting.md)).
- **A tool the design names is to be bought.** Buying sits in Purchasing & outside services, within the team's limits (domain map, Finance); the design names the tool and buys nothing.
- **A reported incident in the escalation procedure.** Customer reports that point to an incident pass to SRE through the existing row and contract (`pt:catalog/contract/customer-support-to-sre-reported-incidents`); incident handling sits in SRE, and out-of-hours answering for the product is on-call in SRE (`pt:catalog/capability/on-call-and-operating-procedures`), not part of this design.
- **AI answering in support.** The product's AI agent is overseen by the team within approved AI standards ([team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md)); no standard is written.
- **The agreed design governs request handling.** It is an input to Support request handling: it sets the limits within which AI answers and what makes a case escalated, disputed or sensitive; until the first design is agreed, a person handles every request (Decisions from review, steward survey, Customer Experience 6).
- **Promised service levels.** The design is made against the service levels promised to each customer in the contract register, read from Sales & customer contracts on the context-map row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement (Customer Experience 6; open register pt-092; open register 2, pt2-023).
- **Self-service channel.** Approved help content reaches customers from one source, through the support desk's help centre and as in-product help (steward survey, Shared Operations other 19, answered by Customer Experience).

Not settled; each is an open question:

- How escalation procedures are aligned with incident handling beyond reported incidents (no row).
- How support hours relate to on-call cover.
- What a support service design must contain.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): the design takes effect only once the team agrees it.
- [The team keeps its own customer contract register](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft): promised service levels are kept in Sales & customer contracts; they are read in SRE and in Pricing & subscriptions, and in Customer support on the row Sales & customer contracts to Customer support (open register 2, pt2-023).
- [The team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft): AI answering in support is within approved AI standards, none written.
- Buying a tool sits in Purchasing & outside services (domain map, Finance: "Buying for the product and managing the team's own vendors within its limits"); no catalog policy entry states it for this capability.

Jurisdiction: support channels and hours can be subject to law, for example on the accessibility of a channel to customers with disabilities, or on calling, texting or recording customers. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/support-service-review`, Designing and reviewing the support service | 3, Design of channels, priorities and escalation |
| `pt:journey/release-education-readiness`, Preparing customers and support for a release | 3, Readiness of support |
| `pt:journey/customer-experience-design`, Designing the customer experience | 5, Carrying of the design into support, onboarding and success |

This entry was written for the first journey; the others were read for inputs and outputs.

## Specification

[`../specifications/support-service-design.feature`](../specifications/support-service-design.feature)

## Contract

[`../contracts/support-service-design.md`](../contracts/support-service-design.md) (draft). No new cross-domain contract: reported incidents use the existing `pt:catalog/contract/customer-support-to-sre-reported-incidents`, help content stays inside the Customer Experience domain, and promised service levels are read on a row inside the Product Team, and no row carries the alignment of escalation with SRE or the team's proposal and decision between Customer support and Consensus decisions & escalation.

## Open questions

1. **Promised service levels.** Settled that the design is made against them (steward survey, Customer Experience 6), read on the context-map row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement (open register pt-092; open register 2, pt2-023).
2. **AI answering limits.** Settled (Customer Experience 6): set in this design, which Support request handling takes as an input; until a design is agreed, a person handles every request.
3. **The team's agreement.** No context-map row carries a proposed design from Customer support to Consensus decisions & escalation, or the team's decision back; the journey goes from stage 3 to the team's agreement at stage 5.
4. **Escalation alignment with SRE.** The graph relates the design to SRE for "alignment of support escalation procedures with incident handling"; only reported incidents have a row.
5. **Self-service channel.** Settled (steward survey, Shared Operations other 19, answered by Customer Experience): one source, published to the help centre and as in-product help.
6. **Support hours and on-call.** How the hours support covers relate to on-call cover for the product (SRE); none is recorded.
7. **What a design must contain**, and how often it is reviewed. None is recorded.
8. **Accessibility and channel law.** No source in the RAG for the US (federal and state) or Canadian rules on support channels.
