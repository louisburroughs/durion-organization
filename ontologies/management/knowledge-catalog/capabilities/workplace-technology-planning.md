---
id: mgmt:catalog/capability/workplace-technology-planning
status: accepted
steward: mgmt:role/workplace-technology-planner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/workplace-technology-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who plans the company's internal (non-product) systems and disposes of old equipment; who runs workplace technology and buys for the corporation; who runs the HR/payroll and finance systems; is the standard billing service part of the finance system)
  - ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support; Workplace technology & support to Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations)
  - ontologies/management/domain-models/journey-map.md (Introducing, running and retiring an internal system, stage 1; Planning workplace technology and internal systems)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
---

# Workplace technology planning

Gathering what the corporation's people and functions need from workplace technology and the company's internal systems, turning it into a plan for the devices and systems to add, refresh, maintain and retire, and reviewing the internal systems against it.

**Scope of this draft.** Written for the journey *Introducing, running and retiring an internal system* (`mgmt:journey/internal-system-lifecycle`, stage 1, "Requirements with the owning function"). It covers **gathering, with the function that owns a system, what is needed from a new or replacement internal system the workplace technology plan calls for, and stating it as the system's requirements**. Making and agreeing the plan itself, the review of current systems, the refresh decision for a device, and the planning of the corporation's own capital spending are other journeys and are described here only where a recorded decision limits what this capability may do.

*Proposed (shape only):* the result of this stage is called the **system requirements**: what the owning function and the people who will use the system need from it, stated so that sourcing can work from it. No source names this result.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Planning and reviewing the company's internal (non-product) systems was placed here by decision (Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?").

What it does not hold, by recorded decision:

- **Buying.** What the plan calls for is sourced and bought through Procurement ([Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md); [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md), point 3).
- **Configuration and data of the HR/payroll, finance and billing systems.** Payroll & benefits and Accounting & financial reporting own the configuration and the data of their own system; the billing service's configuration and data sit in Revenue collection & billing operations (Decisions from review, "Who runs the corporation's HR/payroll and finance systems?", "Is the standard billing service part of the finance system?"). Planning states what is needed from a system; it decides nothing about a system's configuration or data.
- **The security policies.** They sit in Business Support's Security policy & risk; the plan works within them.

Graph relations (candidates): Procurement, "sourcing and purchase of what the plan calls for"; Security policy & risk (Business Support Team), "the security policies the plan works within"; Team budget, "planning of the corporation's own capital spending that the plan calls for".

## Roles

- Accountable: Workplace technology planner (`mgmt:role/workplace-technology-planner`).
- Contributing: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; state of the current devices and systems from the asset register); Workplace support agent (`mgmt:role/workplace-support-agent`; recurring problems and needs from support requests); Corporate buyer (`mgmt:role/corporate-buyer`; market and cost input on what the plan calls for).
- In this journey's stage, with the planner: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`) and Financial controller (`mgmt:role/financial-controller`), the roles of the owning functions (journey map, stage 1). They state what their function needs; they are not contributing roles of the capability in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can gather needs and draft the plan and reviews; a role holder approves it because it commits spending and priorities. In this draft the thing approved is the system requirements; who agrees the plan itself is a stage of another journey (*Planning workplace technology and internal systems*, stage 5).

## Starts when

The workplace technology plan calls for a new or replacement internal system (the journey's trigger, a candidate).

## Ends when

The system requirements are stated and approved, so that sourcing and contracting (stage 2, [Vendor sourcing and selection](vendor-sourcing-and-selection.md)) can work from them. The glossary's *Need for a purchase* is "what a Management Team subdomain or the workplace technology plan states is to be bought for the corporation".

## Exceptions

Settled by a recorded decision:

- The requirements would be met by buying something: it is sourced and bought through Procurement, not in Workplace technology & support.
- A statement of how the HR/payroll system, the finance system or the billing service is to be configured, or of its data, is not decided here: that sits with the subdomain that owns the system's configuration and data.
- The owning function has not accepted the requirements, or the security and data check has not been made: nothing passes to sourcing. The owning function states and accepts an internal system's or device's requirements before sourcing, confirms access and keeps or disposes of its own records; Workplace technology & support runs the platform (decisions-steward-survey.md, Shared Operations 12). The check records its result, not the underlying personal data (Shared Operations other 17).
- The plan changes, or no longer calls for the system, after the requirements are stated: sourcing stops (Shared Operations 12, option A).
- When AI works with no person present it acts within the limits of the approved offering; a person confirms each irreversible or outward effect (Shared Operations 15). Requirements passing to sourcing are confirmed by the planner's approval and the owning function's acceptance.

Not settled; each is an open question:

- The system is not one of the three a decision names an owner for (HR/payroll, finance, billing): which function owns it.
- The owning function's needs and the security policies, or the needs of two functions that share a system, cannot both be met.
- The requirements cannot be met within the funding the plan was agreed with.
- A system that is being replaced: whether the retirement of the old one (stage 6) is part of the requirements.

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- The placing of internal-systems planning in Workplace technology & support, and the split of platform administration from configuration and data (Management domain map, Decisions from review). Recorded, with no catalog entry: see Open questions.

## Used by

- `mgmt:journey/internal-system-lifecycle`, stage 1, "Requirements with the owning function".
- Also, per the graphs, and not covered by this draft: `mgmt:journey/workplace-technology-planning-cycle` (stages 1 and 2), `mgmt:journey/device-lifecycle-and-disposal` (stage 4), `mgmt:journey/mgmt-corporate-capital-spending` (stage 1) and `tech:journey/sandbox-lifecycle` (stage 2).

## Specification

[`../specifications/workplace-technology-planning.feature`](../specifications/workplace-technology-planning.feature)

## Contract

[`../contracts/workplace-technology-planning.md`](../contracts/workplace-technology-planning.md) (draft)

## Open questions

1. **What the stage produces and who approves it.** No source names the result of "Requirements with the owning function". This draft calls it the system requirements (a proposed name) and, following the graph's candidate mode, has the Workplace technology planner approve it. Decided that the owning function must also accept the requirements before sourcing starts (Shared Operations 12); whether the planner's approval stays beside it is not recorded.
2. **How the owning function's needs reach Workplace technology & support.** The context map's rows run from Workplace technology & support to Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations (platform administration and staff access). Those two rows are both ways and carry the function's system requirement needs and acceptance back; no row does so for Revenue collection & billing operations or for any other owning function.
3. **Which function owns an internal system other than the HR/payroll system, the finance system and the billing service.** Decisions name owners for those three only.
4. **Whether the billing service is an internal system in this journey.** The journey's stage 1 names the Payroll and benefits administrator and the Financial controller; no role of Revenue collection & billing operations is listed.
5. **Whether the security and data check is part of this stage.** Decided (Shared Operations 12): a security and data check is made before sourcing, and Business Support's policies arrive by their own context-map row. Where the check is made is still open. *Planning workplace technology and internal systems* has a stage "Security and data check of the plan" (Security risk assessment and Data protection impact checks, Business Support Team); this journey has Vendor security requirements at stage 2 and nothing at stage 1. The content of the security policies is not in the repository.
6. **Whether the workplace technology plan must be agreed before requirements are gathered**, and what "calls for" means when the plan is a draft. The plan's own journey has no catalog entries yet.
7. **What follows when the requirements do not fit the funding the plan was agreed with.** No context-map row links Workplace technology & support and Team budget; the graph relation is a candidate.
8. **Build or buy.** Whether an internal system may be built and not bought, and where that would be decided, is not recorded for the corporation's own systems; this journey goes from requirements to sourcing.
9. No catalog rule states that internal-systems planning sits in Workplace technology & support, or the split of platform administration from configuration and data; both are recorded in the domain map only.
10. The capability's other uses (the planning cycle, the review of systems, the refresh decision, capital spending planning, the Technical Team's sandboxes) are not written.
