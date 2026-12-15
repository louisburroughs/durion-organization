---
id: bss:catalog/capability/compliant-path-design
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/compliant-path-design]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Legal; stance of the Business Support Team; Decisions from review, "Is legal advice given in-house or by an outside expert service?")
  - ontologies/business-support/domain-models/context-map.md (design principle 2, "Enable, don't gate"; section 1, Regulatory & compliance advisory to Contract support, "regulatory terms"; section 4, Product Teams, Regulatory & compliance advisory, "compliant-path design", Two-way)
  - ontologies/product-team/domain-models/context-map.md (Business Support Team, Product roadmap & improvement, "compliant-path design", Two-way)
  - ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/compliant-path-design, its edges and roles; bss:journey/method-application-help; bss:journey/compliant-path-design; candidates)
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/capability/legal-constraint-explanation
  - bss:catalog/contract/legal-constraint-explanation
  - bss:catalog/contract/data-protection-impact-checks
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
---

# Compliant-path design

Designs compliant alternatives with a team when its preferred path is blocked.

This entry is written for the journey *Help for a team applying a method* (`bss:journey/method-application-help`), stage 4, "Referral of legal or privacy questions": a team applying a shared marketing or analytics method meets a legal question, and where its preferred way of applying the method is blocked, compliant alternatives are designed with it. The other journeys that use the capability are listed under Used by and are not covered in detail.

## Where it sits

Regulatory & compliance advisory subdomain, Legal domain, Business Support Team (graph, `part_of`; domain map: "Explaining legal constraints and designing compliant alternatives with teams"). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to the Product Team's Go-to-market domain: "typical requester; source of the commercial plan to be made compliant". The context maps carry "compliant-path design", two-way, between Regulatory & compliance advisory and the Product Team's Product roadmap & improvement.

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`), "explaining the legal constraints that apply to a team's work and designing compliant alternatives with the team, without holding a veto".
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Contract terms that make the compliant path work".
- At this journey's stage 4 the Privacy officer (`bss:role/privacy-officer`) appears beside the Regulatory advisor, for the privacy side (Data protection impact checks). The team's own roles at stage 3 are the Product marketer (`pt:role/product-marketer`) and the Business analyst (`pt:role/business-analyst`). In `bss:journey/compliant-path-design`, the team chooses a path at stage 5 with the Consensus facilitator (`pt:role/consensus-facilitator`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, provider **third-party**. "The outside service judges what is compliant; a role holder works closely with it and the team to shape the alternative." The provider follows the decision that the Legal domain's legal advice comes from a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- A team's preferred path is blocked (graph description). A team told that its preferred path is blocked by a legal constraint is offered compliant-path design ([Legal constraint explanation](legal-constraint-explanation.md), guarantee 4).
- In this journey: a legal question raised while a team applies a shared method is referred at stage 4 (journey `hands_to`: "Compliant-path design (bss-legal)"). The journey's trigger names a Product Team or the Management Team as the asker.

## Ends when

The team has a viable compliant path it can choose (`bss:journey/compliant-path-design`, outcome: "The team knows which constraints apply and has a viable compliant path it can choose"). The choice, and the work of carrying the path out, stay with the team (`bss:journey/method-application-help`, outcome: "The team can apply the method itself; the work and the decisions stay with the team").

## Exceptions

Settled by a recorded source:

- **No veto, no approval.** The Regulatory advisor holds no veto (graph role description). Business Support enables rather than gates: "If a path is blocked, help find a viable path forward. Do not simply say no" (domain map, stance). Alternatives are advice; they neither approve nor refuse the team's plan.
- **The team chooses.** The choice of a path is the team's (`bss:journey/compliant-path-design`, stage 5, "Team choice of a path").
- **A legal constraint is accepted as it is, with help to meet it.** Legal constraints are among the things a team must accept as they are, "and even those come with an explanation and help to meet them" (context map, design principle 2). This capability is that help; it does not relax the constraint.
- **The judgement of what is compliant is the outside service's**; a role holder works with it and the team (graph mode reason; policy).
- **The team's work stays with the team.** Its marketing, analysis and any change to its product or plan are carried out by the team (journey outcome; domain map, Marketing & Analytics Enablement: teams "produce their own marketing and their own analytics").
- **Privacy is checked in Data Management & Security.** Whether a plan meets the published privacy requirements, and the privacy-side compliant path, come from [Data protection impact checks](data-protection-impact-checks.md), used beside this capability at stage 4 (journey `hands_to`).
- **Referral from method help** (decided 7 December 2026, Marketing & Analytics Enablement 15). The method steward refers a legal question raised in method help to Legal; the alternatives go to the team subdomain that asked.
- **No compliant path found** (same decision). The team decides with Legal's advice on record, and legal obligations still bind.
- **A reserved matter is referred by the team, not escalated** (Q-046; third open register, bss3-039). Where only the Management Team's Compliance can settle a constraint, the team is told that the matter is reserved and that it goes to Compliance; the team refers it. Legal makes no referral and keeps no gate. The receiver is `mgmt:capability/obligations-register-publication`; a sanctions or export-control matter passes on inside Compliance to `mgmt:capability/trade-compliance-programme` (fourth open register, bss4-049, 11 December 2026).

Not settled; each is an open question below:

- The team keeps to its blocked path.
- The asker is a team or subdomain no context-map row connects to Regulatory & compliance advisory for this.
- The outside service cannot deliver.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- "Enable, don't gate" and the constraints a team must accept as they are (context map, design principle 2). Recorded, with no catalog entry yet ([Legal constraint explanation](legal-constraint-explanation.md), open question 8).

No external constraint is linked: see Evidence.

## Used by

- `bss:journey/method-application-help`, stage 4, "Referral of legal or privacy questions", beside [Legal constraint explanation](legal-constraint-explanation.md) and [Data protection impact checks](data-protection-impact-checks.md).
- Also, per the graphs and not covered in detail: `bss:journey/compliant-path-design` (4), `bss:journey/data-protection-impact-check` (4), `mgmt:journey/obligation-adoption` (7), `pt:journey/compliant-path-redesign` (3).

## Specification

[`../specifications/compliant-path-design.feature`](../specifications/compliant-path-design.feature)

## Contract

[`../contracts/compliant-path-design.md`](../contracts/compliant-path-design.md) (draft). The context-map row "compliant-path design" with the Product Team's Product roadmap & improvement is realized in [`../contracts/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design.md`](../contracts/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design.md) (draft).

## Evidence

The RAG holds no source on the legal constraints that marketing or analytics methods may meet (for example advertising, consumer protection or data use), in the US (federal or any state) or in Canada, and none on who may give legal advice. This entry states no law; each alternative's constraints come from the outside service.

## Open questions

1. **By which link the alternatives reach the asker in this journey.** Partly closed by Marketing & Analytics Enablement 15: the method steward refers the question and the alternatives go to the team subdomain that asked. The context-map row runs to the Product Team's Product roadmap & improvement; the graph names Go-to-market as the typical requester; in this journey the question comes from a team's Marketing or Business analytics while applying a method (stage 3), or from the Management Team (trigger), or through Marketing & Analytics Enablement. No row carries compliant-path design to Marketing, Business analytics, the Management Team or Marketing methods & training.
2. *Closed by Marketing & Analytics Enablement 15:* when no compliant alternative is found, the team decides with Legal's advice on record, and legal obligations still bind. `bss.undecided.no-compliant-path-found` is still raised by Data protection impact checks.
3. **A reserved matter.** *Narrowed (third open register, bss3-039, 10 December 2026):* where the constraint can only be settled by the Management Team's Compliance, this capability tells the team that the matter is reserved and to whom it goes; the team refers it (Q-046: referred, not escalated), and Legal makes no referral and keeps no gate. *Closed (fourth open register, bss4-049, 11 December 2026):* `mgmt:capability/obligations-register-publication` receives every reserved matter a team refers; a sanctions or export-control matter passes on inside Compliance to `mgmt:capability/trade-compliance-programme`.
4. **A team that keeps to its blocked path.** No source says what follows; this capability gates nothing.
5. **Where legal and privacy sides meet.** The glossary holds "Compliant-path design" (this capability) and "Compliant path" (given with a data protection impact check); whether one alternative must meet both, and who brings them together, is not recorded.
6. **What may go to the outside service** when a plan involves personal data or a named customer; in this journey none is needed.
7. **When the outside service cannot deliver**, and any time limit (policy, open question 3).
8. **Jurisdiction.** Which US states (and whether Canada) an alternative must meet is open: the states where people and customers are located are not listed.
9. **Whether alternatives are kept**, where and for how long.
10. **Specialist advice from outside counsel** (`bss:journey/compliant-path-design`, stage 3) beside the third-party expert service: whether they are the same party (policy, open question 1).
