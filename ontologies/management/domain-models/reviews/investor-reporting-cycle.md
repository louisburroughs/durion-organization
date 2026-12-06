---
id: mgmt:domain-model/review/investor-reporting-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting to investors and shareholders

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/investor-reporting-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-finance-investor-relations-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Is any periodic disclosure to a securities regulator due from Durion Software Solutions (a privately held Delaware corporation from 1 January 2027), and if so which, to which regulator and when? Nothing in the repository or the RAG says; the journey says 'any periodic regulatory disclosure'. | The journey's stage 5 (whether the capability is used at all in the reporting cycle) and the specification's outcome: every scenario starts from 'a periodic disclosure is due'. |
| `mgmt-finance-investor-relations-1` | Who submits a periodic disclosure and answers the securities regulator: Existing investor relations (this capability), Compliance's regulatory filings and inspections, or the outside service on Durion's behalf? The same question is open for offering filings. | The capability's owner for the submission step and the specification's first scenario. |
| `mgmt-finance-investor-relations-pass2-mgmt` | In mgmt:journey/investor-reporting-cycle the disclosure gate is stage 4, but a periodic regulatory disclosure is instructed, prepared by the outside securities service and approved only in stage 5, while the capability requires both halves of the gate. Does a periodic disclosure go through the gate inside stage 5 (after preparation), or does stage 5's disclosure part move before stage 4? Needs agreement from mgmt-strategy-governance and mgmt-risk-compliance. | The journey's stages 4 and 5 (order, or a second clearance) and the outcome of the periodic regulatory disclosure specification (which clearance a submission rests on). |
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
| `mgmt-finance-investor-relations-1` | external party: outside securities service (third-party expert service) | mgmt:subdomain/existing-investor-relations | The instruction to prepare a periodic disclosure, and the prepared disclosure back. External legal counsel is linked to Governance, Compliance and Disputes & claims only; no outside expert is linked to Existing investor relations. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/existing-investor-relations | The securities rules that say which periodic disclosures are due. The row 'Securities and offering rules' ends in New investor relations. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/compliance | The prepared disclosure brought to the disclosure gate for the compliance check, and the outcome back (the same gap is recorded in the outbound disclosure compliance check contract). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether a privately held Delaware corporation that has raised capital owes any periodic disclosure or notice to securities regulators, which and when (for example after an exempt offering, or on reaching a size or holder threshold) | US federal | Securities and Exchange Commission rules and guidance (www.sec.gov, www.investor.gov) |
| `mgmt-finance-investor-relations-1` | Periodic or renewal notice filings owed to state securities regulators after an offering | US states where investors are located (not listed) | State securities regulator guidance |
| `mgmt-finance-investor-relations-1` | Who must sign or certify a periodic disclosure for the company | US federal; then the states involved | Securities and Exchange Commission rules |
| `mgmt-finance-investor-relations-1` | Continuous disclosure and exempt-distribution reporting duties if investors are in Canada | Canada (provincial securities regulators) | Provincial securities commission instruments and guidance (candidate for the research allow-list; none is on it) |
| `mgmt-finance-investor-relations-1` | What personal data about investors, directors and officers a disclosure must or may hold | US federal and states involved; Canada | Securities regulator form instructions; privacy regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How the outside securities service is engaged, and whether it is the same outside legal service that prepares offering filings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Who signs a periodic disclosure for the company and whether anyone beyond the Investor relations officer approves; Governance keeps who may sign. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether the financial content is the approved financial statements, and whether figures for a period that is not closed may be disclosed (the same point is open for investor reporting). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What follows a regulator's question about, or refusal of, a disclosure, and whether it then becomes a government inquiry led from Compliance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an event between reporting dates can require a disclosure; the capability covers periodic ones only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The capability is 'basis: proposal' in the graph: no domain-map line names it, only the context-map external-party row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The tool design has no query: the contract names no reader of a disclosure beyond the accountable role holder. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The personal-data flags on a disclosure are precautionary; Data Management & Security has not reviewed them. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | The graph has mgmt:capability/periodic-regulatory-disclosure governed_by mgmt:policy/signing-authority-kept-in-governance, but the contract's 'Rules enforced' does not cite it and raises mgmt.undecided.periodic-disclosure-signatory instead; no row carries the signatory list from Governance to Existing investor relations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | The outbound disclosure compliance check contract was written for the capital raise and names New investor relations as the source of material; Existing investor relations' periodic disclosure and investor report are not among its sources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | The context-map row 'Securities regulators, Existing investor relations, Periodic disclosures' is two-way, but no operation receives what comes back from a regulator. | ontologies/management/domain-models/domain-map.md |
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
- `generate_tools --check`: passed
