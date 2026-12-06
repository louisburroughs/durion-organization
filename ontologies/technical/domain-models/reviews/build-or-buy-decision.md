---
id: tech:domain-model/review/build-or-buy-decision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Deciding to build or buy a technical component

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/build-or-buy-decision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `bss-legal-pass2-bss`, `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Are Business Support's licence clearance record (licence advice) and the Technical Team's licence clearance record keeping (the approved assessment behind a recommended component) one record or two, and which is authoritative for a component the Technical Team recommends? | The stages of tech:journey/build-or-buy-decision (stage 5 holds both) and bss:journey/open-source-licence-clearance (stage 3), and possibly a capability's owner if the two are merged. |
| `bss-legal-1` | Does the licence clearance record hold the team's decision on the component, as the outcome of bss:journey/open-source-licence-clearance says ('the team's decision is evidenced'), or only the advice, as the graph description says? | The outcome of bss:catalog/specification/licence-clearance-recording (scenario 'Licence advice is recorded as a clearance when it is received'). |
| `bss-legal-pass2-bss` | Licence clearance recording is 'logged automatically as it is received' (graph mode_reason; contract reports open-source licence advice triggers it), which happens at stage 2, but tech:journey/build-or-buy-decision places it at stage 5, after the purchase at stage 4. Should the recording stay at stage 5 or move to stage 2 beside the advice? | The stages of tech:journey/build-or-buy-decision (licence clearance recording moves from stage 5 to stage 2, or its mode changes from triggered-on-receipt). |
| `sourcing` | Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative? | A capability's owner and a specification outcome: one record would merge the two realizations (desk versus component sourcing record) and remove one capability's own record. |
| `tech-architecture-standards-1` | Are the Technical Team's licence record (Licence clearance record keeping) and Business Support's licence clearance record one record or two, and which is authoritative? | Journey stages: stage 5 of tech:journey/build-or-buy-decision and stage 3 of bss:journey/open-source-licence-clearance hold two capabilities; merging would remove one and could change the capability's owner (Sourcing analyst or IP recorder). |
| `tech-architecture-standards-1` | Must a licence record exist before a sourced component is taken into the maintained reusable set? | A specification's outcome: Component intake would gain a scenario refusing a candidate without a licence record, and the edge would become requires instead of precedes. |
| `tech-architecture-standards-1` | What does bss:journey/open-source-licence-clearance use Component intake for in stage 1, 'Request for licence advice'? | Journey stages: if intake is not a request for advice, it leaves that stage. |
| `tech-architecture-standards-pass2-tech` | For a bought component, must the purchase or contract of stage 4 (mgmt:capability/vendor-sourcing-and-selection, bss:capability/contract-drafting) be complete before the component is taken into the reusable set at stage 6? No edge, precondition or scenario joins stage 4 to intake today. | A specification outcome: tech:catalog/specification/component-intake would gain a scenario refusing a bought candidate that is not yet contracted, and a precedes edge would become requires. |
| `tech-architecture-standards-pass2-tech` | May an intake check still be accepted when the build-or-buy outcome it follows has been withdrawn, and does a withdrawal reach a component already taken in? withdraw-build-or-buy-outcome withdraws no component from the set and its output is to: open. | A specification outcome: component-intake would gain a scenario on a withdrawn outcome, and intake would need the outcome as an input it does not take today. |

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
| `bss-legal-1` | bss:subdomain/intellectual-property-support | tech:subdomain/component-sourcing-build-or-buy | A licence clearance record shown to the Sourcing analyst (tech:journey/build-or-buy-decision stage 5). |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | tech:subdomain/reusable-frameworks-components | A licence clearance record for a shared component (graph relates_to; bss:journey/open-source-licence-clearance stage 4). |
| `bss-legal-1` | bss:subdomain/intellectual-property-support | pt:subdomain/product-engineering | A licence clearance record shown to the Product Team that asked (graph relates_to). |
| `bss-legal-1` | bss:subdomain/records-management-retention | bss:subdomain/intellectual-property-support | The retention period for clearance records and notices of a legal hold. |
| `tech-architecture-standards-1` | bss:subdomain/intellectual-property-support | tech:subdomain/component-sourcing-build-or-buy | Licence advice cited in the licence record |
| `tech-architecture-standards-1` | bss:subdomain/records-management-retention | tech:subdomain/component-sourcing-build-or-buy | Retention and legal-hold rules for licence records |
| `tech-architecture-standards-1` | bss:subdomain/intellectual-property-support | tech:subdomain/reusable-frameworks-components | Whatever bss:journey/open-source-licence-clearance stage 1 asks of Component intake |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Whether any law requires Durion to keep evidence of how a third-party or open-source component's licence was cleared, and for how long. | US federal; US states involved (not listed); Delaware for the entity; then Canada federal and provinces | Statute or regulator guidance on record keeping; Copyright Office guidance on licences |
| `bss-legal-1` | Whether a record of legal advice kept in-house keeps any privilege or confidentiality it had. | US federal and the states involved (not listed); then Canada | Bar association or court-rule source on privilege of legal advice records |
| `tech-architecture-standards-1` | Whether any law requires evidence of the licence basis of a third-party or open-source component to be kept, and for how long | US federal and the states involved (not listed); Canada federal and provincial | Statute or regulator guidance on records and on copyright licensing |
| `tech-architecture-standards-1` | What duties attach to taking a third-party or open-source component into a set that products embed and distribute (licence obligations on redistribution) | US federal (copyright); Canada federal (copyright) | Copyright statute and regulator or court guidance; licence texts are evidence, not law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Overlap, not resolved: bss:capability/licence-clearance-recording (Business Support graph, 'record of licence advice given') and tech:capability/licence-clearance-record-keeping (Technical graph, 'record of the licence assessment behind each component the Technical Team recommends') both record a licence clearance; both teams' journey maps record this as a gap (ontologies/technical/domain-models/journey-map.md, build-or-buy decision stage 5; Business Support graph, bss:journey/open-source-licence-clearance stage 3). Would change journey stages and possibly a capability's owner; for the steward. |
| `tech-architecture-standards-1` | The graph relates Licence clearance record keeping to Business Support's Intellectual property support and Records management & retention, and bss:capability/licence-clearance-recording to Reusable frameworks & components; neither team's context map carries any of these links. |
| `tech-architecture-standards-1` | The Technical graph's gap (build-or-buy-decision stage 5) and Business Support's gap (open-source-licence-clearance stage 3) both name two licence-clearance records with no decision on which is authoritative; reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | Whether licence records sit in Intellectual property support: the subdomain's description names recording IP, assignments and registrations only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Who may read a clearance record besides the team that asked, and on which context-map link. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The retention period for clearance records. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens to a record when licence terms change, or new advice is given on the same component and use. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in a record where a licensor or author is one person. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether licence advice on non-software material (pt:journey/rag-source-lifecycle stage 2) is recorded here. | ontologies/product-team/domain-models/domain-map.md |
| `bss-legal-1` | What bss:journey/ip-recording stage 2 reads from a clearance record when checking the origin of a new asset. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No edge reported to tech:capability/component-intake: no source says intake reads the clearance, although the journey's outcome lists the licence basis being recorded before the component is available. | ontologies/technical/domain-models/domain-map.md |
| `bss-legal-pass2-bss` | The contract bss:catalog/contract/licence-clearance-recording reports an edge open-source-licence-advice triggers licence-clearance-recording, but no graph holds it; only the requires edge is in the Business Support graph. | ontologies/technical/domain-models/reviews/build-or-buy-decision.md |
| `bss-legal-pass2-bss` | The tool design grants read-licence-clearance to tech:role/sourcing-analyst, tech:role/component-maintainer and pt:role/product-engineer (bss:access/licence-clearance-lookup, basis cross-team-caller) while the contract promises a showing only to the team that asked and leaves other readers open; one must change once access is decided. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-pass2-bss` | The same licence advice may be held twice, as Business Support's clearance record and as the citation in the Technical Team's licence record, with no rule on which wins if they differ (part of the one-record-or-two question already with the steward). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-pass2-bss` | Whether the journey's outcome 'its licence basis recorded' is met by the Technical Team's licence record alone where no licence advice was asked for; no stage says whether advice must be asked for a bought or built component. | ontologies/technical/domain-models/domain-map.md |
| `bss-legal-pass2-bss` | The lexicon entry bss:term/licence-clearance-record lists no capabilities (capabilities: []). | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Two new groups are proposed (a data catalog and classification application; a security incident record); whether they stand alone or join an existing group is not decided. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | What crosses between the data catalog and the Shared semantic model registry, and whether one product could serve both. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Whether progress tracking may gather status from work systems at all depends on employee-monitoring law in the states involved (not listed) and Canadian provinces; no source in the RAG. | ontologies/management/domain-models/domain-map.md |
| `sourcing` | Whether non-production isolation is applied automatically at provisioning or by a role holder each time (contract open question 6) affects how much of the sandbox build is automated. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Mandatory cross-team change coordination is placed in the team work planning application as a cross-team view; if Management needs its own record of declared changes a separate group may be needed. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the intake criteria are (standards, security policies, licence, maintenance effort). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Where a declined candidate component goes next. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a licence record is kept for components not (yet) recommended: trials and packaged innovations before release. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether an earlier licence record is kept or replaced when an assessment is redone after a licence change. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether a component taken into the reusable set is thereby a recommendation in the register. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No retention period is set for licence records; how a legal hold reaches the Technical Team. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Sourcing analyst and Component maintainer roles. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Edge mismatch: the Technical graph and contract hold tech:capability/licence-clearance-record-keeping parallel_with bss:capability/licence-clearance-recording, while the Business Support contract says no edge is reported to the Technical record. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Two codes name the one undecided point on which licence record is authoritative: tech.undecided.licence-record-authority-not-decided and bss.undecided.authoritative-licence-clearance-record; no rule links them. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Business Support's read operation for the licence clearance record lists tech:role/sourcing-analyst and tech:role/component-maintainer as callers on no context-map row or cross-domain contract. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | record-build-or-buy-outcome sends the outcome to Reusable frameworks & components, but no Component intake operation takes it as an input. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | check-licence-record is described for use before intake yet blocks nothing; once the licence-before-intake question is answered, its when_to_use and the intake operations should agree. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | tech:role/innovation-disseminator is a caller of two Component intake operations with no relates_to edge to the capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | The Recommendation and adoption register's contract never mentions the licence record that the Component maintainer links each entry to, so a decision on the licence records would reach it unseen. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Nothing removes or flags a component in the reusable set whose licence turns out not to permit its use; Component advisory and withdrawal has no edge to Component intake. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
