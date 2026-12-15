---
id: pt:catalog/capability/marketing-material-compliance-check
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/marketing-material-compliance-check]
sources:
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - bss:catalog/contract/marketing-compliance-guidance
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - pt:catalog/contract/marketing-materials-production
  - pt:catalog/contract/campaign-management
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-048)
---

# Marketing material compliance check

The team's own check of its marketing material against advertising and marketing-consent rules, using Business Support's marketing compliance guidance, before the material is released or used in a campaign (steward survey, Marketing & Analytics Enablement 8). New with that decision; the graph node (`part_of pt:subdomain/marketing`, `requires bss:capability/marketing-compliance-guidance`, used at stage 3 of `pt:journey/marketing-campaign`) is listed for the Product Team graph and is a candidate until agreed.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team, by decision: "Checking a Product Team's own marketing material sits in a new Product Team capability in Go-to-Market, using Business Support's guidance" (Marketing & Analytics Enablement 8). (A subdomain says where the responsibility lives; it does not act.) The guidance comes from Marketing methods & training (Business Support Team, `bss:capability/marketing-compliance-guidance`), which approves none of a team's own marketing (that contract, guarantee 4).

## Roles

Accountable: the Product marketer (`pt:role/product-marketer`) (The Board, 9 December 2026: open register confirmations, point 3). The decision names the Product marketer (`pt:role/product-marketer`) as the role that approves campaigns and, by the open register (pt-048), approves the release of a checked piece; "Product marketer" is a role name and is not agreed.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Mode: AI-led and human-approved, with `deterministic` as a secondary mode. Provider: in-house (open register pt-048, 9 December 2026). The checks run against Business Support's guidance and fixed disclosure and consent checklists; the Product marketer approves release. Mode reason (proposed wording for the graph): "AI checks material against Business Support's advertising and consent guidance and fixed checklists; the Product marketer approves release because published claims bind the team." The realization is not yet proposed by Component sourcing.

## Starts when

- A piece of marketing material has been drafted in Marketing materials production and is to be released or used in a campaign (`pt:journey/marketing-campaign`, stage 3).
- A method or template the piece was made with is flagged as carrying a superseded constraint, and the team re-checks its own material made with it (Marketing & Analytics Enablement 3).

## Ends when

The piece is recorded as having passed the check, and may be approved and released; or it is recorded as not having passed, and is changed or dropped.

## Exceptions

Settled by decision:

- The check is the team's own; Business Support gives guidance and checks none of a team's material (Marketing & Analytics Enablement 8; `bss:catalog/contract/marketing-compliance-guidance`, guarantee 4).
- When a method or template is flagged as carrying a superseded constraint, the method stays available and the team re-checks its own material made with it (Marketing & Analytics Enablement 3).

Not settled; each is an open question:

- Which advertising and marketing-consent rules apply to each channel (US federal and state first, then Canada; the states are not listed). The RAG holds no source.
- What happens to a piece in circulation that does not pass a re-check.

## Rules it depends on

- [Business Support provides marketing and analytics methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).

## Used by

- `pt:journey/marketing-campaign`, stage 3 (by decision; not yet in the graph).

## Specification

[`../specifications/marketing-material-compliance-check.feature`](../specifications/marketing-material-compliance-check.feature)

## Contract

[`../contracts/marketing-material-compliance-check.md`](../contracts/marketing-material-compliance-check.md) (draft)

## Open questions

1. Settled for mode and provider (open register pt-048): see "How it is done"; the tool design is written (`tools/operations/marketing-material-compliance-check.yaml`). The accountable role (pt-049) was answered on 9 December 2026: the Product marketer.
2. Which advertising and marketing-consent rules apply, by channel and jurisdiction; the RAG holds no source.
3. Whether the check also covers material outside campaigns (sales material, launch messages).
4. What happens to material in circulation that fails a re-check after a flag.
