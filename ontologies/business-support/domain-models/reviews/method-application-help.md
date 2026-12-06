---
id: bss:domain-model/review/method-application-help
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Help for a team applying a method

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/method-application-help` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Which Product Team subdomain is the counterpart for compliant-path design: the context-map row's Product roadmap & improvement, the graph's Go-to-market, or whichever subdomain asks (Marketing, Business analytics in this journey)? | a specification's outcome and the cross-domain contract's counterpart (who receives the alternatives) |
| `bss-legal-1` | What follows when no compliant alternative is found, or a team keeps to its blocked path? | a specification's outcome (no scenario written; raised as bss.undecided.no-compliant-path-found) |
| `pt-go-to-market-1` | Do agreed sales targets go to Team budget & P&L directly (a new context-map row Sales & customer contracts to Team budget & P&L), or only through revenue expectations from Pricing & subscriptions? | The stages of pt:journey/commercial-goal-setting (stage 5 and its 'Leads to' Finance) and the outcome of the sales-target-setting specification (a hand-over scenario to the budget). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | pt:subdomain/marketing | Compliant alternatives for a team applying a marketing method (the row runs to Product roadmap & improvement) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | pt:subdomain/business-analytics | Compliant alternatives for a team applying an analytics method |
| `bss-legal-1` | bss:subdomain/marketing-methods-training | bss:subdomain/regulatory-compliance-advisory | Referral of a legal question raised while a team applies a shared method (stage 2 to stage 4); also Business analytics methods & training |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/compliance | Referral of a reserved matter only the Management Team's Compliance can settle (bss:journey/compliant-path-design stage 6 gap) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | Management Team (asker per the journey trigger) | Compliant alternatives for the Management Team's own use of a method; only the row 'obligations', two-way, exists |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | external party: third-party legal expert service | The path question and the service's advice back; the context map names External law firms (specialist advice), not the service |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/team-budget-pl | The team's agreed sales targets, for the budget and forecast (graph edge 'use of the targets in the budget and forecast'; Team finance steward contributes). The only row into Team budget & P&L from Go-to-Market is 'revenue expectations' from Pricing & subscriptions. |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/consensus-decisions-escalation | The draft of the marketing goals, for the team's consensus (graph edge 'the team's agreement of the goals by consensus'). The consensus contract accepts matters from any of the team's domains, but no context-map row carries them. |
| `pt-go-to-market-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/consensus-decisions-escalation | The draft of the sales targets, for the team's consensus (graph edge 'the team's agreement of the targets by consensus'). |
| `pt-go-to-market-1` | bss:subdomain/business-analytics-methods-training | pt:subdomain/sales-customer-contracts | The goal and measure-setting method and common metric definitions (graph edge 'source of common metric definitions'); the row 'analytics methods, training' lands in Business analytics only. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Legal constraints that marketing and analytics methods commonly meet (advertising and consumer protection, marketing communications, use of customer data in analysis) | US federal (FTC) and the states involved (not listed); then Canada (federal and provinces) | FTC guidance (ftc.gov); US Code and CFR via Cornell LII; Canadian federal statutes and regulator guidance (candidate for the allow-list) |
| `bss-legal-1` | Whether outside law restricts who may give legal advice, and whether advice passed on by a role that is not a lawyer stays protected from disclosure | US states first, then Canada | ABA Model Rules (americanbar.org) and state rules of professional conduct; Canadian law society rules (candidate for the allow-list) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | The Business Support graph relates bss:capability/compliant-path-design to pt:domain/go-to-market as 'typical requester', while both teams' context maps carry 'compliant-path design' only to the Product Team's Product roadmap & improvement (ontologies/business-support/domain-models/context-map.md section 4; ontologies/product-team/domain-models/context-map.md, Business Support Team). Not resolved; affects the cross-domain contract's counterpart. Needs agreement from pt-product-development and pt-go-to-market. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | bss.undecided.no-compliant-path-found and bss.undecided.personal-data-to-legal-expert-service are reused; add bss:catalog/contract/compliant-path-design to their raised_by in errors.md. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Glossary holds 'Compliant-path design' (legal) and 'Compliant path' (privacy, from data protection impact checks); whether they are one thing for a team and who brings legal and privacy alternatives together. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | 'Enable, don't gate' and the constraints a team must accept as they are have no catalog policy; this capability and Legal constraint explanation both rest on context-map design principle 2. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service is the context map's External law firms party, and how stage 3 'Specialist advice from outside counsel' of bss:journey/compliant-path-design relates to it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Which US states (and whether Canada) an alternative must meet; the states where people and customers are located are not listed. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Whether compliant alternatives are kept, where and for how long (no retention period). | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | Period goals and targets are set for, and how often. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | What the measures, segments and channels are, and whether measures must use Business Support's common metric definitions (needs agreement from bss-marketing-analytics-enablement). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | How agreed goals or targets are changed (same open question as decision revisiting in the team decision record). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether baselines are a condition of drafting goals or targets. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | How marketing goals bear on the marketing fund committed from the profit share (pt:journey/profit-funded-marketing-and-r-d, stage 1); needs agreement from pt-finance. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether sales targets may name a customer who is a person; needs agreement from bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Role at stage 3 of bss:journey/method-application-help: the journey names the Product marketer and the Business analyst; the graph makes the Account executive accountable for sales target setting. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether agreed goals and targets are entered in the team decision record. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No edges reported to the stage 4 referrals (legal-constraint-explanation, compliant-path-design, data-protection-impact-checks): a referral happens only when a legal or privacy question arises, and no source orders them. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | Existing codes cited by the two new contracts (raised-by lists may be extended): pt.declined.consensus-not-reached, pt.declined.vote-or-tie-breaker, pt.undecided.decision-revisiting; bss.declined.goals-and-targets-stay-with-team is cited as Business Support's. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Edges in pt:journey/commercial-goal-setting and pt:journey/profit-funded-marketing-and-r-d were not reported (not this journey); the entries and contracts are written to hold for them. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
