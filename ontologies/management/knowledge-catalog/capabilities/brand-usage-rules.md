---
id: mgmt:catalog/capability/brand-usage-rules
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/brand-usage-rules]
sources:
  - ontologies/management/domain-models/domain-map.md (Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?")
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, "Business Support Team | Brand & corporate communications | Marketing methods and training")
  - ontologies/business-support/domain-models/journey-map.md (Marketing method from identified need to retirement, stage 4)
  - ontologies/management/domain-models/journey-map.md (Changing the corporate brand, stage 3)
  - ontologies/product-team/domain-models/journey-map.md (Positioning the product, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/capability/corporate-brand-stewardship
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/capability/marketing-method-library
---

# Brand usage rules

Sets and applies the rules for using the corporate brand, leaving product brands to their Product Teams.

It holds the rules for using the Durion Software Solutions corporate brand and checks a use of the corporate brand against them. It does not keep the logos, design system or style guide themselves, which sit in [Corporate brand stewardship](corporate-brand-stewardship.md), and it sets no rule for a product brand, which stays with its Product Team. What the rules say is not recorded anywhere in the repository.

**Scope of this draft.** Written for `bss:journey/marketing-method-lifecycle`, stage 4, "Alignment with corporate brand usage rules": a shared marketing method or template Business Support has drafted is aligned with the corporate brand's usage rules before it is published in the shared library. The other journeys that use it are listed under Used by; they inform the scenarios only where the graph or a recorded decision supports them.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The subdomain holds "the Durion Software Solutions corporate brand (logos, design system and style guide) and its rules"; product brands, such as Positivity, stay with their Product Teams (Management domain map, Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?").

Business Support supplies marketing methods and training only and holds none of the corporate brand ([Business Support policy](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)). The only context-map row between the two is "Marketing methods and training", from Business Support into Brand & corporate communications. No row carries the usage rules out to Business Support or to Product Teams, and no row carries a drafted method or template in for alignment (open question 3).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- No contributing role is named in the graph. In this journey, stage 4, the Marketing methods steward (`bss:role/marketing-methods-steward`, Business Support Team) takes part; in `pt:journey/product-positioning`, stage 4, the Product marketer (`pt:role/product-marketer`, Product Team) shapes the product brand beside the corporate brand.

## How it is done

Candidate. Mode: AI-autonomous, with a secondary mode of AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can check brand use against the rules without case-by-case review; changes to the rules themselves need approval."

## Starts when

- In this journey: Business Support has drafted a marketing method or template, built in the advertising, consent and privacy constraints (stage 3), and it is to be aligned with the corporate brand usage rules (stage 4).
- In `mgmt:journey/corporate-brand-change`: a change to the corporate brand has been designed and the usage rules are to be updated with it (stage 3).
- In `pt:journey/product-positioning`: a Product Team shapes its product brand beside the corporate brand (stage 4).

## Ends when

- A check: the use of the corporate brand has been checked against the current usage rules and the finding recorded. What follows a finding that the use does not conform is not decided (open question 2).
- A change to the rules: the change is approved and the updated rules are current, or it is not approved and the rules stay as they were. ("The updated corporate brand and its usage rules are published and in use" is the outcome of `mgmt:journey/corporate-brand-change`, candidate.)

## Exceptions

Settled by a recorded decision, a catalog rule or the graph:

- **A product brand.** The usage rules are not applied to a product brand, which stays with its Product Team ([policy](../policies/outside-communications-in-the-corporations-name.md), point 2; domain map; graph description).
- **Business Support holds none of it.** Business Support does not set or change the usage rules; aligning its method is not making it the rules' owner (Business Support policy).
- **A change not approved.** A change to the rules themselves that has not been approved does not become a current rule (graph mode reason, candidate).

Not settled; each is an open question:

- How far a shared marketing method or template carries the corporate brand's usage rules (gap in `bss:journey/marketing-method-lifecycle`, stage 4; `bss.undecided.corporate-brand-in-marketing-methods`).
- What a finding that a use does not conform leads to: advice the team may act on, or a condition of publication.
- Who approves a change to the rules: a role holder (graph mode reason) or the Management Team by consensus (`mgmt:journey/corporate-brand-change`, stage 4).
- Where the line falls when one piece of material names both the corporation and a product (policy, open question 3).

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 1 and 2.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- The usage rules themselves are this capability's output; their content is not recorded.
- No external constraint is linked. The RAG holds no source on trademark use or protection in any jurisdiction (US federal or state; Canada).

## Used by

- `bss:journey/marketing-method-lifecycle`, stage 4, "Alignment with corporate brand usage rules".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/corporate-brand-change` (stage 3, "Update of usage rules"), `pt:journey/product-positioning` (stage 4, "Shaping of the product brand beside the corporate brand").

## Specification

[`../specifications/brand-usage-rules.feature`](../specifications/brand-usage-rules.feature)

## Contract

[`../contracts/brand-usage-rules.md`](../contracts/brand-usage-rules.md) (draft)

## Open questions

1. **How far shared methods and templates carry the corporate brand's usage rules.** The journey's stage 4 gap asks for agreement from `mgmt-strategy-governance`; no decision is recorded. For the steward: it changes the specification's outcome at stage 4.
2. **What a finding of non-conformity leads to.** Whether a check's finding is advice or a condition of publishing a method (or of a team's own material). The usage rules are not among the constraints a team must accept as they are (`CLAUDE.md`, context-map design rules: Management-approved standards, Business Support's security and privacy policies, legal and financial obligations), unless they are approved as a standard. For the steward: it changes the specification's outcome.
3. **No context-map row.** No row carries the usage rules out to Business Support or Product Teams, or a drafted method or template in for alignment, or the finding back. No cross-domain contract is written.
4. **Who approves a change to the rules** (same question as `mgmt.undecided.brand-change-approver` for the brand itself).
5. **What the rules say.** Their content is not recorded; until it is, a check has nothing to apply.
6. **Corporate and product brand on the same material** (policy, open question 3).
7. Outside evidence: no source in the RAG on trademark use. See the notes of this run (`evidence_needed`).
