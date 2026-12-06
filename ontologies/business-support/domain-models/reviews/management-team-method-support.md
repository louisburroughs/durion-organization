---
id: bss:domain-model/review/management-team-method-support
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Method support for the Management Team's own marketing and analysis

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/management-team-method-support` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-marketing-analytics-enablement-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | What may be recorded about the people who take marketing or analytics training (none, a count, or named participants), and which subdomain holds it? | The outcome of both specifications' first scenarios (what 'Training delivered' carries) and whether the record-training-delivered operations touch personal data. |
| `bss-marketing-analytics-enablement-1` | Must the Marketing methods steward or the Analytics methods steward approve the method content of a training, as well as the Marketing and analytics trainer? | The approval step in both specifications' second scenarios and the approver of the approve-training-release operations. |
| `mgmt-strategy-governance-1` | Who approves a change to the corporate brand: a role holder (graph mode reason for mgmt:capability/corporate-brand-stewardship) or the Management Team by consensus (mgmt:journey/corporate-brand-change stage 4, Consensus decision-making)? And does the answer differ by kind of change (a new element versus a refresh)? | The specification's outcome of mgmt:capability/corporate-brand-stewardship, and the approve operation's caller and approver; possibly the stages of mgmt:journey/corporate-brand-change |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/marketing-methods-training | The Management Team's (or a Product Team's) training request recorded at Service request intake (bss:journey/management-team-method-support, stage 1 to stage 3) |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/business-analytics-methods-training | The Management Team's (or a Product Team's) analytics training request recorded at Service request intake (same stages) |
| `bss-marketing-analytics-enablement-1` | external party: training & coaching providers | bss:subdomain/business-analytics-methods-training | Outside analytics training programmes adapted in bss:journey/external-programme-adoption, stage 3; the context map's row goes to Marketing methods & training only |
| `bss-marketing-analytics-enablement-1` | bss:subdomain/marketing-methods-training | mgmt:subdomain/strategy | Training in market and competitor research methods for market intelligence; the only marketing row to the Management Team ends in Brand & corporate communications |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | all Durion teams (Product, Business Support, Technical) | The current corporate brand (logos, design system, style guide) for the teams' use; mgmt:journey/corporate-brand-change stage 5 publishes it through Internal corporate announcements |
| `mgmt-strategy-governance-1` | any Durion team | mgmt:subdomain/brand-corporate-communications | A request for a change or a new element in the corporate brand (trigger of mgmt:journey/corporate-brand-change) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | bss:subdomain/intellectual-property-support | A proposal to register a corporate brand element (bss:journey/ip-registration stage 1) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | bss:subdomain/marketing-methods-training | The Management Team's request for methods or training (the row is one-way; same gap as the Business Support cross-domain contract's open question 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | Accessibility requirements for training material offered to employees (for example disability-discrimination and accessibility rules for workplace training) | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator or official guidance (US federal agency guidance; Canadian federal accessibility guidance) |
| `bss-marketing-analytics-enablement-1` | Rules on using market and customer data, personal data included, in analytics training examples and exercises | United States federal and the states involved (not listed); then Canada federal and provincial; the EU and the UK if Durion goes beyond | Regulator guidance (ftc.gov; Canadian privacy regulator), cross-checked with Business Support's published privacy requirements |
| `bss-marketing-analytics-enablement-1` | Any rule on records of who completed workplace training (whether kept, how long, as employee records) | United States federal and the states involved (not listed); then Canada | Regulator guidance on employee records; Records management & retention schedule when written |
| `mgmt-strategy-governance-1` | Protection and registration of the corporate logos and name as trademarks (whether to register, and what use keeps a mark) | US federal (USPTO) and state; Canada (CIPO) | Trademark office guidance or statute |
| `mgmt-strategy-governance-1` | Accessibility requirements that a corporate design system or style guide used in outside communications must meet | US federal and states involved (not listed); Canada federal and provincial | Regulator guidance or statute |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-marketing-analytics-enablement-1` | None found with mgmt-strategy-governance's recorded position: the Management domain map keeps the corporate brand and corporate communications in Brand & corporate communications, and both contracts restate that. The Management Team's corporate-brand-stewardship entry is being written in parallel and was not read; if it expects Business Support to apply or teach brand usage rules, that would conflict with the open gap in bss:journey/marketing-method-lifecycle stage 4. |
| `mgmt-strategy-governance-1` | Graph mode reason for mgmt:capability/corporate-brand-stewardship ('a role holder approves changes to the company's identity') versus mgmt:journey/corporate-brand-change stage 4 (decision by Consensus decision-making with the CEO and the Brand and communications steward); both in the Management Team's own files, reported under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-marketing-analytics-enablement-1` | The cross-domain contract business-analytics-methods-training-to-strategy-analytics-methods-training still marks its 'Analytics training' row Open (its open question 3); it should now point to bss:catalog/contract/analytics-training-delivery. Not edited in this run (not this run's capability file). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The rows 'marketing methods, training' and 'analytics methods, training', Out to the team, for Product Teams have no cross-domain contract; this journey does not carry them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The shared training approach between People-practice training & materials and Marketing methods & training (context map, section 1) has no capability and no content; it has no counterpart row for Business analytics methods & training. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Accessibility of training material is not set out (gap in bss:journey/marketing-training-cycle, stage 2); no source in the RAG. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | No Business Support capability reviews whether training was useful (gaps in bss:journey/marketing-training-cycle and bss:journey/analytics-training-cycle, stage 4). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Where live help interpreting a team's analysis stops and producing it begins (policy marketing-and-analytics-methods-and-training-only, open question). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Which Management subdomain receives analytics training (Management domain map, open question 3; Strategy assumed). | ontologies/management/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | Whether marketing templates (bss:capability/marketing-template-provision, no contract) cross on the row to Brand & corporate communications. | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | How far methods and training carry the corporate brand's usage rules (needs agreement from mgmt-strategy-governance). | ontologies/business-support/domain-models/domain-map.md |
| `bss-marketing-analytics-enablement-1` | The policy marketing-and-analytics-methods-and-training-only does not list the two training capabilities in its graph_nodes. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How the corporate design system relates to the Technical Team's reusable design systems (journey gap); needs agreement from tech-architecture-standards. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Whether outside design help is bought through Procurement (gap in mgmt:journey/corporate-brand-change stage 2). | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | Which corporate brand elements Durion registers, and in which jurisdictions (same as the gap in mgmt:journey/ip-assignment-approval stage 4). | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-strategy-governance-1` | How far Business Support's marketing methods carry the corporate brand's usage rules (bss.undecided.corporate-brand-in-marketing-methods); the usage rules sit in mgmt:capability/brand-usage-rules, which has no entry. | ontologies/business-support/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
