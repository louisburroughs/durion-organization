---
id: mgmt:domain-model/review/outside-audit-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Arranging the outside audit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/outside-audit-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`, `mgmt-strategy-governance-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Does the board itself appoint the outside auditor, or does the Corporate secretary (with the CEO as the Management Team side) select and engage it? The journey records it as not decided. | The specification's outcome (an auditor would stand as arranged only on the board's appointment) and stage 1 of mgmt:journey/outside-audit-cycle (a board decision before the engagement). |
| `mgmt-strategy-governance-1` | Is the audit firm chosen and ordered through Procurement (vendor sourcing and selection, then corporate purchasing), or chosen in Governance with Procurement only placing the order? Needs agreement from mgmt-shared-operations. | A capability's owner for the choice of the auditor (Corporate buyer's approval or Corporate secretary's selection), the order of stage 1 and whether outside-auditor-arrangement requires vendor-sourcing-and-selection. |
| `mgmt-strategy-governance-1` | Which capability passes the shortfalls an audit finds to Compliance: outside auditor arrangement, board reporting, or the auditor directly through the Compliance row? Needs agreement from mgmt-risk-compliance. | Stage 4 of mgmt:journey/outside-audit-cycle (its input) and whether record-auditor-report guarantees a hand-over to Compliance. |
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

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/accounting-financial-reporting | That an outside auditor has been arranged (financial statement preparation contract, precondition 2) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | That an outside auditor has been arranged (control testing contract, precondition 4) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | The shortfalls an outside audit found, for control remediation follow-up (outcome of mgmt:journey/outside-audit-cycle; the context map sends audit findings to Governance only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/procurement | The need for an audit firm as a corporate vendor, and the chosen supplier back (graph edge 'support for the engagement of the audit firm as a corporate vendor'; journey stage 1) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/governance | Investors' call for an audit (journey trigger), and the audited statements to investors the journey leads to |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether an audit of the corporation's financial statements is required at all for a privately held corporation, and who must appoint the auditor (the board, a committee of it or the shareholders) | US: Delaware (entity) and federal; then Canada (federal and the province of any Canadian entity) | Statute and regulator guidance; Durion's certificate of incorporation, bylaws and investor agreements (not in the RAG) |
| `mgmt-strategy-governance-1` | What makes an auditor independent of the company it audits, and which professional standards an audit of a private company's statements follows | US federal and the state boards of accountancy of the states involved (not listed); then Canada | Regulator or standard-setter publications (auditing and independence standards); candidate hosts are not on the research allow-list |
| `mgmt-strategy-governance-1` | What the auditor must communicate to the board or those charged with governance, and what the board must record of it | US (Delaware and the applicable auditing standards); then Canada | Auditing standards and corporate-law sources |
| `mgmt-strategy-governance-1` | Whether records that show persons (an employee's expense, a supplier who is an individual) may be given to the auditor and under which safeguard | US federal and the states involved (not listed); then Canada (federal and provincial privacy law) | Privacy regulator guidance |
| `mgmt-strategy-governance-1` | Whether investors or lenders may require audited statements or a named class of auditor | US (contract and securities law); then Canada | Durion's investor and credit agreements (not in the RAG); securities regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | Journey outcome versus context map: mgmt:journey/outside-audit-cycle says the shortfalls an audit finds are with Compliance for follow-up, while ontologies/management/domain-models/context-map.md sends 'Audit findings, management letters' to Governance and only 'Control testing' to Compliance; no row carries findings from Governance to Compliance (already raised by mgmt-risk-compliance as mgmt.undecided.audit-shortfall-link-not-agreed). Answer would change the journey's stage 4 input, not a capability's owner. |
| `mgmt-strategy-governance-1` | Governance versus Procurement (mgmt-shared-operations): the graph and journey stage 1 put vendor sourcing and corporate purchasing beside the Corporate secretary's selection of the auditor, and mgmt:catalog/policy/corporate-buying-sits-in-procurement leaves open whether the outside auditor is bought through Procurement, where the Corporate buyer approves the choice of supplier. Two candidate roles could each hold the choice of the auditor. Answer would change a capability's owner for the choice; put to the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | The context map has two rows between External auditors and Governance ('Audit findings, management letters' and 'The audit engagement Governance arranges; findings reported to the board'); whether they are one link or two is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No context-map row carries 'an outside auditor is arranged' from Governance to Accounting & financial reporting or Compliance, though both contracts depend on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What makes an auditor independent, what a selection is measured against, what the audit covers and how often it is due are not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who signs the audit engagement, and whether its cost needs a budget confirmation or the board's approval; the delegated limits are not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What follows when the selected auditor does not take the engagement, reports late or is to be replaced. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The journey mgmt:journey/annual-financial-statements-and-audit names the Governance rules steward at the stage that uses this capability; the graph makes the Corporate secretary accountable. A role question. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | bss:journey/records-production uses this capability at stage 1; the entry lists it under Used by but no scenario covers records production, and no context-map row links Governance's audit arrangement to Business Support's records management. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether what is given to the outside auditor passes the disclosure gate, and whether a contact at the audit firm or a finding that names a person is personal data held in Governance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The error mgmt.undecided.purchase-contract-and-signature and mgmt.undecided.outside-provider-choice-owner and mgmt.undecided.audit-shortfall-link-not-agreed and mgmt.not-ready.outside-auditor-not-arranged are reused; mgmt:catalog/contract/outside-auditor-arrangement should be added to their 'raised by' column in errors.md. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | A new policy entry was written, mgmt:catalog/policy/outside-audit-arranged-in-governance, from the Decisions from review rows on the independent audit and the outside auditor role; financial statement preparation, control testing and board reporting cite the same decision as having no catalog entry and could link to it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-pass2-mgmt` | Board reporting's contract takes 'The outside auditor's findings' straight from the outside auditor (external party), while outside auditor arrangement's record-auditor-report takes the same report in and makes it available to board reporting; which capability first receives the auditor's report is not consistent between the two contracts (same subdomain, Governance). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-pass2-mgmt` | The outside auditor arrangement contract marks personal data 'Open' for the auditor's report, the selected auditor and the shortfalls, while the tool design marks every input and output personal_data false; one side is to be brought into line once it is decided whether a finding or a contact at the firm may name a person. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-pass2-mgmt` | Neither provider-unavailable code of outside auditor arrangement (auditor does not take the engagement; report late or not delivered) has a scenario or a next step for the caller, and no operation replaces an auditor or ends an engagement. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Releasing shared components and off-boarding tools through a registry touches CI/CD pipeline tooling; needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Periodic regulatory disclosure is grouped with offering filings in the investor relations workspace; the compliance obligations and filings application is the alternative. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether the disputes and claims matter register and the legal hold register Durion builds share one record of a matter. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Customer environment closure and migration are proposed to run on the Technical Team's off-boarding tools; whether a product builds its own steps instead is the Product Team's choice. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
