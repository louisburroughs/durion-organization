---
id: bss:catalog/policy/marketing-and-analytics-methods-and-training-only
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes:
  - bss:domain/marketing-analytics-enablement
  - bss:capability/analytics-method-library
  - bss:capability/goal-and-measure-setting-methods
  - bss:capability/market-and-competitor-research-methods
  - bss:capability/marketing-method-library
  - bss:capability/reporting-standards-definition
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)
---

# Marketing and analytics: methods and training only

Methods and training for marketing and analytics sit in Marketing & Analytics Enablement. Product Teams, and the Management Team, produce their own marketing and their own analytics. Supplying a method produces no team's marketing, research or analysis, sets no goal, measure or target for a team, and is never a routine approval of what a team does with the method.

It restates recorded text.

## Where it is recorded

- Business Support domain map, Marketing & Analytics Enablement: "Business Support supplies the methods and the training. Product Teams, and the Management Team, produce their own marketing and their own analytics." (`ontologies/business-support/domain-models/domain-map.md`, "Domains and subdomains").
- The same map, Scope decisions, "Marketing and business analytics": "Business Support provides **methods and training** only. Product Teams and the Management Team produce their own marketing and analytics."
- Business Support context map, section 2, "Marketing & Analytics Enablement → Product Teams and Management Team", open host service: "Methods, templates and training are published once. Each team produces its own marketing and analysis with them." (`ontologies/business-support/domain-models/context-map.md`).
- The same map, design principle 2, "Enable, don't gate": "Interfaces carry advice, options and services."
- The same map, section 4, Product Teams: "Hiring decisions, pricing within limits, customer relationships, marketing and analysis stay with the team."

## What it does not change

- The non-negotiable legal, security, privacy and financial constraints still apply to a team's marketing and analysis, with an explanation and help to meet them (context map, design principle 2). This rule does not state them.
- The corporate brand and corporate communications sit with the Management Team; product brands stay with Product Teams (Management domain map). This rule moves neither. The corporate brand rules are advice for a team's product marketing and for Business Support's methods unless approved as a standard, and product marketing passes no disclosure gate (Business Support steward-survey decision, Marketing & Analytics Enablement 9; needs agreement from `mgmt-strategy-governance`).
- Checking a Product Team's own marketing material sits with the team, in a Product Team capability in Go-to-Market that uses Business Support's guidance; the Product marketer approves campaigns within an approach the team agreed by consensus (Marketing & Analytics Enablement 8; needs agreement from `pt-go-to-market`).
- Reporting standards are shared definitions teams adopt by choice; only those needed for company-wide reporting go to the Management Team's Standards for approval and then bind, as Management-approved standards (Marketing & Analytics Enablement 10; needs agreement from `mgmt-shared-operations`).

## Classification

`application-policy`: a choice about how Durion works that a recorded decision could change.

## Open questions

- Where help with applying a method stops and doing the team's marketing or analysis begins is not defined beyond the scope decision (gap in `bss:journey/method-application-help`, stage 2).
- The sources name Product Teams and the Management Team. Whether the Technical Team, or Business Support's own domains, use the methods is not recorded.
- Whether one Business Support-wide rule should replace the per-domain rules (this one, `procurement-advice-is-advisory`, `financial-advice-is-advisory` and `screening-is-advisory`) is for the steward; the same question is open on those entries.
