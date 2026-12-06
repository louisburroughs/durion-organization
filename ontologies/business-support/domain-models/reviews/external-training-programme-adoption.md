---
id: bss:domain-model/review/external-training-programme-adoption
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Bringing in an outside people-practice training programme

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/external-training-programme-adoption` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-people-enablement-1`, `bss-people-enablement-pass2-bss`, `bss-procurement-vendors-1`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-people-enablement-1` | Is External training programme sourcing one capability or three (gap identification, provider search and judgment of fit, adaptation)? It is used at stages 1, 2 and 5 with other capabilities in between. | The journey's stages and the capability list; the typed edges, which cannot show the order of a capability that recurs. |
| `bss-people-enablement-1` | Who decides that an outside programme is adopted or not adopted: the people-practice trainer on a judgment of fit, or the Business Support Team by consensus because its budget is spent? | The outcome of the scenario 'A decision not to adopt is recorded' and a possible consensus stage before contracting. |
| `bss-people-enablement-1` | Does Business Support buy an outside programme through its own Team budget or through the Management Team's corporate purchasing (the journey's stage 4 gap)? | The capabilities and owner of stage 4, and where the fact 'the programme has been obtained' comes from. |
| `bss-people-enablement-pass2-bss` | Stage 6 of bss:journey/external-training-programme-adoption uses only advice (vendor performance review guidance, renewal and exit advice); no capability holds Business Support's own review of its training provider, while bss:journey/recruiting-partner-performance-cycle uses bss:capability/recruiting-partner-performance-review and Product Teams have pt:capability/team-vendor-management. Does stage 6 need a capability for the review of an outside training provider (a new one, or within External training programme sourcing), owned by the people-practice trainer? | The capabilities and owner of stage 6, and the specification of External training programme sourcing (whose scope now ends at stage 5). |
| `bss-procurement-vendors-1` | Does Vendor management advice cover Business Support's own vendors (here the outside training provider, asked for by the People-practice trainer), or only Product Teams' vendors as the domain map scopes it? If Business Support's own buying goes through the Management Team's corporate purchasing (the gap at stage 4), is the provider then managed in Procurement? | Stage 6 of bss:journey/external-training-programme-adoption (this capability and Renewal and exit advice might leave it, replaced by the Management Team's corporate vendor management) and the specification's Background and scenarios. |
| `bss-procurement-vendors-1` | Is tracking a vendor against agreed measures (the graph's deterministic secondary mode) done only by the team, or also in Vendor management advice? | Would add scenarios and operations to this capability, or a new capability. |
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
| `bss-people-enablement-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/people-practice-training-materials | The demand view that shows a training gap (journey stage 1). |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/sourcing-purchasing | The stated training need, and back the sourcing options and the comparison of quotes (journey stage 2). The existing row is from Recruiting partner sourcing only. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/vendor-management | The provider judged to fit, for the security and privacy check (stage 3) and later the review of its results (stage 6). |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/contract-support | The provider and programme to be contracted (stage 4), and back the fact that the programme has been obtained. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/team-budget-profit-share-allocation | The cost of the programme to set against the Business Support Team's operating budget (stage 4); the Team Management subdomains have no recorded links. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/marketing-methods-training | A provider and programme search for marketing or analytics training (bss:journey/external-programme-adoption, stage 1); the existing row carries 'training approach' only. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | tech:domain/talent-development | Which programmes Business Support already offers (tech:journey/external-training-and-certification, stage 2); subdomain on the Technical side not identified. |
| `bss-procurement-vendors-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/vendor-management | The request for guidance on reviewing an outside training provider, and the vendor under review (stage 6) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/people-practice-training-materials | Vendor performance review guidance for the training provider (stage 6) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | pt:subdomain/purchasing-outside-services | Vendor performance review guidance: the row 'sourcing and vendor advice' names Sourcing & purchasing advice, not Vendor management advice |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/vendor-management | The request for guidance and the vendor under review; the only row is one-way, out to the team |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-people-enablement-1` | What the law requires before one party adapts or rewrites another party's training materials, and what a licence must grant. | United States (federal) first; Canada (federal) second | Regulator or official guidance on copyright in adapted works; not on the current allow-list, so a candidate source must be named. |
| `bss-people-enablement-1` | Whether passing facts about participants to an outside training provider brings privacy duties, and which. | United States (federal and the states involved, not listed); Canada | Privacy regulator guidance (for example the FTC for the United States); Business Support's Privacy & data protection to confirm. |
| `bss-procurement-vendors-1` | Any outside standard or practice for measuring and reviewing supplier performance that the standing review method would rest on; the RAG holds none. | none (practice, not law); United States first, then Canada, if any legal point arises | Standards body or professional body (for example a procurement institute's guidance on supplier performance management) |
| `bss-procurement-vendors-1` | Whether results of a training programme that describe how named participants fared, if used to review the provider, are personal data of employees and what handling they need. | United States (federal and the states involved, not listed); then Canada | Regulator guidance on employee personal information |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-people-enablement-1` | The Technical Team's journey map (tech:journey/external-training-and-certification, stage 2) treats this capability as a list of programmes Business Support offers to the Technical Team; the Business Support domain map scopes it to people-practice training and the context map has no row to the Technical Team. Changes no stage, owner or outcome here; parked in the Technical Team's domain map. |
| `bss-procurement-vendors-1` | The Business Support domain map scopes Procurement Advisory to advice for Product Teams, while bss:journey/external-training-programme-adoption (and bss:journey/external-programme-adoption, bss:journey/recruiting-partner-performance-cycle) uses vendor guidance for Business Support's own vendors; the Management policy mgmt:catalog/policy/corporate-buying-sits-in-procurement leaves open where Business Support buys for itself. Files: ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md. Would change the journey's stage 6. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-people-enablement-1` | Whether the provider's security and privacy check and the contract are conditions of adaptation, or only come earlier in the journey. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | How an adapted outside programme is released to teams; publishing and versioning of materials has no capability. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Whether this capability covers marketing and analytics programmes (used at stage 1 of bss:journey/external-programme-adoption). | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The Technical Team's journey uses this capability to check programmes already offered; no context-map row links the two. | ontologies/technical/domain-models/domain-map.md |
| `bss-people-enablement-1` | The row 'training approach' (both ways) with Marketing methods & training has no cross-domain contract and names no owner of what is exposed; none was written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | What flows out to a training provider on the two-way external row is not listed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | What a training gap is and what happens when a provider cannot deliver. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Roles named beside the capability in journey stages (service demand analyst, sourcing advisor, marketing and analytics trainer) have no graph edge to it; role questions. | ontologies/management/domain-models/domain-map.md |
| `bss-people-enablement-1` | Contract guarantee 7 (nothing about an individual is held) has no scenario. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The validator could not be run in this session (no shell); the tool design was checked by reading scripts/validate_tools.py only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-pass2-bss` | Precondition 4 of External training programme sourcing (the programme has been obtained) has no producing capability in the graph: no typed edge joins contract drafting, signature routing or operating budget management (stage 4) to it; the order is readable only from the journey's stage numbers. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-pass2-bss` | The journey has no branch for a decision not to adopt at stage 2, nor for a provider that cannot deliver (back to stage 2, or end with a decision not to adopt); stages 3 to 6 read as if every run reaches them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-pass2-bss` | In the tool design of Vendor performance review guidance the only caller role and output target are the Vendor relationship advisor and pt:subdomain/purchasing-outside-services; the people-practice trainer named at stage 6 can neither ask nor receive. Follows from the review notes' question on Business Support's own vendors. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-pass2-bss` | Contracts, scenarios and operations are not governed_by bss:policy/people-practice-materials-follow-management-frameworks in the graph; clause-level impact is found only by reading 'Rules enforced'. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | No review method, checklist, template, measure or review cadence is written; the guidance has nothing agreed to tailor from. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the Vendor relationship advisor's review after the effect covers, how often, and what follows when guidance is found wrong. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | How the result of a team's vendor review reaches Renewal and exit advice other than by the team stating it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What 'the provider's results' are at stage 6 for a training programme, and whether any are personal data. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor can be an individual; if so, inputs and outputs of vendor guidance are personal data. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether the guidance is recorded, where and for how long; its service level; where the standing method is published. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Candidate role names (Vendor relationship advisor, Procurement guidance curator) are not agreed. | ontologies/management/domain-models/domain-map.md |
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
