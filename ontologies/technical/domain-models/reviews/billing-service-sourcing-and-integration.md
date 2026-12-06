---
id: tech:domain-model/review/billing-service-sourcing-and-integration
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Sourcing and integrating the standard billing service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/billing-service-sourcing-and-integration` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Does the record of which products depend on which AI model sit in the recommendation and adoption register (model provider watch, contract open question 1)? | The outcome of model provider watch guarantee 1 (which teams are told) and the inputs of the register's specification. |
| `tech-architecture-standards-1` | In stage 5 of the billing journey, is a release of the standard billing integration made through Component maintenance and release, through Standard billing integration alone, or through both? Standard billing integration's contract already has the Component maintainer approve each change and publish each release; this capability's candidate mode has the role approve each release. | The journey's stage 5 (one capability or two) and the outcome of both specifications (one approval or two before a release of the integration is available). |
| `tech-architecture-standards-1` | What makes an adoption count for the register: the adopting team's confirmation, a report by a Technical Team role, or the product's own shipped-component record? And is a team ever asked to report an adoption? | The outcome of the register's second scenario and whether stage 7 has a hand-over from Billing integration operation to the register (a requires edge and a context-map row into the Technical Team); it also decides whether the deterministic mode can hold. |
| `tech-architecture-standards-1` | Does Component maintenance and release cover what products do not embed (generators, agent and pipeline tooling, off-boarding automation, a design system)? The journey map records that it does not cover pipeline tooling, yet thirteen journeys of other domains use it for such releases. | The stages of those journeys (they would need another release capability) and possibly a capability's owner (releases of tooling would sit with the domain that builds it). |
| `tech-architecture-standards-pass2-tech` | Is the standard billing integration, which every product must use under the policy 'There is one standard billing service for every product', entered in the Recommendation and adoption register as a recommendation (which by the register's guarantee 7 and tech.declined.recommendation-is-not-a-requirement binds no team), or is it kept out of the register as a standardized component and its adopters traced another way? Nothing in stages 1 to 5 enters it, and the register is not governed_by the billing policy. | Whether stage 7 of tech:journey/billing-service-sourcing-and-integration uses the register at all, and the outcome of the register's specification for an item every product must adopt (recorded as a non-binding recommendation, or declined). |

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
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/reusable-frameworks-components | A team's confirmation of what it adopted (here, that a product embeds the standard billing integration), for the register. The only row between the two runs out to the team. |
| `tech-architecture-standards-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reusable-frameworks-components | Recommended packaged innovations and the teams that adopted them, for the one register (Innovation adoption reporting). The existing row carries 'reusable components' only. |
| `tech-architecture-standards-1` | bss:subdomain/records-management-retention | tech:subdomain/reusable-frameworks-components | The retention schedule and legal holds the register follows, and any confirmation back that an entry was kept or disposed of. |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | open (Business Support Team; the subdomain was not established in this run) | Which teams adopted a recommended component, read from the register in bss:journey/vulnerability-remediation (stage 2) and bss:journey/open-source-licence-clearance (stage 4). |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | mgmt:subdomain/standards | What the register shows, read in mgmt:journey/standard-retirement (stage 2). |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/devops | Releases of shared components reach a product's pipelines and running product; the row 'frameworks, standard billing integration' ends in Product engineering (the same point the billing integration's cross-domain contract raises). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Licence terms and other legal duties that attach to a framework or component Durion releases for its products to embed, including third-party and open-source material inside it | US (federal copyright law; contract law of the states involved, not listed); Canada (federal and provincial) | Statute or regulator guidance, and the licences themselves; Business Support's Legal (open-source licence advice) |
| `tech-architecture-standards-1` | Whether any law, regulation or customer contract requires a record of the software components a product ships or depends on (a software bill of materials), which would bear on what the register and the products' own records must hold | US (federal, and the states involved, not listed); Canada (federal and provincial) | Regulator or standards-body publication |
| `tech-architecture-standards-1` | How long a register of recommended components and their adopters must or may be kept; no retention period is written for any kind of record | US (federal and the states involved, not listed); Canada | Business Support's retention schedule, and the law it rests on |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Within the Technical Team, not cross-team: the journey map (tech:journey/pipeline-tooling-development, stage 5 gap) says Component maintenance and release 'covers embedded components, not pipeline tooling', while journeys of AI & Agent Engineering, Delivery Practices & Tooling and Experimentation & Innovation use it to release generators, agent tooling, off-boarding automation and packaged innovations. Would change those journeys' stages; raised under for_steward. |
| `tech-architecture-standards-1` | Technical context map and Product Team context map both end the row 'frameworks, standard billing integration' in Product engineering, while the Product Team's capability that embeds and runs the billing integration sits in DevOps (ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md). Already raised by the billing integration's cross-domain contract; it would change no stage, owner or outcome here. Park in the Product Team domain map. |
| `tech-architecture-standards-1` | Standard billing integration's contract (same domain, same subdomain) and this run's Component maintenance and release contract both describe approving and publishing a release of the integration. Not a contradiction of rules, but two candidate routes for one release; raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Releasing shared components and off-boarding tools through a registry touches CI/CD pipeline tooling; needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Periodic regulatory disclosure is grouped with offering filings in the investor relations workspace; the compliance obligations and filings application is the alternative. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether the disputes and claims matter register and the legal hold register Durion builds share one record of a matter. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Customer environment closure and migration are proposed to run on the Technical Team's off-boarding tools; whether a product builds its own steps instead is the Product Team's choice. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What is checked before a release of a shared component is approved (approved standards, security and privacy policies, licence clearance, sandbox testing). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a version means, what may change between versions and how long an earlier release stays available. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How adopting teams are told of a release and whether a team must ever take one (the billing integration's contract asks the same). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Planned retirement of a healthy but superseded component has no capability (gap in tech:journey/shared-component-lifecycle, stage 6). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What counts as a recommendation the register holds beyond components and packaged innovations (the graph adds frameworks; journeys add reference architectures, a design system and tooling), and whether each release is an entry. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | When and against what the register is reconciled with products' shipped-component records. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who outside the Technical Team may read the register (Business Support and Management journeys use it; no context-map row). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No retention period is set for the register's entries, and how a legal hold reaches the Technical Team is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The cross-domain contract reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration still marks its 'Frameworks' row open (its open question 1); it can now be filled from the Component maintenance and release contract. Not edited in this run. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The gap text in tech:journey/pipeline-tooling-adoption stage 4 ('Two adoption registers exist as candidates') is stale: the graph node tech:capability/innovation-adoption-register is now labelled 'Innovation adoption reporting' and passes to the one register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The domain map says the register covers 'components and packaged innovations'; the graph description says 'components, frameworks and packaged innovations'. The entry follows the graph description and the policy quotes the decision. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Role questions: who holds the Component maintainer role; whether the Innovation disseminator and a Product Team role may write to the register themselves. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The register's mode is deterministic, yet every command in the tool design is called by a role, because the events that would drive it by rule are not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No review of the tool designs' personal-data flags (all false) by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The event tech:event/component-maintenance-and-release/component-release-published refers to a cross-domain contract whose frameworks half is open; the Product Team side has no matching event. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | tech:capability/component-intake makes precondition 1 of Component maintenance and release true (component in the maintained reusable set) but has no catalog entry and no typed edge to it. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | tech:role/innovation-disseminator is a caller of three register operations with no relates_to edge to tech:capability/recommendation-and-adoption-register; no Product Team role is a caller of the register although stage 7 names pt:role/product-engineer and pt:role/delivery-engineer. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | The rule tech:policy/one-register-of-recommendations-and-adoptions and its three declined codes appear in no other team's files, although bss:journey/vulnerability-remediation, bss:journey/open-source-licence-clearance and mgmt:journey/standard-retirement use the register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Innovation adoption reporting (Packaging & dissemination), which passes adoptions to the one register, has no typed edge to tech:capability/recommendation-and-adoption-register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | A product whose adoption is never recorded would not be reached by a fault advisory; tech:capability/component-advisory-and-withdrawal has no entry, contract, tool design or typed edge to either capability, so the path from a faulty billing release to its adopters stops at the register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | If a billing release went through Component maintenance and release alone, the selected-provider condition (Standard billing integration's requires edge to Shared vendor selection) would be checked nowhere; this sharpens, and depends on, the existing stage-5 route question with the steward. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
