---
id: pt:catalog/contract/marketing-material-compliance-check
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/marketing-material-compliance-check
graph_nodes: [pt:capability/marketing-material-compliance-check]
sources:
  - pt:catalog/capability/marketing-material-compliance-check
  - pt:catalog/specification/marketing-material-compliance-check
  - pt:catalog/contract/marketing-materials-production
  - pt:catalog/contract/campaign-management
  - bss:catalog/contract/marketing-compliance-guidance
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-048)
---

# Marketing material compliance check: capability contract

Promises the team, and whoever releases or uses its marketing material, that a piece is released or used in a campaign only once the team's own check of it against advertising and marketing-consent rules, using Business Support's marketing compliance guidance, has passed; and that material made with a method or template flagged as carrying a superseded constraint is re-checked (steward survey, Marketing & Analytics Enablement 3 and 8). It sits in **Marketing** (Product Team, Go-to-Market). The grouping of inputs and outputs is *Proposed*. It states no law; which rules apply is open.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The draft piece | A piece of marketing material awaiting release or use | Marketing (`pt:capability/marketing-materials-production`, same subdomain) | *Proposed:* no, as *Proposed*; Open (as that contract, open question 6) | always |
| Marketing compliance guidance | The advertising, consent and privacy constraints built into Business Support's methods and templates | Marketing methods & training, Business Support Team (`bss:capability/marketing-compliance-guidance`; row "marketing methods, training") | no | always |
| Superseded-constraint flag | That a method or template the team used carries a superseded constraint | Marketing methods & training, Business Support Team (`bss:catalog/contract/marketing-compliance-guidance`, guarantee 5) | no | when a method or template is flagged |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The check result | That the piece passed or did not pass the check | Marketing (Marketing materials production; Campaign management) | no |

## Preconditions

1. A piece of marketing material has been drafted (scenario "The team checks its own material using Business Support's guidance").

## Guarantees

1. The check is the team's own and is recorded for each piece; Business Support checks none of the team's material ("The team checks its own material using Business Support's guidance"; Marketing & Analytics Enablement 8; `bss:catalog/contract/marketing-compliance-guidance`, guarantee 4).
2. A piece that has not passed the check is not released or used in a campaign ("A piece that has not passed the check is not released or used").
3. When a method or template the team used is flagged, the team re-checks its own material made with it; the method stays available while flagged ("Material made with a flagged method or template is re-checked"; Marketing & Analytics Enablement 3).

## Error behaviour

New codes are listed as "Code needed" until they are in the team's `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A piece is to be released or used and has not passed the check | `pt.not-ready.marketing-material-compliance-not-checked` | It is not released or used (guarantee 2) | Check the piece, or change it and check it again |
| Business Support is asked to check the team's material | `bss.declined.team-marketing-not-approved-by-business-support` | The team's material stays its own (guarantee 1) | Check it within the team, using the guidance |
| *Proposed.* It must be known which advertising and marketing-consent rules a piece must meet for a channel or jurisdiction | `pt.undecided.marketing-compliance-check-before-release` | No piece is presented as having passed a check against rules nobody has stated | Stop and raise the open question (open question 2). Who checks is settled (Marketing & Analytics Enablement 8) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 1 and the Business Support row.
- Guarantees 2 and 3 rest on the steward-survey decisions (Marketing & Analytics Enablement 3 and 8), not yet on a catalog rule.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/marketing-material-compliance-check` | requires | `bss:capability/marketing-compliance-guidance` | The check uses Business Support's guidance (Marketing & Analytics Enablement 8). Now in the graph |
| `pt:capability/campaign-management` | requires | `pt:capability/marketing-material-compliance-check` | A campaign uses only checked material (that contract, guarantee 10). Now in the graph |

## Links

- Capability entry: [`../capabilities/marketing-material-compliance-check.md`](../capabilities/marketing-material-compliance-check.md)
- Specification: [`../specifications/marketing-material-compliance-check.feature`](../specifications/marketing-material-compliance-check.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support steward survey, Marketing & Analytics Enablement 3 and 8; open register pt-048 and pt-049 (The Board, 9 December 2026)
- Cross-domain contracts it relies on: [`marketing-methods-training-to-marketing-marketing-methods-training`](../../../business-support/knowledge-catalog/contracts/marketing-methods-training-to-marketing-marketing-methods-training.md) carries the guidance and the flag.

## Open questions

1. Settled for mode and provider (open register pt-048): AI-led and human-approved, secondary deterministic, in-house; the Product marketer approves release; the tool design is written. The accountable role (pt-049) was answered on 9 December 2026: the Product marketer (`pt:role/product-marketer`).
2. Which advertising and marketing-consent rules apply, by channel, US state and (if Canada is in scope) province; the RAG holds no source.
3. Whether the check also covers material outside campaigns (sales material, launch messages).
4. What happens to material in circulation that fails a re-check after a flag.
