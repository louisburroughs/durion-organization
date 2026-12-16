---
id: pt:catalog/contract/support-service-design
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/support-service-design
graph_nodes: [pt:capability/support-service-design]
sources:
  - pt:catalog/capability/support-service-design
  - pt:catalog/specification/support-service-design
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/customer-support-to-sre-reported-incidents
  - pt:catalog/contract/support-demand-planning
  - pt:catalog/contract/support-performance-measurement
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - pt:catalog/contract/team-decision-record
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-092)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
---

# Support service design: capability contract

Promises the Support specialist, the team and Support request handling that the product's support channels, hours, priorities, escalation procedures and tools are proposed with AI help by a person, take effect only once the team has agreed them by consensus, and are then recorded as the way the product's support works; that it buys nothing; and that incidents are escalated through SRE's incident handling. Written for `pt:journey/support-service-review`, stage 3; the capability's other journeys were read for inputs. It states no law. The name "support service design" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Support performance results | The team's measures of how support was handled | Customer support (`pt:catalog/contract/support-performance-measurement`, guarantee 1) | no | at a review (journey stage 1) |
| Support effort needed | The support effort forecast demand points to | Customer support (`pt:catalog/contract/support-demand-planning`, guarantee 1) | no | at a review (journey stage 2) |
| The support service design already agreed | The channels, hours, priorities, escalation procedures and tools in force | Customer support | no | at a review |
| Help content | The guides and help content used as the self-service channel, published from one source to the support desk's help centre and as in-product help | Customer onboarding & education; Education content author (graph relation; same domain, shared model; steward survey, Shared Operations other 19, answered by Customer Experience) | no | when self-service is a channel |
| *Proposed.* Incident handling | How SRE handles incidents, for aligning escalation procedures | SRE; Incident coordinator (graph relation). Reported incidents have a row; alignment does not (open question 4) | no | Open |
| The agreed customer experience design | The experience support is to deliver | Customer success & accounts (`pt:journey/customer-experience-design`, stage 5; same domain) | no | when carrying a customer experience design into support |
| What a release changes | What a launch or major release changes for customers | Support specialist (`pt:journey/release-education-readiness`, stage 1) | no | when preparing for a release |
| The team's decision on the support service | Whether the team agreed the proposed design | Consensus decisions & escalation (journey stage 5). *Proposed:* Open: no context-map row (open question 3) | no | to record an agreed design |
| Promised service levels | The service levels promised to each customer, which the design is designed against | Sales & customer contracts (contract register), read on the context-map row Sales & customer contracts to Customer support, "Service levels promised to each customer, read from the contract register" (steward survey, Customer Experience 6; open register pt-092; kept with `pt-go-to-market`'s agreement, open register 2, pt2-023) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Proposed support service design | Channels, hours, priorities, escalation procedures and tools, proposed | The team's consensus decision (journey stage 5). *Proposed:* Open: no row (open question 3) | no |
| Agreed support service design | The same, as the team agreed it, with the AI answering limits and what makes a case escalated, disputed or sensitive | Customer support: Support specialist, and Support request handling, which takes it as an input (steward survey, Customer Experience 6) | no |
| Need for a support tool | A tool the agreed design names and the team does not have | Purchasing & outside services. *Proposed:* Open: no context-map row from Customer support (open question 9) | no |

## Preconditions

1. The support service is set up for a product or comes up for review, or a release or an agreed customer experience design is to be carried into support (journey triggers; scenario "A support service design is proposed for the team's agreement").
2. To record a design as agreed: the team has agreed it by consensus (scenario "The design takes effect only once the team has agreed it"; `pt:catalog/invariant/consensus-not-voting`; journey stage 5).

## Guarantees

1. A support service design is proposed by a person with AI analysis and drafts, never made by AI alone, with the Incident coordinator and the Education content author contributing ("A support service design is proposed for the team's agreement"; graph mode and mode reason; contributing edges).
2. A design takes effect, and is recorded as the way the product's support works, only once the team has agreed it by consensus ("The design takes effect only once the team has agreed it").
3. A design the team has not agreed does not take effect, and the design already agreed stands ("A proposed design does not take effect without the team's agreement").
4. Nothing is bought in Customer support; a tool the design names is taken to Purchasing & outside services ("A tool the design names is bought in Purchasing & outside services"; domain map, Purchasing & outside services).
5. Escalation procedures pass customer reports of a product incident to SRE as reported incidents, and the incident is handled in SRE ("Incidents are escalated through SRE's incident handling"; context-map row "reported incidents"; `pt:catalog/contract/customer-support-to-sre-reported-incidents`).
6. An agreed design sets the limits within which AI answers support requests and what makes a case escalated, disputed or sensitive, and is an input to Support request handling; until the first design is agreed, a person handles every request ("The agreed design sets the AI limits and what makes a case escalated, disputed or sensitive"; steward survey, Customer Experience 6).
7. A design is made against the service levels promised to customers in the contract register ("A design is made against the promised service levels"; Customer Experience 6). They are read from the contract register on the row Sales & customer contracts to Customer support (open register 2, pt2-023).
8. Where self-service is a channel, it is the approved help content published from one source to the support desk's help centre and as in-product help (steward survey, Shared Operations other 19, answered by Customer Experience; no scenario here).

It promises nothing about the content of the limits a team agrees, support hours against on-call cover, or what else a design must contain (open questions 6 and 7).

## Error behaviour

`pt.not-found.support-service-design-not-found`, `pt.not-ready.support-service-design-not-agreed`, `pt.not-permitted.support-tool-bought-outside-purchasing`, `pt.undecided.support-design-to-team-decision-handover-not-agreed`, `pt.undecided.support-escalation-alignment-with-sre-not-agreed` and `pt.undecided.support-service-design-content-undefined` are new with this contract and are proposed in the notes. The other codes exist. The rows for the AI limits and the self-service channel were removed: the steward survey settled them (Customer Experience 6; Shared Operations other 19). The row for the promised service levels was removed: the read row is kept with `pt-go-to-market`'s agreement and `pt.undecided.promised-service-levels-to-customer-support-not-agreed` is retired with no replacement (open register 2, pt2-023).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A support service design is looked for and none is proposed or agreed | `pt.not-found.support-service-design-not-found` | Nothing is returned | Has a design proposed |
| A proposed design is to take effect and the team has not agreed it | `pt.not-ready.support-service-design-not-agreed` | It does not take effect; the agreed design stands (guarantee 3) | Takes the proposal to the team's consensus decision |
| *Proposed.* A design is to be recorded as agreed and the team's decision is not found | `pt.not-found.team-decision-not-recorded` | Nothing is recorded as agreed | Checks with Consensus decision-making whether the team has decided |
| A tool is to be bought from Customer support | `pt.not-permitted.support-tool-bought-outside-purchasing` | Nothing is bought (guarantee 4) | Takes the need to Purchasing & outside services |
| *Proposed.* A proposed design is to pass to Consensus decisions & escalation, or the decision to come back | `pt.undecided.support-design-to-team-decision-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (open question 3) |
| *Proposed.* Escalation procedures are to be aligned with SRE's incident handling beyond reported incidents | `pt.undecided.support-escalation-alignment-with-sre-not-agreed` | Nothing crosses on an unrecorded link; reported incidents still pass by their contract | Stops and raises the open question (open question 4) |
| *Proposed.* It must be known what a design contains, or how often it is reviewed | `pt.undecided.support-service-design-content-undefined` | Nothing is required of a design on an assumption | Stops and raises the open question (open question 7) |
| Results or a forecast are given as the team's decision on support | `pt.declined.support-measures-are-not-a-decision` | Nothing is decided | Takes the change to the team's consensus decision |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2 and guarantees 2 and 3.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: promised service levels stay in Sales & customer contracts and are read from there (guarantee 7).
- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: AI answering in support is within approved AI standards, none written; shows as open question 2.
- Guarantee 4 rests on the domain map (Purchasing & outside services); no catalog rule entry states it. Guarantee 1 rests on the graph's candidate mode.

## Related capabilities

Edges within `pt:journey/support-service-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Support demand planning (`pt:capability/support-demand-planning`) | precedes | Support service design | Stage 2 before stage 3; order only (reported by `pt:catalog/contract/support-demand-planning`) |
| Support service design | parallel_with | On-call and operating procedures (`pt:capability/on-call-and-operating-procedures`) | Both are in stage 3, "Design of channels, priorities and escalation" (journey map); no source orders them |
| Support service design | precedes | Commitment and capacity matching (`pt:capability/commitment-and-capacity-matching`) | Stage 3 before stage 4, "Matching of support effort to commitments"; order only, no row carries the design to Project management |
| Support service design | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | Stage 3 before stage 5, "Team agreement of the changes"; the proposal is what the team agrees. Not `requires`: no row carries it (open question 3) |

## Links

- Capability entry: [`../capabilities/support-service-design.md`](../capabilities/support-service-design.md)
- Specification: [`../specifications/support-service-design.feature`](../specifications/support-service-design.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`../policies/team-owns-and-oversees-its-own-ai-agent.md`](../policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: Product Team domain map, Decisions from review, "Which Product Team subdomain keeps the record of service levels promised to customers?" (Sales & customer contracts).
- Cross-domain contracts it relies on: [`customer-support-to-sre-reported-incidents`](customer-support-to-sre-reported-incidents.md) (guarantee 5). No new one: no row carries the alignment of escalation with SRE, the proposal to Consensus decisions & escalation, or a tool need to Purchasing & outside services; promised service levels are read on a row inside the Product Team (Sales & customer contracts to Customer support).

## Open questions

1. Settled that the design is made against the promised service levels, read from the contract register (steward survey, Customer Experience 6), on the context-map row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement (open register pt-092; open register 2, pt2-023).
2. Settled (Customer Experience 6): the design sets the AI limits and what makes a case escalated, disputed or sensitive. No approved AI standard is written, and the limits a team agrees are not recorded.
3. No context-map row carries a proposed design from Customer support to Consensus decisions & escalation, or the team's decision back.
4. No row carries the alignment of support escalation procedures with SRE's incident handling; only reported incidents have one.
5. Settled (steward survey, Shared Operations other 19, answered by Customer Experience): help content is published from one source to the support desk's help centre and as in-product help.
6. How support hours relate to on-call cover in SRE.
7. What a support service design must contain, and how often it is reviewed.
8. What law applies to support channels (accessibility; calling, texting or recording customers): US federal and state (states not listed), Canada federal and provincial; no source in the RAG.
9. No context-map row carries a tool need from Customer support to Purchasing & outside services.
