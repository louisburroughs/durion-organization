---
id: mgmt:domain-model/review/product-succession-or-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Deciding the succession, transfer or retirement of a product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-succession-or-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `bss-data-management-security-pass2-bss`, `pt-customer-experience-1`, `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | At stage 3 of the product succession or retirement journey, does the data check only make the approved data rules available for execution, or can its result send the decision (stage 2) back? | The journey's stages (a loop from stage 3 to stage 2, or the check moved before the decision) and the specification's outcome |
| `bss-data-management-security-1` | When a product is succeeded or transferred to another team instead of retired, is any customer data returned, kept or deleted, and under which rules? | The specification's outcome for subscription-end data handling (today it covers a retirement only) and whether stage 3 uses it at all for a transfer |
| `bss-data-management-security-1` | Where a signed customer contract's data-return or deletion terms and a data rule differ, which prevails? | The specification's outcome (a scenario cannot be written today); needs agreement from bss-legal |
| `bss-data-management-security-1` | Is the Privacy officer's approval needed, beside the Records manager's, for data rules that cover personal data? | The specification's outcome (who approves) and the tool design's approval rule |
| `bss-data-management-security-pass2-bss` | pt:capability/product-retirement-execution requires bss:capability/subscription-end-data-handling (its precondition 3, 'the data rules are available'), while pt:capability/customer-off-boarding is only preceded by it. As long as no data rule can be approved (no retention period and no privacy requirement is published), is the execution of a decided retirement held up, although supplying the data rules 'approves nothing'? Needs agreement from pt-product-evolution. | The specification's outcome for product retirement execution and for subscription-end data handling (a scenario for 'no approved rules at execution'), and the type of the edge between them (requires or precedes) |
| `pt-customer-experience-1` | In a product retirement, which steps are done in Customer off-boarding (per customer) and which in Product retirement execution, whose description also names customer notice, data return or deletion and the ending of contracts? | Stage 4 of mgmt:journey/product-succession-or-retirement and of pt:journey/product-retirement, the specification outcomes of both capabilities, and possibly which capability owns the customer notice (needs agreement from pt-product-evolution) |
| `pt-customer-experience-1` | Is an off-boarding case approved once, or once for each irreversible step (ending the subscription, closing the environment, deleting data); and in a retirement, does the Customer success partner approve each customer's case or the Retirement coordinator all of them? | The specification's second scenario and the approver of the tool design's operations |
| `pt-customer-experience-1` | When does a subscription stopped for non-payment end and pass to off-boarding, and on whose call? | Stage 5 of mgmt:journey/non-payment-stop-and-resume and precondition 1 of this capability (needs agreement from mgmt-finance-investor-relations) |
| `pt-customer-experience-1` | What does the team do when a subscription ends before the off-boarding process is published or the automation tools exist: wait, or off-board by hand on its own judgement? | A specification outcome (today: no case is prepared without the process) and whether the tools are a precondition at all |
| `pt-customer-experience-1` | Is Contract ending and transfer support (Business Support, described for a retirement, sale or spin-off only) used for an ordinary cancellation or non-renewal, as stage 1 of pt:journey/customer-off-boarding shows? | Stage 1 of pt:journey/customer-off-boarding and that Business Support capability's scope (needs agreement from bss-legal) |
| `pt-product-evolution-1` | On which agreed message does a succession case leave Product succession & continuity for Product portfolio management: the existing row from New product & ontology proposals, a new row, or (when the team cannot run its product) the emergency referral? | The specification's outcome (a hand-over scenario could be written and the hand-over operation closed) and the cross-domain contract; needs agreement from mgmt-strategy-governance. |
| `pt-product-evolution-1` | Must the team agree the succession case by consensus before it goes to the Management Team, and what applies when too few members remain to agree? | The journey's stages (a team-agreement stage between preparation and decision, as pt:journey/succession-decision has) and the specification's outcome. |
| `pt-product-evolution-1` | May a team's succession case put the retirement of its product, or only a split, successors or a transfer as the graph description says? | The specification's outcome and whether stage 1 of this journey can lead to a retirement decision on the team's own case. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/records-management-retention | The decision to retire (or succeed or transfer) a product, as the start of the data check at stage 3 |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | pt:subdomain/product-succession-continuity | The data rules for a product being retired (the graph names this subdomain for carrying out return or deletion; the context-map row ends in Customer success & accounts) |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | bss:subdomain/contract-support | The data rules that feed the off-boarding process Contract support develops (different domains inside Business Support; no row in section 1) |
| `bss-data-management-security-1` | bss:subdomain/contract-support | bss:subdomain/records-management-retention | The data-return and deletion terms the customer contract carries |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | tech:subdomain/automation-agent-tooling | The data rules the off-boarding tools apply (the only row to the Technical Team for off-boarding is from Contract support) |
| `bss-data-management-security-1` | pt:subdomain/customer-success-accounts | bss:subdomain/records-management-retention | The kinds of customer data a product holds, and evidence of return, keeping and deletion (the row is one-way, out to the team) |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/pricing-subscriptions | The call to end a departing customer's subscription, and the confirmation back (decision row and graph edge 'cancellation of the subscription') |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/devops | The call to close a departing customer's environment and return or delete its data, and the confirmation back (decision row and graph edge 'closure of the customer's environment') |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | mgmt:subdomain/revenue-collection-billing-operations | The stopping of billing on the ended subscription (graph edge only) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-success-accounts | The signed contract and what it obliges at its end, read from the register (graph edge) |
| `pt-customer-experience-1` | pt:subdomain/product-succession-continuity | pt:subdomain/customer-success-accounts | The start of off-boarding of every customer when a retirement is decided, and each off-boarding's completion back (graph edge) |
| `pt-customer-experience-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | A subscription stopped for non-payment that passes to off-boarding (mgmt:journey/non-payment-stop-and-resume, stage 5; the existing row carries status to Customer support only) |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | bss:subdomain/contract-support | Feedback from a team that carried the off-boarding process out (bss:journey/customer-off-boarding-process-development, stage 6); the existing row runs into the Product Team only |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | The succession case, as a ground for the succession decision, including the team's word that it can no longer run its product and needs cover or a rebuild. The graph names the destination; the only nearby rows start in New product & ontology proposals ('proposals ⇄ venture, succession & failure decisions') or bring cover in. |
| `pt-product-evolution-1` | pt:subdomain/team-budget-pl | pt:subdomain/product-succession-continuity | The revenue and cost forecast for the succession case (pt:journey/succession-decision stage 2); crosses from the Finance domain to Product Evolution. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | What law requires on the return and deletion of a customer's data, including personal data, when a service ends or a product is retired, and any period within which it must happen | US federal and the US states where customers are (not listed) | Regulator guidance and statute text (for example state privacy regulators such as cppa.ca.gov; iapp.org state comparison) |
| `bss-data-management-security-1` | The same point for customers in Canada: return, retention limits and deletion of personal information at the end of a service | Canada federal (PIPEDA) and the provinces involved (not listed) | Office of the Privacy Commissioner of Canada guidance (www.priv.gc.ca) |
| `bss-data-management-security-1` | Minimum periods for which business records about a customer relationship (contracts, billing, tax) must be kept after the relationship ends, which bound what may be deleted | US federal and Delaware; the customers' states; Canada federal | Regulator or tax-authority guidance; none of the allow-listed hosts is a tax authority, so a candidate host would have to be added |
| `bss-data-management-security-1` | Recognised practice for evidencing deletion (media sanitisation and certificates of destruction) | US (standards body, not law) | NIST publication on csrc.nist.gov |
| `pt-customer-experience-1` | What a provider owes a departing subscription customer: return or export of its data, the form and time limit, deletion and proof of deletion, and any period of continued access | US federal and the customers' states (not listed); Canada federal and provincial | Privacy and consumer-protection statute and regulator guidance on data return, deletion and retention at the end of a service; the customer contract terms |
| `pt-customer-experience-1` | Cancellation rights and required notices when a subscription is ended by the customer or by the provider (including on product retirement) | US federal and the customers' states (not listed); Canada federal and provincial | Regulator guidance and statute on subscription cancellation and termination notice; whether it reaches business customers |
| `pt-customer-experience-1` | Deletion of personal data from backups after a customer leaves | US states with privacy statutes (not listed); Canada federal and provincial; note the EU and UK would differ if Durion sells there | Privacy regulator guidance on erasure and backups |
| `pt-product-evolution-1` | What an employer may record and share internally about named employees' plans and futures in a document such as a succession case, and how long it may be kept | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on employee personal information and records |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md takes the data rules as an input from Records management & retention into Product succession & continuity, while both context maps carry the data rules only into Customer success & accounts. Not a contradiction of rules, a missing row; its answer would change no stage, owner or outcome. Park in the Product Team domain map's open questions. |
| `bss-data-management-security-1` | The Product Team glossary defines 'Data rules (for a retirement)' as including 'whether a legal hold covers it'; this capability's description and the context-map row define the data rules as what is returned, kept or deleted, and a hold is found through Legal hold handling. Wording difference between pt and bss; changes no stage, owner or outcome. Park in the Business Support domain map's open questions. |
| `pt-customer-experience-1` | pt:capability/product-retirement-execution (Product succession & continuity) is described as 'giving customers notice, returning or deleting their data, ending contracts and switching the product off', while the decision 'Which subdomains hold customer off-boarding in each team?' puts data return or deletion in DevOps under off-boarding carried out in Customer success & accounts. Files: ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md (open question 2) and ontologies/product-team/knowledge-catalog/contracts/customer-off-boarding.md (open question 5). Would change a capability's owner for those steps and both specifications' outcomes. |
| `pt-customer-experience-1` | bss:journey/subscription-end-data-disposition, stage 3, returns data to the customer through Customer off-boarding with the Site reliability engineer and 'Customer environment and data migration'; pt:journey/customer-off-boarding and pt:journey/customer-environment-closure put the return in Customer environment closure (DevOps) with the Delivery engineer. Files: ontologies/business-support/domain-models/journey-map.md and ontologies/product-team/domain-models/journey-map.md. Would change a journey's stages (which capability and role return the data). |
| `pt-customer-experience-1` | pt:journey/customer-off-boarding, stage 1, uses bss:capability/contract-ending-and-transfer-support for every ending; that capability's graph description and contract cover a retirement, sale or spin-off only (its error bss.undecided.contract-ending-outside-product-ending). Would change stage 1 of the Product Team journey or the Business Support capability's scope. |
| `pt-customer-experience-1` | mgmt:journey/non-payment-stop-and-resume leads to off-boarding at stage 5, but the Product Team context map carries stopped-service status to Customer support only, and the domain map says the Product Team does not act on non-payment. Whether passing to off-boarding is the team acting is not stated. Would change that journey's stage 5. |
| `pt-product-evolution-1` | mgmt:catalog/contract/product-succession-and-retirement marks its input 'The ground for a decision' (a succession case) as personal data: no; the Product Team graph's mode reason says the case 'concerns members' futures', and pt:catalog/contract/succession-case-preparation flags it as personal data, open. Changes no stage, owner or specification outcome; park in ontologies/management/domain-models/domain-map.md. |
| `pt-product-evolution-1` | mgmt:catalog/contract/product-succession-and-retirement names 'Product succession & continuity (Product Team)' as the source of the succession case, while both teams' context maps join Product portfolio management to New product & ontology proposals for succession decisions and have no row from Product succession & continuity. Would change which subdomain owns the cross-domain contract; see for_steward. |
| `pt-product-evolution-1` | The graph description of pt:capability/succession-case-preparation lists a split, successors or a transfer; the Management glossary's 'Succession case' and mgmt:journey/product-succession-or-retirement also include retirement. See for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | No data rule, no retention period for customer data and no privacy requirement for return or deletion is written; whether rules are written once or per product is not decided | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What evidence of return, keeping and deletion is, who keeps it and whether Records management & retention checks it | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | 'Company record' is defined nowhere; which customer data is kept as a company record and where it is held after the product is switched off | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | No policy entry states the off-boarding decision (develops, carries out, builds); in which domain's name it would be written | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The context-map row for the data rules ends in Customer success & accounts while the graph names Product succession & continuity and the decision names DevOps for the handling of the data | ontologies/product-team/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing code bss.undecided.kept-records-of-a-retired-system is reused for a retired product; its meaning in errors.md speaks of a 'system' and its raised_by should gain bss:catalog/contract/subscription-end-data-handling | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing codes bss.not-found.no-retention-period-published and bss.not-found.no-privacy-requirement-published are reused; their raised_by should gain bss:catalog/contract/subscription-end-data-handling | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | The three questions (bss-product-retirement-01 to 03) were appended after the last block present when the file was read; other agents appended at the same moment, so the block sits at line 1486, before four later blocks, not at the very end of the file. Nothing existing was edited. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | Retention schedule management and legal hold handling supply inputs the contract marks 'always' and are neither used at stage 3 of mgmt:journey/product-succession-or-retirement nor joined to subscription-end data handling by a typed edge. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | The contract marks the customer contract's data terms and the legal holds in force as personal data 'Open: yes where' one names a person; operations/subscription-end-data-handling.yaml flags both personal_data false, to be reviewed. No privacy requirement is published to review them against. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | A legal hold placed after the data rules were approved reaches nobody through this capability: read-data-rules does not say whether a hold covers particular data, and legal hold handling is not used by the journey. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | The journey's hands_to names Product succession & continuity for the execution, while the one context-map row and the one event carry the data rules to Customer success & accounts only (already reported as a missing row; here as a mismatch with the journey node). | ontologies/product-team/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | No state model names the states of a set of data rules (drafted, approved, declined, replaced), and no operation withdraws or replaces approved rules. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | The contract's Error behaviour section says the codes marked new 'are not in errors.md yet'; a search found them in ontologies/business-support/knowledge-catalog/contracts/errors.md, so the note looks stale. Not checked code by code. | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | No context-map rows inside the Product Team for off-boarding (Customer success & accounts with DevOps, Pricing & subscriptions, Sales & customer contracts, Product succession & continuity), although the decision names those subdomains. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether billing stops on the billing data that already crosses from Pricing & subscriptions or on a separate call from Customer success & accounts to Revenue collection & billing operations. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the stopping of billing and recorded reasons for leaving are conditions of 'off-boarding complete'. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether customer user accounts inside a product fall under Identity & access management or the Product Team alone (gap in bss:journey/subscription-end-data-disposition, stage 5). | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | How deletion reaches backups (gap in pt:journey/customer-environment-closure, stage 5). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | A withdrawn cancellation, a customer who does not answer on data return, and a credit or refund due at the ending. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Pricing steward and Delivery engineer read an off-boarding in the tool design on the journeys' evidence; the graph gives them no edge to pt:capability/customer-off-boarding. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | The three cross-domain contracts for the rows that end in Customer success & accounts (off-boarding process, data rules, tools) are owned by Business Support and the Technical Team and are not written. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a succession case must hold (health judgement, key dependencies, continuity plan, roadmap outlook, forecast). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a succession case may say about named members and their plans, who may see it and how long it is kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a recorded succession case can be changed or withdrawn. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the Management Team can ask a team for a succession case after a portfolio review or a failure determination. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Continuity steward role, and who holds it when most members have left. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | No catalog policy states that arranging cover when a team cannot run its product is reserved to the Management Team; only the Decisions from review row does. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the capability is agreed: its basis in the graph is a proposal, not a domain map row. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
