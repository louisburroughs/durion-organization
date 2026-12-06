---
id: bss:domain-model/review/subscription-end-data-disposition
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Settling a customer's data when a subscription ends or a product is retired

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/subscription-end-data-disposition` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Does the published off-boarding process bind a Product Team (a constraint it must accept as it is), or is it a service the team may depart from? The Product Team contract promises to follow it 'and no other'; the context-map design rules do not list a process among the constraints a team must accept. | A specification's outcome: whether a scenario for a team departing from the process exists in bss:capability/off-boarding-process-development and pt:capability/customer-off-boarding, and what bss.undecided.departure-from-off-boarding-process becomes. |
| `bss-legal-1` | May the off-boarding process be published before Records management & retention has approved data rules (none is written yet), or do the data rules come first? | A specification's outcome and a typed edge: whether publication is refused without data rules, and whether off-boarding-process-development requires subscription-end-data-handling for the whole process or only for its data steps. |
| `tech-ai-agent-engineering-1` | Stage 3 of bss:journey/subscription-end-data-disposition ('Return of data to the customer') names the Technical Team's Off-boarding automation engineer and uses the tool-building capability. Is that stage only the Product Team running tools already built, or is a Technical Team role meant to take part in a live return? The decisions say the Technical Team builds and the team runs, and that it runs nothing in production. | The journey's stage 3 (its roles, and whether the Technical capability belongs there or only in the build journeys), and the specification's fourth scenario. |
| `tech-ai-agent-engineering-1` | Do the data rules (and Business Support's privacy check) reach Automation & agent tooling directly, or only inside the off-boarding process that Contract support supplies? | A specification's outcome (whether tools may be approved before a privacy check; no scenario is written) and one or two context-map rows. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | pt:subdomain/sales-customer-contracts | bss:subdomain/contract-support | What signed customer contracts provide for their ending, for the design of the off-boarding process |
| `bss-legal-1` | bss:subdomain/records-management-retention | bss:subdomain/contract-support | The approved data rules for customer off-boarding, for the process to follow (the existing row carries them to the Product Team only) |
| `bss-legal-1` | pt:subdomain/customer-success-accounts | bss:subdomain/contract-support | Feedback from a team that carried the off-boarding process out (the existing row runs out to the team only) |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/devops | The off-boarding process, whose step of closing the customer's environment sits in DevOps |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/pricing-subscriptions | The off-boarding process, whose step of ending the subscription sits in Pricing & subscriptions |
| `bss-legal-1` | bss:subdomain/contract-support | bss:subdomain/service-catalog-service-levels | The off-boarding process for publication (bss:journey/customer-off-boarding-process-development stage 4 uses service catalog publication) |
| `bss-legal-1` | tech:subdomain/automation-agent-tooling | bss:subdomain/contract-support | What the tools can and cannot automate, back to the process (the existing row is one-way) |
| `tech-ai-agent-engineering-1` | bss:subdomain/records-management-retention | tech:subdomain/automation-agent-tooling | The data rules for off-boarding (what is returned, kept or deleted) that the tools would have to follow; the row for them ends in the Product Team's Customer success & accounts |
| `tech-ai-agent-engineering-1` | bss:subdomain/privacy-data-protection | tech:subdomain/automation-agent-tooling | The privacy requirements for data return and deletion, and the check of the tools against them (tech:journey/off-boarding-automation-release stage 4) |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | A ready sandbox for building and testing the tools (different domains of the Technical Team; the only sandbox row goes to Technology research & experiments) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | open: Reusable frameworks & components and Packaging & dissemination (Technical Team) | Approved tools for release, documentation and the recommendation register (tech:journey/off-boarding-automation-release stage 5) |
| `tech-ai-agent-engineering-1` | pt:subdomain/customer-success-accounts | tech:subdomain/automation-agent-tooling | A fault report on the tools, and feedback from running them; the tools row is one-way, out to the team |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/devops | The tools as used to return or delete data and close the environment (pt:journey/customer-environment-closure stage 3 uses the capability; the row ends in Customer success & accounts) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | What the law requires when a customer subscription ends: cancellation and renewal terms, notice owed to the customer, and any rule on automatic renewal | US federal and the states where customers are (not listed); then Canada (federal and provincial) | Regulator guidance and statute text (FTC, Cornell LII); Canadian federal and provincial consumer-protection sources |
| `bss-legal-1` | What the law requires on return and deletion of a customer's data at the end of a subscription, including personal data | US federal and the states involved (not listed); then Canada | Statute and regulator guidance (FTC, state privacy regulators); Canadian federal privacy regulator guidance |
| `bss-legal-1` | Which law governs a customer contract's ending terms and how they are read | US (Delaware and the states involved, not listed); then Canada | Statute or uniform-code text (Cornell LII) and bar-association practice guidance |
| `tech-ai-agent-engineering-1` | What privacy law requires of the return and deletion of a departing customer's personal data, which the tools would have to carry out (the journey gap says it depends on where the customer is; nothing is stated in the files) | US federal and the states where customers are (not listed); Canada federal (and provincial) where it differs; EU or UK only if Durion sells there | Regulator or legislature text for each state and for Canada, stored as a research note in the Business Support RAG (Data Management & Security owns the reading of it) |
| `tech-ai-agent-engineering-1` | What evidence of deletion or return a customer contract or a law may require the tools to produce | US (states not listed); Canada | Customer contract templates and regulator guidance; needs agreement from bss-legal and bss-data-management-security |
| `tech-ai-agent-engineering-1` | Whether any security or privacy policy of Business Support restricts using customer data to test tools in a sandbox | Durion policy first; US state privacy law and Canadian law behind it | Business Support's published security and privacy policies (not yet in the repository) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | No contradiction between maps was met. Tension to note, not resolved: pt:catalog/contract/customer-off-boarding guarantee 1 treats the process as binding ('and no other'), while the context-map design rules name no process among the constraints a team must accept as they are. Its answer would change a specification's outcome (see for_steward). Files: ontologies/product-team/knowledge-catalog/contracts/customer-off-boarding.md and ontologies/business-support/domain-models/context-map.md. |
| `tech-ai-agent-engineering-1` | bss:journey/subscription-end-data-disposition stage 3 (ontologies/business-support/knowledge-graph/graph.yaml and journey-map.md) names tech:role/off-boarding-automation-engineer in the live return of a customer's data, while the Technical domain map (scope decision 'Production operations'; Decisions from review on off-boarding) and pt:catalog/policy/team-carries-out-customer-off-boarding (statement 4) say the Technical Team builds the tools and runs nothing for the team. Would change the journey's stage 3; put to the steward, not resolved. |
| `tech-ai-agent-engineering-1` | The Technical context map ends the tools row in the Product Team as a whole and the Product Team context map in Customer success & accounts, while pt:journey/customer-environment-closure stage 3 (DevOps) also uses the tooling capability. No contradiction in the maps' wording; changes none of this journey's stages; park in ontologies/product-team/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | One off-boarding process for every product, or one per product or contract form. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Which prevails where a customer contract's ending terms and a data rule differ (shared with subscription-end data handling; needs agreement from bss-data-management-security). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Who besides the Contract counsel releases the process (Records manager or Privacy officer for the data steps; the Product Teams it is 'agreed with'), and what 'agreed with Product Teams' requires. A role question. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Whether the process is published through the service catalog or by Contract support itself; the journey uses both capabilities at stage 4. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How the process covers a product's retirement (every subscription ends at once; relation to contract ending and transfer support) and a subscription stopped for non-payment. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens to an off-boarding under way when the process is revised. | ontologies/product-team/domain-models/domain-map.md |
| `bss-legal-1` | Whether a revision of the process obliges a revision of the automation tools, and by when. | ontologies/technical/domain-models/domain-map.md |
| `bss-legal-1` | Where removal of customer user accounts inside a product sits (journey gap, stage 5); the process cannot place that step until decided. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No Business Support policy restates the off-boarding decision; the entry links the Product Team's policy pt:catalog/policy/team-carries-out-customer-off-boarding. Whether Business Support wants its own is not decided. | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which off-boarding steps are automated and which stay with a person (gap, tech:journey/off-boarding-automation-release stage 2). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used to test the tools in a sandbox (Business Support's policies, not yet stated). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How approved tools are released and documented (through Reusable frameworks & components and Packaging & dissemination), and whether Automation & agent tooling needs rows to them. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How a Product Team's fault report reaches the Technical Team, and what a team on an older version does when the process changes. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the tools are a condition of off-boarding and what a team does while none exist (already open question 1 of pt:catalog/contract/customer-off-boarding). | ontologies/product-team/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the tools must produce evidence of return, keeping or deletion (bss.undecided.off-boarding-data-evidence). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the same tools serve the off-boarding of every customer when a product is retired. | ontologies/product-team/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No Technical Team policy restates the three-team off-boarding decision; the entry links the Product Team's policy (statement 4 covers the Technical Team). Whether each team's catalog should hold its own entry is a catalog question. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The cross-domain contract for the row 'The customer off-boarding process the tools automate' is owned in Contract support (Business Support) and was not found; the process is an input fact here until it is written. | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether building and approving are held by different role holders (the graph names one accountable role). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
