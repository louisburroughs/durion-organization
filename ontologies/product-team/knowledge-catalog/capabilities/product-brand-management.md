---
id: pt:catalog/capability/product-brand-management
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-brand-management]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/product-positioning
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/capability/brand-usage-rules
  - mgmt:catalog/capability/corporate-brand-stewardship
  - mgmt:catalog/contract/media-relations
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 12)
---

# Product brand management

Creates and looks after the product's own brand, beside the corporate brand (graph description). In the journey *Positioning the product* (`pt:journey/product-positioning`) it is stage 4, "Shaping of the product brand beside the corporate brand"; the journey's outcome is that "the team has agreed positioning and a product brand that use the product ontology's approved language".

## Where it sits

Subdomain **Marketing** (`pt:subdomain/marketing`), Go-to-Market domain, Product Team. A subdomain says where the responsibility lives; it does not act.

Product brands, such as Positivity, stay with their Product Teams; the Durion Software Solutions corporate brand (logos, design system and style guide) and its rules sit in Brand & corporate communications, Management Team (Management domain map, Brand & corporate communications row and Decisions from review, "Who owns the corporate brand and corporate communications?"; [policy](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), points 1 and 2).

The graph relates the capability to **Brand & corporate communications** (`mgmt:subdomain/brand-corporate-communications`): "the corporate brand and its usage rules". No context-map row, in either team's map, carries anything between that subdomain and Marketing (open question 1).

## Roles

- **Accountable:** Product marketer (`pt:role/product-marketer`).
- **Contributing:** none in the graph. On stage 4 of the journey the Brand and communications steward (`mgmt:role/brand-communications-steward`, Management Team) takes part, for the corporate brand beside which the product brand is shaped.
- At the team's agreement (stage 5) the journey names the Consensus facilitator (`pt:role/consensus-facilitator`); the graph gives that role no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given: "Brand identity is a creative and reputational judgement beside the corporate brand; AI helps produce options and check consistency."

*Proposed* (shape only): a **draft product brand** (as the Product marketer has shaped it, not yet agreed) and the **team's product brand** (the one the team agreed). What a product brand is made of (a name, marks, a voice, visual elements) is not recorded (open question 4).

## Starts when

- In this journey: the positioning has been drafted (stage 3) and the product brand is to be shaped beside the corporate brand (stage 4). The journey starts when "a new product starts, the market changes, or the team agrees that the current positioning no longer fits".
- Other journeys bring the capability in, read for triggers only: a team creates a brand that may be Durion IP (`bss:journey/ip-recording`, stage 1, "Notice of the new asset"); an enquiry from the press about a product brand is referred to the team (`mgmt:journey/media-enquiry`, stage 2, "Referral of product-brand enquiries").

## Ends when

- The team has reached consensus on the product brand, the consensus is recorded in the Team decision record, and it stands as the team's product brand (journey outcome; stage 5; steward survey, Go-to-Market 12).
- Or the team has not reached consensus and the draft stays a draft; any product brand agreed earlier stays as it was.

## Exceptions

Settled by a recorded decision, the catalog or the graph:

- **The corporate brand's rules do not bind a product brand**, and a product brand stands as the team's once its consensus is recorded in the Team decision record (steward survey, Go-to-Market 12).
- **A draft is not the brand.** Options AI produces, and a draft, are not the team's product brand until the team has agreed it by consensus (graph mode reason; journey outcome; [Consensus, never voting](../invariants/consensus-not-voting.md)). No vote or tie-breaker settles it.
- **The corporate brand is not changed here.** The corporate brand and its rules sit in Brand & corporate communications. A team that needs a change or a new element in the corporate brand asks for it there (`mgmt:journey/corporate-brand-change`, trigger, "a team asks for a change or new element in the corporate brand").
- **The product brand is not changed there.** A change to a product brand brought to Brand & corporate communications is not made there; the product brand stays with its team (`mgmt.not-permitted.product-brand-change`; policy, point 2).
- **No IP is assigned here.** Durion's intellectual property is owned in Product portfolio management and assigned only by the Management Team; Business Support's Intellectual property support records IP and prepares assignments and registrations ([policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), points 1 to 4). Licensing Durion's IP to others is out of scope for now (point 5), so whether a team may license its product brand is not answered here.
- **Business Support supplies methods, not the brand** ([Business Support policy](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)).

Not settled; each is an open question:

- Which brand's rules govern material that names both the corporation and the product (`mgmt.undecided.corporate-and-product-brand-boundary`; open question 1).
- Whether a new product brand must be notified to Intellectual property support for recording (gap on `bss:journey/ip-recording`, stage 1).
- Whether material that carries the product brand passes Governance's disclosure gate when it leaves the company.
- Where in the team a referred press enquiry about the product brand is answered.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team invariant).
- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team policy), point 2: product brands stay with their Product Teams.
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team policy).
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support policy).
- No external constraint is linked. The RAG holds no source on trademark clearance, use or registration (US federal or state; Canada).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-positioning`, Positioning the product | 4, Shaping of the product brand beside the corporate brand |
| `mgmt:journey/media-enquiry`, Answering a media enquiry | 2, Referral of product-brand enquiries |
| `bss:journey/ip-recording`, Recording of a new IP asset | 1, Notice of the new asset |

This draft was written for the first row; the others were read for triggers only.

## Specification

[`../specifications/product-brand-management.feature`](../specifications/product-brand-management.feature)

## Contract

[`../contracts/product-brand-management.md`](../contracts/product-brand-management.md) (draft)

## Open questions

1. **Material that names both brands.** Settled (Go-to-Market 12): the corporate brand's rules do not bind a product brand, as the Management Team's draft contract for Brand usage rules already says (`mgmt.not-permitted.usage-rules-applied-to-product-brand`). Still open: material that names both (`mgmt.undecided.corporate-and-product-brand-boundary`), and the context-map row linking Brand & corporate communications with Marketing. Needs agreement from `mgmt-strategy-governance`.
2. **Notice of a new product brand for IP recording.** `bss:journey/ip-recording` stage 1 names this capability, with the gap "No capability obliges teams to notify Legal of new IP; trigger route not decided". No context-map row carries it. Needs agreement from `bss-legal`.
3. **Disclosure gate.** Settled (Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`.
4. **What a product brand consists of**, and how it relates to the product's own design system, which sits in Product design & UX (domain map). Needs agreement from `pt-product-development`.
5. **A referred press enquiry about the product brand.** Media relations refers it to the team (`mgmt:catalog/contract/media-relations`, guarantee 4), but no context-map row carries the referral (`mgmt.undecided.media-enquiry-referral-link-not-agreed`), and where in the team the answer sits is not recorded. The referral would carry the journalist's identity (personal data).
6. **Ownership words.** "Product brands stay with their Product Teams" (Management domain map) and "Durion's intellectual property is owned in Product portfolio management" (IP policy) both hold; whether a product brand that is Durion IP is owned in Product portfolio management and looked after by the team is not stated.
7. **Outside evidence:** trademark clearance, use and registration (US federal, then the states involved; then Canada) are not in the RAG.
