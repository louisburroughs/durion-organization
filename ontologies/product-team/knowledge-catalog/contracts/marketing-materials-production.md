---
id: pt:catalog/contract/marketing-materials-production
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/marketing-materials-production
graph_nodes: [pt:capability/marketing-materials-production]
sources:
  - pt:catalog/capability/marketing-materials-production
  - pt:catalog/specification/marketing-materials-production
  - pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/management/domain-models/reviews/open-register-4/ (pt4-063)
---

# Marketing materials production: capability contract

Promises whoever releases or uses the team's marketing material (campaigns, sales) that each piece has been checked and approved by the accountable role, describes the product only in the published language of the approved catalog, and is the team's own work. It sits in **Marketing** (Product Team, Go-to-Market). Written for `bss:journey/marketing-method-lifecycle`, stage 6, and to hold for `pt:journey/marketing-campaign`, `pt:journey/product-launch` and `pt:journey/catalog-change-to-market-material`. The grouping of inputs and outputs, and the terms "material need" and "piece of marketing material", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The material need | What the piece is for and where it will be used | Product marketer (`pt:role/product-marketer`); Campaign management (same subdomain) | no | always |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control (`pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning`) | no | always, for any description of what the product does |
| The team's positioning | Who the product is for and how it is described, as the team agreed it | Marketing (`pt:capability/product-positioning`, same subdomain) | no | *Proposed:* Open: whether it is a condition is not recorded (open question 5) |
| Marketing methods and templates | Shared methods and templates, with the constraints Business Support has built into them | Marketing methods & training, Business Support Team (row "marketing methods, training") | no | when the team uses them; not a condition (Business Support policy) |
| Superseded-constraint flag | That a method or template the team used carries a superseded constraint; the method stays available | Marketing methods & training, Business Support Team (`bss:catalog/contract/marketing-compliance-guidance`, guarantee 5; Marketing & Analytics Enablement 3) | no | when a method or template is flagged |
| Corporate brand usage rules | The rules for using the corporate brand's own name and marks | Brand & corporate communications, Management Team. Not a condition: corporate brand rules do not bind a product brand (Go-to-Market 12; pt-110) | no | *Proposed:* when a piece names both brands |
| The approval of the piece | That the accountable role, having checked the piece, approves or declines it | Product marketer (`pt:role/product-marketer`) | no | always, before release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft piece | A piece of marketing material awaiting the accountable role's check | Product marketer | *Proposed:* no, as *Proposed*; Open (open question 6) |
| The approved piece | A piece of marketing material the accountable role approved for release | Marketing (`pt:capability/campaign-management`, same subdomain); Sales & customer contracts (Go-to-Market shared kernel); through campaigns, to prospects and to marketing channels and agencies (Product Team context map, external parties, through Marketing's anti-corruption layer) | *Proposed:* no, as *Proposed*; Open (open question 6) |

## Preconditions

1. A material need has been stated (scenario "An approved piece of material can be released", first Given; entry, Starts when).
2. Before release or use in a campaign: the Product marketer has checked and approved the piece (same scenario, When; "A piece that is not approved is not released").

## Guarantees

1. An approved piece can be released for the team's marketing ("An approved piece of material can be released").
2. A piece that is not approved is never released or used in a campaign ("A piece that is not approved is not released").
3. A declined piece does not stand; a piece approved earlier for the same need stays as it was ("A declined piece does not stand").
4. What a piece says the product does comes only from the approved catalog; evidence, proposals and drafts are not described as the product's behaviour ("Material describes the product only in the published language"; cross-domain contract).
5. The material is the team's own: Business Support provides methods, templates and training and does not produce it ("The team produces its own material with Business Support's methods"; Business Support policy).
6. When a method or template the team used is flagged as carrying a superseded constraint, the team re-checks its own material made with it, in Marketing material compliance check (steward survey, Marketing & Analytics Enablement 3 and 8; no scenario here, see `pt:catalog/specification/marketing-material-compliance-check`).

7. Corporate brand rules do not bind the product brand: a piece carrying only the product brand is not held to them (Go-to-Market 12; open-register pt-110). *Proposed:* **Proposal:** for a piece that names both brands, the corporate brand's rules apply to the corporate brand's own name and marks wherever they appear, and the product brand part stays the team's.

The check against advertising and marketing-consent rules sits in Marketing material compliance check (Marketing & Analytics Enablement 8); which rules apply is open. It promises nothing about the disclosure gate or about finding material in circulation (open questions 1, 2 and 4).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A piece is to be drafted and no material need has been stated | `pt.not-ready.marketing-material-need-not-stated` (*new*) | Nothing is drafted | State what the piece is for and where it will be used |
| A piece is to be released or used and has not been approved | `pt.not-ready.marketing-material-not-approved` (*new*) | It is not released or used (guarantee 2) | Take the draft to the accountable role's check |
| The piece is declined at the check | `pt.declined.marketing-material-not-accepted` (*new*) | The draft does not stand (guarantee 3) | Change the piece and propose it again |
| *Proposed.* A piece is looked for and none is recorded | `pt.not-found.marketing-material-not-found` (*new*) | Nothing is returned | State the material need |
| A term or rule the piece would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not described with it (guarantee 4) | Check whether the entry is approved |
| The piece would rest on an entry not yet approved | `pt.not-ready.entry-not-approved-for-publishing` | The entry is treated as evidence or a proposal (guarantee 4) | Wait for approval, or write the piece without it |
| *Proposed.* Catalog content itself would be published outside the team in a piece, and it is not decided where describing the product ends and publishing catalog content begins (narrowed to that boundary, fourth open register pt4-063; a publication of catalog content itself is the team's consensus decision on row 130, not this capability's) | `pt.undecided.publication-outside-the-team` | Nothing is published on a guess | Stop and raise the open question (open question 7) |
| Business Support is asked to produce the material | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods and templates (guarantee 5) | Produce the material itself; may ask for training or help applying a method |
| *Proposed.* It must be known which advertising and marketing-consent rules the piece must meet | `pt.undecided.marketing-compliance-check-before-release` (*new*) | No piece is presented as having passed a check against rules nobody has stated | Stop and raise the open question (open question 1). Who checks is settled: Marketing material compliance check (Marketing & Analytics Enablement 8) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 5 and the Business Support row.
- Guarantee 4 rests on `pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning` and the Product Team context map ("Published language").
- Guarantees 1 to 3 rest on decided scenarios of the accepted specification.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company` is not applied: product marketing passes no disclosure gate (Marketing & Analytics Enablement 9; needs agreement from `mgmt-strategy-governance`).

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/marketing-method-library` | precedes | `pt:capability/marketing-materials-production` | Stage 5 before stage 6. Not `requires`: the team needs no method to produce material |
| `bss:capability/marketing-template-provision` | precedes | `pt:capability/marketing-materials-production` | Stage 2 (templates drafted) before stage 6 (use). Mere order; templates are not a condition |
| `pt:capability/marketing-materials-production` | parallel_with | `pt:capability/campaign-management` | Same stage (6). In `pt:journey/marketing-campaign` planning (stage 2) comes before materials (stage 3) and delivery (stage 5) after; no single order holds, so none is reported |

`pt:capability/product-positioning` parallel_with this capability is reported in that contract.

## Links

- Capability entry: [`../capabilities/marketing-materials-production.md`](../capabilities/marketing-materials-production.md)
- Specification: [`../specifications/marketing-materials-production.feature`](../specifications/marketing-materials-production.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (not applied; open)
- Decisions: Business Support steward survey, Marketing & Analytics Enablement 3, 8 and 9; Product Team steward survey, Go-to-Market 12; open registers pt-110 and pt4-063. Product Team domain map, authority table; Management Team domain map, Decisions from review (product brands stay with Product Teams).
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-marketing-accurate-positioning.md`](catalog-stewardship-change-control-to-marketing-accurate-positioning.md) (receiving side; its "Links" note that no capability contract existed on this side is now answered by this contract). The row "Marketing | marketing methods, training" is owned on Business Support's side; no cross-domain contract exists for it.

## Open questions

1. Settled in part (steward survey, Marketing & Analytics Enablement 8): the team checks its own material in Marketing material compliance check, using Business Support's guidance. Still open: the rules themselves (US federal and state first, then Canada) are not in the RAG. The rules are in Business Support's RAG at federal level only (`bss:rag/research-note-marketing-and-consent`, evidence not policy); no state or province is checked (E-01).
2. Settled (Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`.
3. Settled (open-register pt-110, Go-to-Market 12): corporate brand rules do not bind product material that carries the product brand only; the undecided code on corporate brand rules for product marketing is retired. The Proposal for material naming both brands stays a Proposal.
4. How material in circulation is tracked so that it can be found and corrected after a change of meaning.
5. Whether the agreed positioning is a condition of producing material.
6. Whether material may name or show a person, and on what consent.
7. Where describing the product ends and publishing catalog content outside the team begins.
