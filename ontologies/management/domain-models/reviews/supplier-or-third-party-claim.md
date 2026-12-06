---
id: mgmt:domain-model/review/supplier-or-third-party-claim
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Pursuing a claim against a supplier or other party

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/supplier-or-third-party-claim` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-finance-investor-relations-pass2-mgmt`, `mgmt-risk-compliance-1`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Does a fraud finding that a supplier or another party owes the corporation go straight to Disputes & claims as a claim (a context-map row Accounting & financial reporting to Disputes & claims), or does it pass through Procurement or another subdomain first? | The stages of mgmt:journey/supplier-or-third-party-claim (whether stage 1 to 2 is a direct hand-over) and the outcome of the hand-over scenario in the specification |
| `mgmt-finance-investor-relations-1` | Who investigates suspected fraud that concerns the Financial controller or someone working on the investigation (another role, Compliance, an outside investigator, the board)? | The owner of the capability for such cases and the outcome of a scenario not yet written |
| `mgmt-finance-investor-relations-pass2-mgmt` | At stage 5 (Recovery and recording) of mgmt:journey/supplier-or-third-party-claim, which capability records an amount a supplier or another party owes the corporation, receives the money, and writes off or corrects the fraud loss when a claim is abandoned or recovers less? Provision and liability accounting covers only provisions, penalties and contingent liabilities the corporation owes, and cash receipts in the graph come only from central revenue collection. | The capabilities used at stage 5 of mgmt:journey/supplier-or-third-party-claim (a new or widened Accounting & financial reporting capability, and possibly a Capital planning or Revenue collection capability for receiving the money), and the outcome of the provision-and-liability-accounting specification if it is widened to recoveries |
| `mgmt-risk-compliance-1` | Who decides whether a claim of the corporation is worth pursuing, and how hard (journey gap, stage 3)? | The roles at stage 3 of mgmt:journey/supplier-or-third-party-claim and the outcome of the scenario 'A claim is pursued only on a person's decision' |
| `mgmt-risk-compliance-1` | When is outside counsel needed for a pursuit ('with counsel where needed', stage 4): always, or on what test? | Whether Claim pursuit requires Outside counsel instruction, and the outcome of the counsel scenario |
| `mgmt-risk-compliance-1` | Is a claim on a supplier a Product Team bought from pursued by the team or in Disputes & claims? The Management decision says Disputes & claims covers every claim by or against the company; bss:journey/vendor-failure-advice stage 5 records it as a gap. | The stages of bss:journey/vendor-failure-advice (5) and pt:journey/team-vendor-dispute (5) |
| `sourcing` | Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative? | A capability's owner and a specification outcome: one record would merge the two realizations (desk versus component sourcing record) and remove one capability's own record. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `pt:capability/customer-dispute-referral`, `pt:capability/account-health-monitoring` | None |
| None | None | `bss:capability/data-catalog-maintenance`, `bss:capability/data-classification` | None |
| None | None | `pt:capability/feedback-collection-and-consolidation`, `pt:capability/customer-need-synthesis`, `pt:capability/feedback-loop-closure`, `pt:capability/analytics-data-preparation`, `pt:capability/channel-performance-analysis`, `pt:capability/marketing-effectiveness-analysis` | None |
| None | None | `mgmt:capability/financial-fraud-investigation`, `pt:capability/product-p-l-review` | None |
| None | None | `mgmt:capability/supplier-claim-pursuit` | None |
| None | None | `pt:capability/r-d-fund-allocation`, `bss:capability/tmlu-review` | None |
| None | None | `pt:capability/improvement-outcome-review`, `pt:capability/roadmap-item-handoff`, `tech:capability/progress-tracking`, `mgmt:capability/mandatory-cross-team-change-coordination` | None |
| None | None | `bss:capability/licence-clearance-recording` | None |
| None | None | `tech:capability/component-intake` | None |
| None | None | `tech:capability/licence-clearance-record-keeping` | None |
| None | None | `mgmt:capability/health-and-safety-obligation-tracking` | None |
| None | None | `mgmt:capability/corporate-continuity-planning`, `mgmt:capability/certification-and-external-audits` | None |
| None | None | `bss:capability/reporting-standards-definition`, `tech:capability/adoption-documentation`, `mgmt:capability/fraud-prevention-strategy`, `tech:capability/observability-pattern-adoption`, `bss:capability/analytics-data-use-guidance` | None |
| None | None | `tech:capability/non-production-isolation` | None |
| None | None | `bss:capability/security-incident-response`, `bss:capability/breach-notification` | None |
| None | None | `pt:capability/architecture-and-framework-selection` | None |
| None | None | `pt:capability/backup-and-restore-operation`, `pt:capability/recovery-exercising` | None |
| None | None | `mgmt:capability/strategic-partnership-planning` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `pt:capability/customer-dispute-referral` | buy | customer relationship and contract management | The referral is a case raised from the customer contract register and handed to Disputes & claims. A bought sales and contract product with a referral step carries it. | Nothing passes to Disputes & claims until the Account executive makes the referral (guarantee 2).<br>A card chargeback is never referred; it stays with revenue collection (guarantee 3).<br>The referral decides nothing in the dispute (guarantee 4). |
| `bss:capability/data-catalog-maintenance` | buy | data catalog | A data catalog with automatic entry and after-the-fact sampling is a common product category. No existing group holds data governance records, so a new one is proposed. | The catalog takes over no product ontology (guarantee 2).<br>The catalog collects, hands over and grants access to nothing (guarantee 5).<br>Entries holding personal data are marked for the inventory (guarantee 3). |
| `pt:capability/feedback-collection-and-consolidation` | buy | customer feedback management | Merging feedback from several sources with its sources kept is what bought feedback and research repositories do. It sits beside customer analysis and discovery research. | Each item keeps where it came from and a repeated problem is held once (guarantees 1 and 2).<br>The body of feedback is never a stated need or a roadmap decision (guarantee 5). |
| `mgmt:capability/financial-fraud-investigation` | manual | investigation case record | The Financial controller leads each case and AI analyses transactions already held in the accounting records. The case record sits beside the fraud controls until its delivery routes are agreed. | An alert is not a finding; the facts are established by the investigation (guarantee 2).<br>Records are drawn on where they are kept and not moved (guarantee 3).<br>No hand-over is made over an assumed link (guarantee 7). |
| `mgmt:capability/supplier-claim-pursuit` | provider_handover | outside counsel hand-over | The graph's provider is third-party; outside counsel pursues the claim. The decision and the hand-over sit with the other dispute and claim matters. | The operations describe the decision, the hand-over and what comes back, not counsel's work. |
| `pt:capability/customer-need-synthesis` | buy | customer feedback management | Drafting needs from consolidated feedback with a confirmation step fits the same research repository. Its approval step must be configured before any need is released. | No drafted need reaches the roadmap until the Customer insight steward confirms it (guarantee 2).<br>A stated need orders nothing on the roadmap (guarantee 5). |
| `pt:capability/feedback-loop-closure` | buy | customer feedback management | Replies are drafted from the feedback the repository holds and sent once approved. Account customers are reached through the Customer success partner. | No reply is given until the Customer insight steward approves it (guarantee 2).<br>A reply rests only on the agreed roadmap (guarantee 3). |
| `pt:capability/r-d-fund-allocation` | build | team decision record | The commitment is part of the team's own profit participation decision, which sits in the team register Durion builds. Keeping it there avoids a second record of the split. | Nothing is committed before the team agrees the split by consensus (guarantees 2 and 3).<br>Neither Business Support nor the Management Team commits or changes it (guarantee 4).<br>Committing the fund changes no operating budget (guarantee 6). |
| `pt:capability/improvement-outcome-review` | buy | product roadmap and work planning | The judgement is fed back to roadmap prioritization, which is proposed in the team work planning application. An acceptance step is configured on the drafted conclusion. | A drafted conclusion is not the judgement until the Roadmap steward accepts it (guarantee 2).<br>A judgement changes no agreed roadmap by itself (guarantee 4). |
| `pt:capability/roadmap-item-handoff` | buy | product roadmap and work planning | Handing confirmed roadmap items to Project management is a step inside the same work planning product as prioritization and work planning. | Only confirmed items of the agreed roadmap are handed on (guarantees 2 and 3).<br>Handing off plans no work and changes no roadmap (guarantees 4 and 5). |
| `bss:capability/data-classification` | buy | data catalog | Classification proposals with steward approval are usually a function of the data catalog product. It shares the new data catalog group. | No proposal is relied on until the Data steward approves it (guarantee 1).<br>A classification sets no control and chooses no vendor (guarantees 3 and 4). |
| `bss:capability/tmlu-review` | manual | team decision record | The review is a conversation among people and AI only prepares evidence. Its held-and-result fact is recorded in the team register, as for the Product and Technical Teams. | Only the fact of the review and its result leave Responsibilities & TMLUs (guarantee 4).<br>No Business Support service holds the TMLU or the review (guarantee 6). |
| `tech:capability/progress-tracking` | buy | product roadmap and work planning | Gathering status from work systems and showing progress to members is a standard function of the work planning product the team already uses. | Status that cannot be gathered is shown as not known (guarantee 2).<br>Evidence for a member holds nothing of the TMLU's content (guarantee 4).<br>Tracking raises no shortfall and changes nothing it tracks (guarantee 5). |
| `bss:capability/licence-clearance-recording` | buy | service request and records | The advice reaches teams through the Business Support service request desk, which can keep it as a clearance record with retention and hold rules. Whether this and the Technical Team's record are one record is open. | Only the service's advice is recorded and no judgement is added (guarantee 3).<br>A record approves nothing and changes no other register (guarantee 4).<br>No record is disposed of under a legal hold or before its retention period (guarantee 5). |
| `tech:capability/component-intake` | buy | component registry | Intake is the entry step of the shared component registry where maintenance and release are already proposed as bought. | A component is in the reusable set only once the Component maintainer accepts it (guarantees 1 and 2).<br>Intake obliges no Product Team and runs nothing in a product (guarantee 4). |
| `tech:capability/licence-clearance-record-keeping` | build | component sourcing record | The record is kept against the component with its approved assessment, beside the build-or-buy and licence assessment record Durion builds. | Nothing is kept from a draft the Sourcing analyst has not approved (guarantee 2).<br>The record never stands in for a product's own record of what it ships (guarantee 4).<br>A record under a legal hold is not disposed of (guarantee 5). |
| `mgmt:capability/health-and-safety-obligation-tracking` | buy | compliance obligations and filings | Tracking published obligations and preparing filing content with an approval step fits the compliance obligations and filings application. | Nothing reaches an authority until the accountable role holder approves it (guarantee 3).<br>No obligation is applied to a place not identified (guarantee 5). |
| `pt:capability/product-p-l-review` | buy | budgeting and financial reporting | The reading is made on the figures the team budget application already holds. It adds a reading, not a figure. | No reading is made before the period is closed and explained (guarantee 3).<br>The reading changes no figure and decides nothing (guarantees 4 and 5). |
| `mgmt:capability/corporate-continuity-planning` | buy | risk and continuity management | Continuity plans with approval and review are commonly a module of risk management products, beside the enterprise risk register. | No draft stands as the plan before it is approved (guarantees 1 and 2).<br>No product's backup and recovery requirements are set in the plan (guarantee 4). |
| `mgmt:capability/mandatory-cross-team-change-coordination` | buy | product roadmap and work planning | Tracking each team's reported progress against a fixed date is a cross-team view of the work planning product. No approval of a team's plan may be configured. | A change binds no team until a person declares it (guarantee 1).<br>A team's plan is neither approved nor declined (guarantee 4).<br>No work of the change in a product is done here (guarantee 3). |
| `bss:capability/reporting-standards-definition` | buy | controlled-document publishing | A published standard with drafts kept apart from the last published version is what the publishing application does. | A draft is never among the published standards (guarantee 2).<br>Business Support produces no team's report or figures (guarantee 5). |
| `tech:capability/adoption-documentation` | buy | controlled-document publishing | Approved documentation offered to every team is controlled-document publishing with an approval step. | No draft reaches a team until the Innovation disseminator approves it (guarantee 2).<br>Documenting an item does not record it in the recommendation and adoption register (guarantee 5). |
| `tech:capability/non-production-isolation` | build | sandbox provisioning | The isolation rules are applied as part of provisioning the tools-development sandboxes, which Durion is proposed to build. | A sandbox reaches no production system and no Product Team sandbox (guarantees 1 and 2).<br>No connection is made on request (guarantee 4).<br>A found breach is recorded and the Sandbox steward knows of it (guarantee 5). |
| `pt:capability/account-health-monitoring` | buy | customer relationship and contract management | Health scoring and at-risk flags from usage and support signals are a standard function of customer success products. | A flag decides nothing for the customer (guarantee 3).<br>The account neither stops nor resumes service on billing (guarantee 4). |
| `mgmt:capability/fraud-prevention-strategy` | buy | controlled-document publishing | The strategy is a versioned document a person sets and revises, like the other rules Management publishes. | The strategy is set by a person; AI only analyses and drafts (guarantee 1).<br>A revision changes no control by itself (guarantee 3). |
| `bss:capability/breach-notification` | provider_handover | outside legal expertise hand-over | The graph's provider is third-party; outside legal expertise assesses the notice duties. The hand-over and the Privacy officer's decision are kept with the incident record. | The Privacy officer decides; the outside assessment is not the decision.<br>No notice is delivered while approval and delivery are undecided. |
| `bss:capability/security-incident-response` | buy | security incident management | Incident records with decisions, timeline and joint work with a Product Team's SRE are a common product category. No existing group holds security incidents, so a new one is proposed. | Every containment and recovery decision is the Security incident responder's (guarantee 2).<br>No break-glass access is granted from here (guarantee 5).<br>A cross-team incident is referred, not led (guarantee 4). |
| `pt:capability/architecture-and-framework-selection` | build | architecture decision records | Choices are recorded as architecture decision records linked to the business decision they implement, kept with the product ontology Durion builds. | Only an approved standard binds; departures go to Standards as an exception request (guarantees 2 and 3).<br>No AI agent records a choice by itself (guarantee 5). |
| `pt:capability/backup-and-restore-operation` | buy | production operations | Scheduled backups with recorded runs and gated restores are standard functions of production operations tooling. | No restore overwrites production before the Delivery engineer approves it (guarantee 2).<br>A backup under a legal hold is kept (guarantee 4). |
| `pt:capability/recovery-exercising` | buy | production operations | Rehearsals run on the same production operations tooling as backups and restores. The Technical Team supplies the practice and runs none. | A result stands only once the Site reliability engineer confirms it (guarantee 1).<br>A rehearsal that fails is recorded as a shortfall, never as met (guarantee 2). |
| `tech:capability/observability-pattern-adoption` | buy | controlled-document publishing | An approved practice is published once to every Product Team's SRE, which the publishing application does. Any tooling a team adopts is its own choice. | A practice is offered only once the Observability tooling engineer approves it (guarantee 1).<br>The Technical Team installs and runs nothing in a product (guarantee 4).<br>An offered practice binds no team (guarantee 5). |
| `bss:capability/analytics-data-use-guidance` | buy | controlled-document publishing | Guidance published with its source requirements sits with the analytics method library already proposed in the publishing application. | New or privacy-sensitive guidance is not issued until approved (guarantee 2).<br>Guidance never sets or waives a requirement and approves no analysis (guarantees 3 and 4). |
| `pt:capability/analytics-data-preparation` | buy | product analytics | Data is prepared for a framed question in the same analysis product as usage and customer analysis. | Nothing is prepared for a question no person has framed (guarantee 2).<br>Business Support prepares none of the team's data (guarantee 3). |
| `pt:capability/channel-performance-analysis` | buy | product analytics | Findings are produced from prepared data in the same analysis product. They are evidence for the team's channel choice. | No findings from data not prepared (guarantee 2).<br>Findings decide nothing (guarantee 4). |
| `pt:capability/marketing-effectiveness-analysis` | buy | product analytics | Insights against agreed measures are produced from prepared data in the same analysis product. | Nothing is measured against measures nobody agreed (guarantee 3).<br>Insights decide nothing (guarantee 5). |
| `mgmt:capability/certification-and-external-audits` | provider_handover | outside audit hand-over | The graph's provider is third-party; a certification body carries out the audit. Evidence and the body's outcome sit beside control testing in the risk register. | The operations describe the evidence, the hand-over and the hand-back, not the body's work. |
| `mgmt:capability/strategic-partnership-planning` | build | portfolio and strategy planning | Partner profiles and plans draw on market intelligence and the portfolio model, which sit in the planning workspace Durion builds. | A draft plan is never an agreed partnership (guarantee 2).<br>Nothing about Durion leaves for a partner without passing the disclosure gate (guarantee 4).<br>No sanctions or export match is decided here (guarantee 3). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/disputes-claims | Fraud findings that a supplier or another party failed to meet what it owes the corporation, with the loss (journey stage 1 to 2; graph edge 'destination of cases that lead to a claim') |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/compliance | Fraud findings under the fraud-prevention strategy (graph edge; mgmt:journey/fraud-prevention-strategy-cycle stage 4) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/employment-separation | Findings on the conduct of an employee involved (graph edge; mgmt:journey/suspected-financial-fraud stage 5) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/enterprise-risk | The fraud loss for risk reporting and insurance (graph edge; mgmt:journey/insurance-claim stage 1) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/accounting-financial-reporting | bss:subdomain/records-management-retention | Preservation of records for a fraud investigation (gap in mgmt:journey/suspected-financial-fraud stage 3) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/disputes-claims | A report of a supplier failure and the vendor relationship and performance record a claim rests on |
| `mgmt-risk-compliance-1` | pt:subdomain/purchasing-outside-services | mgmt:subdomain/disputes-claims | A Product Team's report of a failure by a supplier the team bought from |
| `mgmt-risk-compliance-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/disputes-claims | A fraud finding that caused a loss a party owes the corporation for |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | bss:subdomain/regulatory-compliance-advisory | What a claim being pursued needs from the Legal domain (the row is one-way, into the Management Team) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/procurement | The outcome of a pursuit, for the update of supplier risk (journey stage 6) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Whether and when suspected financial fraud must or may be reported to law enforcement or a regulator, and by whom | US federal and the states involved (not listed); Canada federal and provincial | Statute and regulator guidance (for example SEC, IRS, Canadian federal sources on the allow-list) |
| `mgmt-finance-investor-relations-1` | What limits apply when an employer investigates an employee's financial conduct (records it may examine, the employee's rights, interviews) | US federal and the states where the employee works (not listed); Canada federal and provincial | Statute and labour or privacy regulator guidance |
| `mgmt-finance-investor-relations-1` | Whether a fraud loss creates a duty to preserve records before any claim is filed | US federal and Delaware; Canada | Court rules or legal guidance on preservation duties |
| `mgmt-finance-investor-relations-1` | How a fraud loss is recognised and disclosed in the financial statements | US (FASB); IFRS if adopted | Accounting standards (FASB, IFRS Foundation) |
| `mgmt-risk-compliance-1` | Limitation periods for contract and other claims the corporation may bring against a supplier or another party | US: Delaware and each other state whose law governs the contract or the claim (not listed); Canada: provincial | state and provincial statutes, or a regulator or court summary |
| `mgmt-risk-compliance-1` | Whether a written demand or notice must precede a claim, and what it must contain | US: state law and the contract's governing law (not listed); Canada: provincial | statute or court rules; the supplier contracts themselves (not in the RAG) |
| `mgmt-risk-compliance-1` | How legal privilege and work product are kept when AI assists in assessing a claim and when other subdomains supply material | US: federal rules of evidence and civil procedure, and state law; Canada: federal and provincial law on solicitor-client privilege | court rules and bar or regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | The journey gap for mgmt:journey/suspected-financial-fraud stage 3 says Accounting & financial reporting would request a legal hold through Compliance or Disputes & claims; bss:catalog/policy/who-may-request-a-legal-hold names those two and Business Support's Legal only. Not a contradiction, but the route is recorded nowhere; reported, not resolved. |
| `mgmt-risk-compliance-1` | bss:journey/vendor-failure-advice stage 5 (ontologies/business-support/domain-models/journey-map.md) says it is not stated whether a claim on a team's own vendor is pursued by the team or the Management Team; the Management domain map's decision ('Disputes & claims covers every claim by or against the company, whoever the other party is') and mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims point 3 appear to settle it for the Management Team. Not resolved here. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | How a fraud investigation involving an employee joins HR's complaint investigation, and what facts cross | ontologies/management/domain-models/domain-map.md (open questions; Finance & Investor Relations and Human Resources) |
| `mgmt-finance-investor-relations-1` | Whether payroll is covered by fraud investigation and fraud controls | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Reporting suspected fraud to an authority, and whether Compliance does it as single point of contact | ontologies/management/domain-models/domain-map.md (Risk & Compliance) |
| `mgmt-finance-investor-relations-1` | Use of an outside investigator, especially where a C-level executive is concerned | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the AI may read and analyse in an investigation, and which security, privacy and retention rules bind the investigation record | ontologies/business-support/domain-models/domain-map.md (Data Management & Security) |
| `mgmt-finance-investor-relations-1` | Who besides the Financial controller may read fraud findings | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What a report of suspected fraud must hold and who may make one | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-pass2-mgmt` | The fraud findings hand-over is flagged personal_data true in both tools files, but the Claim pursuit contract lists the same input as 'Open'; the two sides should state the same, after review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md (Data Management & Security) |
| `mgmt-finance-investor-relations-pass2-mgmt` | Whether Disputes & claims is told the fraud loss as found by the investigation or as booked in the accounts; nothing states which figure a claim rests on. | ontologies/management/domain-models/domain-map.md (open questions; Finance & Investor Relations and Risk & Compliance) |
| `mgmt-finance-investor-relations-pass2-mgmt` | How a recovery from a supplier or another party is recognised in the financial statements (US GAAP; IFRS if adopted) is not in the RAG. | ontologies/management/domain-models/domain-map.md (open questions; Finance & Investor Relations, evidence needed) |
| `mgmt-risk-compliance-1` | The slug 'supplier-claim-pursuit' is narrower than the label 'Claim pursuit' and the decision covering every party; ids are stable, only the label may change. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who may read a pursuit record, and how privilege is kept with AI assistance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a claim against a third party interacts with an insurance recovery (insurer's rights after paying a loss); nothing recorded. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Two new groups are proposed (a data catalog and classification application; a security incident record); whether they stand alone or join an existing group is not decided. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | What crosses between the data catalog and the Shared semantic model registry, and whether one product could serve both. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Whether progress tracking may gather status from work systems at all depends on employee-monitoring law in the states involved (not listed) and Canadian provinces; no source in the RAG. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether non-production isolation is applied automatically at provisioning or by a role holder each time (contract open question 6) affects how much of the sandbox build is automated. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Mandatory cross-team change coordination is placed in the team work planning application as a cross-team view; if Management needs its own record of declared changes a separate group may be needed. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
