---
id: mgmt:domain-model/review/portfolio-capital-allocation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Allocating capital and funding envelopes across the product portfolio

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/portfolio-capital-allocation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Who may approve borrowing (Management Team consensus, the CEO or the board)? It is the gap at stage 2 of mgmt:journey/credit-facility-lifecycle and the same kind of question as where approval of the capital allocation sits. | The specification's outcome for credit facility management (no scenario arranges a facility today) and the stages of the credit facility journey. |
| `mgmt-finance-investor-relations-1` | Who may approve and release a movement of cash, and is dual authorization required? The graph says a role holder approves any movement of cash; the bank mandate sits in Governance. | The specification's outcome for cash flow and treasury management (no scenario or operation moves cash today) and possibly the owner of the release (Treasury controls administration or this capability). |
| `mgmt-finance-investor-relations-1` | Does recording funding envelopes in the books (stage 6) always need a finance system configuration change, or only when a product and team has no accounts yet or the envelope's form changes? | The journey's stage 6 (whether Finance system configuration belongs in it every round) and the edge between it and Funding envelope accounting (parallel_with today; requires if always needed). |
| `mgmt-finance-investor-relations-1` | Must a finance system change be tested before it is in use, and must the role that changes configuration be separate from the role that posts entries? No capability covers either (gap at stage 4 of mgmt:journey/finance-system-change). | The specification's outcome (an approved change takes effect at once today), who may approve, and possibly a new capability or owner for testing. |
| `mgmt-finance-investor-relations-1` | Is the borrowing capacity of a credit facility part of the cash forecast, so that the forecast requires credit facility management? | The edge between the two stage 2 capabilities (parallel_with today) and the content of the forecast capital allocation relies on. |
| `mgmt-strategy-governance-1` | Is the capital allocation approved by the board, by the Management Team's consensus, or by the CEO? (Gap in mgmt:journey/portfolio-capital-allocation stage 5; also raised by the capital allocation entry.) | The journey's stage 5 (whether Board reporting, Consensus decision-making or both are used there) and the outcome of the capital allocation and board reporting specifications (no scenario is written for the allocation's approval). |
| `mgmt-strategy-governance-1` | Does every matter for the board pass through Board reporting in Governance, or do some subdomains deal with the board directly (the context map connects the board straight to Team budget & profit-share allocation)? | The stages of the journeys that put a matter to the board (whether Board reporting is a stage in them) and guarantee 3 of the board reporting specification. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/capital-planning (credit facility management) | mgmt:subdomain/governance and mgmt:subdomain/compliance (the disclosure gate) | A covenant report to be passed through the disclosure gate before it goes to a lender. The context map states the gate (section 3) but no row runs from Capital planning to Governance or Compliance. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting (finance system configuration) | mgmt:subdomain/workplace-technology-support | The need for platform work (accounts, integrations, vendor contact) a configuration change depends on. The row runs only from Workplace technology & support to Accounting & financial reporting. |
| `mgmt-finance-investor-relations-1` | Finance & Investor Relations (stage 6 of the journey) | each team (Product, Business Support, Technical, Management) | Notice of the funding envelope. No capability in stage 6 gives it and no row carries an envelope from Capital planning or Accounting & financial reporting to a team (already raised in the capital allocation and funding envelope accounting entries). |
| `mgmt-finance-investor-relations-1` | bss (legal: contract counsel) | mgmt:subdomain/capital-planning (credit facility management) | Legal support for a facility agreement, named by the journey map at the arrangement stage of mgmt:journey/credit-facility-lifecycle; not checked against a context-map row in this run. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/capital-planning (credit facility management) | mgmt:subdomain/enterprise-risk | A covenant at risk or not met as financial exposure. The row Capital planning to Enterprise risk exists, but the graph ties only cash flow and treasury management to it. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/capital-planning (mgmt:capability/capital-allocation) | mgmt:subdomain/governance (mgmt:capability/board-reporting) | The drafted capital allocation and funding envelopes, as a matter for the board's approval (mgmt:journey/portfolio-capital-allocation stage 5); and the board's decision back. Depends on the undecided question whether the allocation goes to the board. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/compliance | mgmt:subdomain/governance | Audit and control findings for the board's reporting. The graph edge of Board reporting names Compliance as their source; no context-map row carries them. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/accounting-financial-reporting (mgmt:capability/profit-participation-rule-setting) | mgmt:subdomain/governance | The profit rules the Management Team is paid under, for the board's approval, and the board's decision back. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/team-budget | mgmt:subdomain/governance | Larger items of the corporation's own capital spending and the team's profit-share allocation, for the board's approval, and the decision back. The context map carries the first straight from the board to Team budget & profit-share allocation, with no row through Governance. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether the corporation's governing documents or corporate law reserve approval of borrowing (and of capital allocation) to the board | US, Delaware (the entity); Canada if an entity is formed there | The corporation's certificate of incorporation and bylaws; Delaware General Corporation Law (state statute) |
| `mgmt-finance-investor-relations-1` | What a facility agreement, the bank mandate or an investor agreement requires of cash holding, cash movement, debt and covenant reporting | US (the agreements' governing law, not known) | The corporation's own agreements; none is in the RAG |
| `mgmt-finance-investor-relations-1` | What lending, security-interest and disclosure law requires of a borrower and of what it reports to a lender | US federal and the states involved (not listed); Canada federal and provincial | Statute and regulator guidance |
| `mgmt-finance-investor-relations-1` | What financial-reporting, record-keeping and internal-control rules require of changes to an accounting system and of keeping its data (including segregation of duties) | US federal and the states involved; Canada federal | Accounting and auditing standards (FASB, AICPA) and tax record-keeping rules (IRS; CRA for Canada) |
| `mgmt-strategy-governance-1` | Which decisions are reserved to the board of directors or to shareholders (including whether approving a capital allocation is one), and what the board must be given and what must be minuted | US, Delaware (the entity from 1 January 2027) | Delaware General Corporation Law (official text) and the corporation's certificate of incorporation and bylaws |
| `mgmt-strategy-governance-1` | Whether investor agreements give investors or their board nominees approval or information rights over capital allocation and board reporting | US, Delaware; US federal securities law where it applies | The corporation's investor and shareholder agreements (corporate documents, not in the RAG) |
| `mgmt-strategy-governance-1` | Whether any of this differs for a Canadian entity or Canadian investors | Canada (federal and the province involved, not known); relevant only if a Canadian entity is formed or Canadian investors join | Canada Business Corporations Act or the provincial corporations statute (official text) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | No contradiction with another team's map was met. Within the Management Team: the graph's mode reason for finance system configuration says AI can 'prepare and test' changes, while the journey map (mgmt:journey/finance-system-change, stage 4) says no capability covers testing a finance system change; reported, not resolved. |
| `mgmt-finance-investor-relations-1` | The funding envelope accounting contract (open question 6) expects the finance system configuration contract to cover a product and team's accounts in the books; this run's contract covers only the change needed to hold envelopes, so mgmt.not-ready.team-accounts-not-opened stays with funding envelope accounting. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What the cash forecast contains (horizon, periods, frequency; one forecast or one per purpose). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What counts as financial exposure, when it is reported, and whether capital allocation and credit facility management report on the same link; which Enterprise risk capability receives it (for mgmt-risk-compliance to confirm). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | When a forecast shortfall is escalated and what follows; what follows a covenant at risk or not met. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a cash forecast or a covenant report may use figures of a period whose books are not closed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How the disclosure gate in Governance and Compliance works for a covenant report to a lender (each report or a standing arrangement). Needs agreement from mgmt-strategy-governance and mgmt-risk-compliance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Who approves a cash forecast, a covenant report or a configuration change, and whether the approver may be the role holder it was prepared for (role questions; the same candidate role proposes and approves in all three tool designs). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What is configured in the finance system for a funding envelope: it follows what an envelope contains, which is not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The three entries cover only this journey's use; the capabilities' other uses (payment runs, payroll funding, wind-down; arranging, renewing and closing a facility in full; a new team's accounts, accounting policy, profit rule, billing set-up) are not written. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The cross-domain contracts for Governance to Capital planning (signing authority and the bank mandate) and Workplace technology & support to Accounting & financial reporting (platform administration) are not written; each belongs to the other side. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The existing codes mgmt.not-permitted.platform-work-not-configuration, mgmt.not-ready.platform-work-not-done and the configuration-change codes are worded for the HR/payroll system only, so finance-specific codes were added; the main session may prefer to generalize the existing ones. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The realization of the three tool designs is not_decided; no sourcing proposal was made. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | There is no consolidated list of the matters that need the board's approval; the sources name single matters only, so no policy could be written. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What a subdomain may do when the board does not approve a matter, and how a matter is put between meetings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the board pack passes the disclosure gate (the board is drawn as an external party) and what the gate tests; the disclosure policy is not in the catalog. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether advisors receive the same reporting as directors and take part in approvals ('Board of directors & advisors' is one external party). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether the link with the board (an external party) should have its own contract; none was written because the brief covers hand-overs to another domain only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The cross-domain contract for 'Enterprise risk to Governance, Risk appetite reporting' is not written; it is for the mgmt-risk-compliance agent, as owner of what is exposed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether Compliance's audit and control findings and the outside auditor's findings are one input or two, and whether the auditor reports to the board directly or through the board pack. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The mode's rule puts an approval block on issue-board-pack and record-board-decision, which are acts of the accountable role holder in person (secondary mode human-only); whether such steps need a block is for the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Role question: which roles may read a board decision on a matter about a person (a complaint about a C-level executive, a C-level role). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How often the board meets and what a reporting cycle is are not recorded. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
