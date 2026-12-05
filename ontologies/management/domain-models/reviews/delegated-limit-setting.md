---
id: mgmt:domain-model/review/delegated-limit-setting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and revising delegated limits

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/delegated-limit-setting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | In mgmt:journey/delegated-limit-setting stage 2, what is the risk input to the limits, and does the drafting of the limits wait for it? | The journey's stage 2 (which Enterprise risk capability belongs there: assessment and treatment, or risk appetite reporting) and whether delegated limit setting requires it. |
| `mgmt-risk-compliance-1` | When the owning domain or team and Enterprise risk do not agree a treatment, or a residual risk stays above the appetite, who decides? | The specification's outcome: no scenario covers either case, and the answer must not make a treatment an approval gate on a Product Team. |
| `mgmt-strategy-governance-1` | Who decides a delegated limit: the Management Team by consensus alone, or with the board's approval (or is it a decision that belongs to the CEO or the CTO)? | The stages of mgmt:journey/delegated-limit-setting (a board stage after stage 4) and the outcome of the specification's first scenario. |
| `mgmt-strategy-governance-1` | Do Product Teams receive the limits from Governance directly as well as through Business Support's service catalog, and is there a 'spending' limit beside outside buying, signature and pricing? The Management context map's Product Teams row says both; the domain maps and the Business Support row do not. | The journey's stage 5 (one publication route or two), whether a cross-domain contract to Product Teams is written, and the scenarios on what limits exist. |
| `mgmt-strategy-governance-1` | Who approves a change to the organization ontology: the Governance rules steward, the Management Team by consensus, or a different approver by kind of change? | The outcome of every scenario of organization-ontology-stewardship that turns on approval, and the approver role in its tool design. |
| `mgmt-strategy-governance-1` | Where does Organization ontology stewardship end and Operating procedure documentation begin? Both cover 'the operating rules' and both are used in stage 6. | A capability's scope and possibly its existence (one capability or two), and stage 6 of the journey. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/governance | Risk input to the drafting of delegated limits (journey stage 2): the only row to Governance carries 'Risk appetite reporting' |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/enterprise-risk | The risk appetite the assessment is measured against (graph edge only) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/product-portfolio-management | A proposed treatment of product and delivery risk out, the owner's agreement and progress back: the row runs into Enterprise risk only |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/capital-planning | A proposed treatment of financial exposure out, the owner's agreement and progress back: the row runs into Enterprise risk only |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | bss:subdomain/security-policy-risk | A proposed treatment of security risk out, agreement and progress back: the row 'Security risk' runs into the Management Team only |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | pt:team | A proposed treatment of a Product Team's risk out, agreement and progress back: the rows 'Delivery risk' and the AI agents' risk run into the Management Team only |
| `mgmt-strategy-governance-1` | mgmt:subdomain/payables | mgmt:subdomain/governance | Evidence of team spend against budgets, as an input to setting limits (journey stage 1) |
| `mgmt-strategy-governance-1` | bss:subdomain/pricing-budgeting-expense-advisory | mgmt:subdomain/governance | What teams were advised on pricing and buying within the limits, as evidence for revising them (journey stage 1) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/capital-planning | mgmt:subdomain/governance | Capital input to the limits (journey stage 2) |
| `mgmt-strategy-governance-1` | a team (any) | mgmt:subdomain/governance | A team's request that a limit be revised because it no longer fits (journey trigger) |
| `mgmt-strategy-governance-1` | tech:domain/knowledge-engineering | mgmt:subdomain/governance | Ontology methods and validation tooling for the organization ontology repository (graph edge only) |
| `mgmt-strategy-governance-1` | a team (any) | mgmt:subdomain/governance | A proposed change to the organization ontology |
| `mgmt-strategy-governance-1` | mgmt:subdomain/standards | mgmt:subdomain/governance | The decision on a product-ontology guideline, to be recorded in the repository (the existing row runs Governance to Standards, 'Approval of standards') |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | A recognised method for assessing, ranking and treating enterprise risk (scales, treatment options, risk acceptance) | none (framework) | www.iso.org (ISO 31000); www.coso.org (ERM); www.nist.gov (for security and AI risk) |
| `mgmt-strategy-governance-1` | Whether the law or the corporate documents fix who may delegate authority to sign for or bind the company, and whether the board must approve delegated limits | US (Delaware, for the entity); Canada where it differs | Delaware General Corporation Law and the corporation's certificate and bylaws (not in the RAG) |
| `mgmt-strategy-governance-1` | Whether a constitution for the organization is constrained by corporate law or the corporate documents, and who must ratify it | US (Delaware); Canada where it differs | Delaware General Corporation Law; the corporation's bylaws; the proposed constitution itself (none in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | No contradiction found with mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure or mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk: both say Enterprise risk assesses and treats the risk and may not change what the reporting side owns; this contract's guarantee 3 states the same. |
| `mgmt-strategy-governance-1` | ontologies/management/domain-models/context-map.md (Product Teams and Governance: 'Pricing, spending, outside-buying and signature limits out') names a spending limit and a direct route to Product Teams; ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/domain-map.md and the Business Support row name three limits published through the service catalog. Would change a journey's stages (publication route). Needs agreement from bss-service-management and pt-management. |
| `mgmt-strategy-governance-1` | bss:catalog/contract/delegated-limits-publication (open question 2) asked mgmt-strategy-governance for a cross-domain contract on the limits row; it is now written. Its error behaviour points to bss.not-ready.limit-not-received-from-governance and bss.undecided.delegated-limit-values; the two sides' codes should be checked against each other. Changes no stage, owner or outcome. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | The capability is a proposal (basis: proposal) and joins assessment and treatment; whether it is confirmed, and as one capability or two. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The scoring and ranking method; which domain or team owns a risk that crosses several; whether 'transferred' always means insurance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The return path for treatments: every row into Enterprise risk is one-way. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The rule that the Management Team sets the delegated limits is written as a policy in Business Support's catalog, although Governance owns it; no Management policy was written, to avoid two entries for one rule. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The values of the limits, whether a limit differs by team, product or kind of contract, the review interval, and when a changed limit takes effect. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the Management, Business Support and Technical Teams work within the same delegated limits as Product Teams. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the repository's rules in CLAUDE.md become catalog policies, so that stewardship enforces catalog rules instead of repository guidance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The proposed constitution: content, ratification and its relation to the reserved authority definition. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What happens when the repository's checks fail on a change already approved, and when two recorded decisions contradict each other. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether Service catalog & service levels reports anything back to Governance on the limits (the row is one-way). | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
