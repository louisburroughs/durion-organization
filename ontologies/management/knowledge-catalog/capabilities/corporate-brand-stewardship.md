---
id: mgmt:catalog/capability/corporate-brand-stewardship
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-brand-stewardship]
sources:
  - ontologies/management/domain-models/domain-map.md (Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?")
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, "Business Support Team | Brand & corporate communications | Marketing methods and training")
  - ontologies/business-support/domain-models/domain-map.md (Marketing & Analytics Enablement; Scope decisions, "Marketing and business analytics")
  - ontologies/business-support/domain-models/journey-map.md (Method support for the Management Team's own marketing and analysis, stage 4; IP registration from proposal to maintained registration, stage 1)
  - ontologies/management/domain-models/journey-map.md (Changing the corporate brand)
  - ontologies/product-team/domain-models/journey-map.md (Positioning the product, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training
---

# Corporate brand stewardship

Maintains the Durion Software Solutions logos, design system and style guide.

It keeps the corporate brand. It does not keep a product brand, which stays with its Product Team, and it does not set the rules for using the corporate brand, which are a separate candidate capability in the same subdomain (`mgmt:capability/brand-usage-rules`, no entry yet).

**Scope of this draft.** Written for `bss:journey/management-team-method-support`, stage 4, "Use by the Management Team": the Management Team keeps its corporate brand with the shared marketing methods and training Business Support supplies. The other journeys that use it are listed under Used by; their stages inform the scenarios only where the graph or a recorded decision supports them.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The subdomain holds "the Durion Software Solutions corporate brand (logos, design system and style guide) and its rules"; product brands, such as Positivity, stay with their Product Teams (Management domain map, Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?").

Business Support supplies methods and training only; the Management Team produces its own marketing ([Business Support policy](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)). The context map carries "Marketing methods and training" from Business Support into Brand & corporate communications, realized by Business Support's [cross-domain contract](../../../business-support/knowledge-catalog/contracts/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md), which says Business Support "holds none of its brand".

Graph relation (candidate): Business Support's Marketing methods & training ("source of marketing methods and training").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- No contributing role is named in the graph. In `mgmt:journey/corporate-brand-change` the Chief executive officer takes part in the decision on a change (stage 4, through Consensus decision-making); in `pt:journey/product-positioning` the Product marketer (`pt:role/product-marketer`) shapes the product brand beside the corporate brand (stage 4).

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can produce and maintain brand assets and the style guide; a role holder approves changes to the company's identity."

## Starts when

In this journey: the Management Team has the methods and training it asked for and keeps its corporate brand with them (stage 4). In `mgmt:journey/corporate-brand-change`: a brand refresh is decided, or a team asks for a change or a new element in the corporate brand.

## Ends when

A change to the corporate brand is approved and the updated logos, design system or style guide are published as the current corporate brand; or the change is not approved and the brand stays as it was. ("The updated corporate brand and its usage rules are published and in use" is the outcome of `mgmt:journey/corporate-brand-change`, candidate.)

## Exceptions

Settled by a recorded decision or a catalog rule:

- **A product brand.** A change to a product brand is not made here; it stays with the Product Team ([policy](../policies/outside-communications-in-the-corporations-name.md), point 2; domain map).
- **Business Support keeps none of it.** Business Support's methods and training are used; Business Support does not set or change the corporate brand, and its methods are not a condition of the brand's upkeep (Business Support policy; cross-domain contract, Permitted interactions).
- **Not approved.** A change a role holder has not approved does not become the corporate brand (graph mode reason, candidate).

Not settled; each is an open question:

- Who approves a change: a role holder (graph mode reason) or the Management Team by consensus (`mgmt:journey/corporate-brand-change`, stage 4).
- How the corporate design system relates to the Technical Team's design system (gap in `mgmt:journey/corporate-brand-change`, stage 5).
- Whether outside design help is bought through Procurement (gap in the same journey, stage 2).
- How far Business Support's methods carry the corporate brand's usage rules (`bss.undecided.corporate-brand-in-marketing-methods`).

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 1 and 2.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- The corporate brand's usage rules (candidate capability `mgmt:capability/brand-usage-rules`); their content is not recorded.
- No external constraint is linked. The RAG holds no source on trademark protection or registration in any jurisdiction (US federal or state; Canada).

## Used by

- `bss:journey/management-team-method-support`, stage 4, "Use by the Management Team".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/corporate-brand-change` (stages 1 and 2), `bss:journey/ip-registration` (stage 1), `pt:journey/product-positioning` (stage 4).

## Specification

[`../specifications/corporate-brand-stewardship.feature`](../specifications/corporate-brand-stewardship.feature)

## Contract

[`../contracts/corporate-brand-stewardship.md`](../contracts/corporate-brand-stewardship.md) (draft)

## Open questions

1. **Who approves a change to the corporate brand.** The graph's mode reason says "a role holder approves changes to the company's identity"; `mgmt:journey/corporate-brand-change` puts the decision in Consensus decision-making with the Chief executive officer and the Brand and communications steward. Which holds, and for which kinds of change. For the steward: it changes the specification's outcome.
2. **Corporate and technical design systems.** How the corporate design system relates to the Technical Team's reusable design systems (journey gap); needs agreement from `tech-architecture-standards` (Design systems & UX practices).
3. **Roll-out.** No context-map row carries the corporate brand (logos, design system, style guide) out to the other teams; `mgmt:journey/corporate-brand-change` publishes it through Internal corporate announcements.
4. **Registration.** In `bss:journey/ip-registration`, stage 1, a registration may be proposed with this capability (for example of a logo); no context-map row carries a proposal from Brand & corporate communications to Business Support's IP work, and which IP Durion registers is not decided (Management journey gap, `mgmt:journey/ip-assignment-approval` stage 4). Durion's IP is owned in Product portfolio management.
5. **Training request.** How the Management Team's request for methods or training reaches Business Support: the context-map row is one-way (cross-domain contract, open question 2).
6. Outside design help through Procurement (journey gap).
7. Outside evidence: no source in the RAG on trademark law. See the notes of this run (`evidence_needed`).
