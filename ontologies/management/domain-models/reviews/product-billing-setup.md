---
id: mgmt:domain-model/review/product-billing-setup
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting up a product or plan in central billing

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-billing-setup` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-finance-investor-relations-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | What does sales tax oversight do at the set-up of a plan (stage 5 of this journey), when no sales tax has yet been handled for the plan and there are no figures to compare with the books? | The journey's stage 5 (whether the capability belongs there at all, or only in the filing cycle) and the specification's outcome: no scenario could be written for set-up. |
| `mgmt-finance-investor-relations-1` | What follows a flagged sales tax difference: where is it put right (the books, the billing service configuration, or with the provider) and who decides? | The specification's outcome (a scenario for the resolution of a difference) and possibly a stage in the filing cycle. |
| `mgmt-finance-investor-relations-pass2-mgmt` | Stage 5 of mgmt:journey/product-billing-setup is named 'Sales tax set-up with the billing provider', but neither of its capabilities sets anything up: sales tax oversight only compares figures and changes no configuration, billing provider management only takes up stated matters (and was written for another journey), and the Management billing service configuration contract says nothing of sales tax. Which capability sets up a new plan's sales tax treatment, and must that happen before the plan goes live (stages 2 and 3)? Needs agreement from pt-finance and pt-product-development for the Product Team's configuration side. | The journey's stage 5 (which capability fills it) and the order of stages (whether sales tax set-up comes before configuration and integration let the plan charge); possibly the outcome of the billing service configuration specifications (a plan not live until its sales tax is set up). |
| `sourcing` | Does the record of which products depend on which AI model sit in the recommendation and adoption register (model provider watch, contract open question 1)? | The outcome of model provider watch guarantee 1 (which teams are told) and the inputs of the register's specification. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `tech:capability/component-maintenance-and-release`, `tech:capability/customer-off-boarding-automation-tooling` | None |
| None | None | `tech:capability/recommendation-and-adoption-register`, `tech:capability/model-provider-watch`, `tech:capability/product-team-innovation-intake`, `pt:capability/innovation-sharing` | None |
| None | None | `mgmt:capability/lawsuit-and-claim-intake`, `mgmt:capability/outside-counsel-instruction`, `mgmt:capability/defence-direction`, `mgmt:capability/dispute-settlement-and-resolution` | None |
| None | None | `bss:capability/external-training-programme-sourcing`, `bss:capability/vendor-performance-review-guidance`, `bss:capability/credit-and-refund-advice`, `bss:capability/vendor-dependency-advice`, `bss:capability/tmlu-commitment-mediation`, `bss:capability/dispute-case-support` | None |
| None | None | `mgmt:capability/tax-assessment-handling`, `mgmt:capability/government-inquiry-response`, `mgmt:capability/regulator-relationship-management` | None |
| None | None | `pt:capability/service-credit-and-refund-decisions`, `pt:capability/commercial-results-reporting` | None |
| None | None | `pt:capability/customer-environment-and-data-migration`, `pt:capability/reliability-monitoring`, `pt:capability/customer-environment-closure` | None |
| None | None | `mgmt:capability/sales-tax-oversight` | None |
| None | None | `bss:capability/records-production` | None |
| None | None | `pt:capability/work-planning` | None |
| None | None | `bss:capability/off-boarding-process-development` | None |
| None | None | `mgmt:capability/periodic-regulatory-disclosure` | None |
| None | None | `mgmt:capability/insurance-programme-management` | None |
| None | None | `mgmt:capability/workplace-service-management` | None |
| None | None | `mgmt:capability/outside-auditor-arrangement` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `tech:capability/component-maintenance-and-release` | buy | versioned package registry with release approval | Versioned releases with an approval step and a record of earlier releases are standard functions of a package registry. Durion configures the release rules; it does not need to build the registry. | No release is available to any team until the Component maintainer approves it<br>No team is required to take a release; nothing is pushed into a product<br>The versioning scheme and how long earlier releases stay available are open and not assumed |
| `tech:capability/recommendation-and-adoption-register` | build | recommendation and adoption register | What counts as a recommendation and an adoption is Durion's own rule, and the register names teams only. It is small and deterministic, so a record Durion builds fits better than a bought product. | Teams are named, never a person<br>Recording an adoption requires nothing of a team<br>Readers outside the Technical Team and the retention period are open and not assumed |
| `mgmt:capability/sales-tax-oversight` | buy | accounting reconciliation | Comparing the billing provider's sales tax figures with the books is a reconciliation the accounting product already offers. It reads from the standard billing service and changes neither side. | A difference is flagged for the Financial controller and never recorded as no difference<br>Nothing changes in the books, the billing service or with the provider; nothing is filed<br>Nothing is recorded as checked when figures were not supplied |
| `bss:capability/external-training-programme-sourcing` | buy | service request tracking | Recording a training gap and the options found is advice tracked as a request, as other Business Support advice is. The desk already proposed for Business Support fits. | No provider is checked, contracted, bought or paid from here<br>Nothing about an individual is held<br>The team's request is an input fact, never approved |
| `bss:capability/vendor-performance-review-guidance` | buy | service request tracking | Guidance given on request and reviewed afterwards is the pattern of the Business Support service request desk. | The guidance is never an approval gate on the team's own vendor review<br>The advisor's review comes after the guidance and covers the guidance only |
| `bss:capability/credit-and-refund-advice` | buy | service request tracking | Advice to a team on a credit or refund is a request answered and reviewed afterwards, as on the service request desk. | The advice approves no credit, refund or decision of the team<br>The advisor reviews the advice only, after it is given<br>The team pricing limit has no value yet and is not assumed |
| `pt:capability/service-credit-and-refund-decisions` | buy | customer account decision record | Recording a team's credit or refund decision against the customer's account is a function of the customer sales and contract application. Issuance stays in the standard billing service, reached through a hand-over. | Nothing passes to central billing before the Customer success partner approves the decision<br>The capability issues no credit or refund itself<br>The team pricing limit has no value yet and is not assumed |
| `pt:capability/commercial-results-reporting` | buy | sales and contract reporting | Figures computed the same way each period from the team's sales and contract records are standard reporting in the customer sales and contract application. | Figures are computed by the same rule every time<br>Commentary is kept apart from the figures<br>The report decides nothing |
| `bss:capability/records-production` | build | records production with hand-over approval | Producing records for Compliance sits on the same holdings as legal holds and disposal, which are already proposed as a register Durion builds. | The Records manager approves each hand-over, never whether Compliance may ask<br>A production request is an input fact |
| `mgmt:capability/tax-assessment-handling` | buy | compliance filing and inspection tracking | Assembling facts and records for Compliance on an assessment, enquiry or audit sits beside filing and inspection tracking. The compliance application already proposed fits. | Nothing is supplied to Compliance before the Financial controller approves it<br>Nothing is answered to a tax authority from here<br>A legal hold is asked for through Compliance only |
| `mgmt:capability/government-inquiry-response` | buy | compliance inquiry and inspection tracking | An inquiry record with a drafted response, a decision and a history of responses is a standard compliance case function. | Compliance is the single point of contact with the agency<br>Nothing goes to the agency until the accountable role holder has decided it<br>No records are preserved, kept or produced here |
| `mgmt:capability/regulator-relationship-management` | buy | regulator dealings history | A history of dealings per regulator, reviewed afterwards, is a register within the compliance application. | No dealing is conducted from the history<br>Only dealings a capability passed on are recorded<br>The Compliance officer's review afterwards is shown per entry |
| `bss:capability/vendor-dependency-advice` | buy | service request tracking | Advice approved before the team receives it is a request on the Business Support service request desk. | The approval is of the advice only, never of the team's exit plan or replacement<br>The team's request is an input fact |
| `pt:capability/customer-environment-and-data-migration` | build | product data migration tooling | Migrating a customer's environment and data depends on the product's own data model, so the steps are built per product. They run on the product's production operations tooling. | No migration step runs before the accountable role approves it<br>No customer acceptance, access grant or vendor-exit data move is made here |
| `pt:capability/reliability-monitoring` | buy | observability and service-level monitoring | Measuring availability and service levels and raising alerts is a standard observability function. It sits with the production tooling the team already runs. | No incident is handled and nothing in production is changed by monitoring<br>No promised service level or service credit is changed or decided |
| `tech:capability/model-provider-watch` | build | dependency watch and notice | Notices go to the teams known to depend on a model, which is read from the recommendation and adoption register. Watching and notice are small and specific to Durion. | The watcher's review comes after a notice and is never a step it waits on<br>No product is changed and no replacement model is chosen<br>Only teams recorded as dependent are told; the source of that record is open |
| `pt:capability/work-planning` | buy | team work planning | Drafting and approving a team's planned work is the function of the team work planning application already proposed. | A drafted plan is the team's planned work only once approved<br>No roadmap, TMLU or allocation is changed from here<br>No project manager role sits above the team |
| `pt:capability/customer-environment-closure` | build | customer environment closure tooling | Closing, returning and deleting a customer's environment follows the product's own data model and uses the off-boarding tools the Technical Team provides. It runs on the product's production tooling. | Nothing is closed, returned or deleted before the accountable role approves<br>No data a legal hold or the retention schedule keeps is deleted<br>No subscription is ended, billing stopped or product switched off here |
| `pt:capability/innovation-sharing` | build | innovation sharing record | Sharing is the Product Team's side of the Technical Team's intake and lands in the same register. The team's approval of what it shares is kept on its side. | The Technical Team approves nothing a Product Team shares<br>No intellectual property is assigned here |
| `tech:capability/product-team-innovation-intake` | build | innovation intake record | Intake records what a Product Team shared and what the Technical Team does with it, on the same register as recommendations and adoptions. | A team's sharing is an input fact, never a request to approve<br>Nothing is run in production or offered to another team from intake<br>Recording as Durion intellectual property is open and nothing waits for it |
| `mgmt:capability/periodic-regulatory-disclosure` | provider_handover | securities disclosure hand-over | The graph provider is third-party: the outside securities service prepares. The hand-over and the hand-back are tracked beside offering filings. | A person approves each disclosure before it is submitted<br>Nothing is submitted that has not passed the disclosure gate<br>No duty to disclose is assumed where none is recorded |
| `bss:capability/tmlu-commitment-mediation` | manual | request tracking only | Conflict coaching is human-only and stores nothing that was said. The request alone is tracked on the service request desk. | No AI agent calls any operation<br>No TMLU content, outcome or anything said is stored<br>Coaching approves no escalation and decides nothing |
| `bss:capability/off-boarding-process-development` | buy | controlled-document publishing | Process materials developed and published with versions fit the publishing application already proposed. | Materials are published as versions and are guidance, not a gate |
| `tech:capability/customer-off-boarding-automation-tooling` | buy | versioned package registry with release approval | The capability drafts, approves and releases off-boarding tools; release and versions go through the same registry as other shared components. The tools are built, but the release record is bought. | No tool is run on a product and no customer data is touched here<br>No tool is released before it is approved<br>Which data may be used to test the tools is open and not assumed |
| `bss:capability/dispute-case-support` | provider_handover | legal matter request and tracking | The graph provider is third-party: the legal analysis is handed to the outside expert service. The request and hand-back are tracked on the service request desk. | The provider is reached through an anti-corruption layer<br>Case support is handed to Disputes & claims, which leads the case |
| `mgmt:capability/defence-direction` | provider_handover | legal matter management | The graph provider is third-party: outside counsel does the work. The direction given and what comes back are kept on the claim's matter record. | Counsel is reached through an anti-corruption layer<br>The operations describe the hand-over and the hand-back, not counsel's work |
| `mgmt:capability/dispute-settlement-and-resolution` | manual | decision record only | Settling or withdrawing is a human-only decision. The decision is recorded on the claim's matter record so others can rely on it. | No AI agent calls any operation<br>Nothing is signed, paid or entered in the books here<br>Only a decision a person has made is recorded |
| `mgmt:capability/insurance-programme-management` | provider_handover | insurance claim notification hand-over | The graph provider is third-party: the insurer or broker does the work. Claim notifications and what comes back sit beside the risk register, which holds the insurer's position. | The insurer and broker are reached through an anti-corruption layer<br>The operations describe the notification and its return, not the insurer's work |
| `mgmt:capability/lawsuit-and-claim-intake` | buy | legal matter management | Recording a claim, confirming it and requesting a legal hold is a standard function of a legal matter management product. | Nothing is recorded as a claim and no legal hold requested until the role holder confirms<br>A chargeback is taken in only once the billing provider has handed it back<br>Intake gives no view on liability |
| `mgmt:capability/outside-counsel-instruction` | buy | legal matter management | Comparing firms and drafting an instruction against a recorded claim is a function of the same matter management product. | No firm is chosen and nobody is instructed until the coordinator confirms<br>Whether the outside expert service's analysis may go to counsel is open |
| `mgmt:capability/workplace-service-management` | buy | workplace support service reporting | Support performance and cost by kind, and an approved support offering, are functions of the workplace support product already proposed. | Problems and needs are summarized by kind, never by person<br>No support offering stands before it is approved, and support grants no access<br>Nothing in the workplace technology plan is changed here |
| `mgmt:capability/outside-auditor-arrangement` | provider_handover | audit engagement hand-over | The graph provider is third-party: the outside auditor carries out the audit. The engagement and the report's hand-back are tracked with board reporting in Governance. | The auditor is reached through an anti-corruption layer<br>The operations describe the hand-over and the report's return, not the audit<br>Who signs the engagement is open and not assumed |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether and where sales tax is due on Durion's subscription fees, and who is liable to collect, report and remit it when a billing provider handles it | US states where customers are located (not listed); no federal sales tax source is in the RAG either | State revenue department guidance; Streamlined Sales Tax Governing Board |
| `mgmt-finance-investor-relations-1` | What records of sales tax collected through a provider the seller must keep and reconcile | US states involved (not listed) | State revenue department guidance |
| `mgmt-finance-investor-relations-1` | Whether federal and provincial sales taxes apply to subscriptions sold to customers in Canada, and the registration and reporting duties | Canada (federal and the provinces involved) | Canada Revenue Agency and provincial revenue authority guidance |
| `mgmt-finance-investor-relations-1` | How sales tax collected and owed is shown in the books | US (accounting standards) | FASB |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | The rule of the check is not recorded: which figures are compared, for which period, how often and what counts as a difference. The graph calls the reconciliation 'a rule'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How the work on sales tax divides between sales tax oversight (Tax & statutory filings) and billing provider management (Revenue collection & billing operations); the same question is open in that capability's entry. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What 'the corporation's tax position' holds for sales tax, and whether sales tax the provider handles appears in any return prepared in Tax & statutory filings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the provider's sales tax reports show individual customers; the personal-data flags are false on that assumption and Data Management & Security has not reviewed them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The limits the AI works within and the period of the Financial controller's review ('periodic review' in the graph). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The capability is 'basis: proposal' in the graph: no domain-map line names it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The tool design's query takes 'The period asked about', a Proposed input that is not in the contract's Inputs table. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | The Billing operations specialist may call record-sales-tax-check, so the role whose subdomain supplies the provider's sales tax figures may also record the check of them; no separation of duties is read, and the fraud controls in Accounting & financial reporting are not linked to sales tax oversight. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | Billing provider management gives 'The provider's sales tax handling, for review' to the Financial controller; sales tax oversight takes 'The provider's sales tax figures' from the Billing operations specialist. Whether they are one fact, and the two contracts' names for it, are not aligned. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | Both unattended operations of sales tax oversight (record-sales-tax-check, issue-sales-tax-difference) require on_behalf_of, and whose behalf an unattended run acts on is not stated. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Releasing shared components and off-boarding tools through a registry touches CI/CD pipeline tooling; needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Periodic regulatory disclosure is grouped with offering filings in the investor relations workspace; the compliance obligations and filings application is the alternative. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether the disputes and claims matter register and the legal hold register Durion builds share one record of a matter. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Customer environment closure and migration are proposed to run on the Technical Team's off-boarding tools; whether a product builds its own steps instead is the Product Team's choice. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
