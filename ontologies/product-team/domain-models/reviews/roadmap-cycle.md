---
id: pt:domain-model/review/roadmap-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing the product roadmap

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/roadmap-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-customer-experience-pass2-pt`, `pt-finance-1`, `pt-product-evolution-1`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | How are customers told what became of their feedback: through Customer success & accounts and Customer support only, or directly from Customer feedback & discovery (which would need an external-party row)? | The outcome of the scenario 'Customers are told what became of their feedback once the roadmap is agreed' for non-account customers, and possibly the roles and capabilities of Agreeing the product roadmap, stage 9, and Turning customer feedback into roadmap needs, stage 4. |
| `pt-customer-experience-pass2-pt` | Is the body of feedback a condition of a reply to a customer (Feedback loop closure precondition 2)? If so, a requires edge from pt:capability/feedback-loop-closure to pt:capability/feedback-collection-and-consolidation is missing from the graph and from the contract's Related capabilities. | The outcome of the Feedback loop closure specification for feedback not in the body of feedback, and the journey's dependency between stage 2 and stage 9. |
| `pt-finance-1` | Is committing the R&D fund to named R&D work a consensus decision of its own, or settled when the team agrees the split of the profit share? The graph's mode reason says 'consensus trade-off'; no domain-map sentence says so and pt:journey/profit-funded-marketing-and-r-d has no consensus stage. | A specification's outcome (r-d-fund-allocation scenarios 1 and 3) and possibly a consensus stage in pt:journey/profit-funded-marketing-and-r-d. |
| `pt-finance-1` | Is an innovation trial funded from the R&D share or from the operating budget (gap on stage 2 of pt:journey/local-innovation-sharing)? | A journey's stages: whether R&D fund allocation or Operating budget planning sits in stage 2 of pt:journey/local-innovation-sharing. |
| `pt-product-evolution-1` | How is the intended result of a roadmap item expressed, and is it stated in the roadmap item that Roadmap item handoff hands on (gap on stage 1 of pt:journey/improvement-outcome-review)? | The outcome of the improvement-outcome-review specification (what a conclusion is compared against; today scenario 1 only says it 'has been stated') and the content of a roadmap item in the roadmap-item-handoff specification and cross-domain contract; possibly stage 1 of pt:journey/improvement-outcome-review. |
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
| `pt-customer-experience-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/customer-feedback-discovery | The roadmap outcome reported back to customers (graph: Feedback loop closure, 'source of the roadmap outcome reported back to customers') |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | external party: customers | Replies telling customers who are not account customers what became of their feedback |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/new-product-ontology-proposals | A stated need that lies beyond the product's existing scope |
| `pt-finance-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/profit-participation-allocation | The named R&D work the fund is to be committed to (the Roadmap steward is named at stage 2 of pt:journey/profit-funded-marketing-and-r-d; the row 'R&D fund' runs the other way). |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The proposed commitment of the R&D fund for the team's consensus, and the decision back (same gap as Profit share allocation's). |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/local-innovation | R&D fund for an innovation trial (pt:journey/local-innovation-sharing stage 2; pt:journey/profit-funded-marketing-and-r-d stage 2 uses Local innovation trials); no row connects the two. |
| `pt-product-evolution-1` | pt:subdomain/devops | pt:subdomain/product-roadmap-improvement | Notice that a roadmap improvement has been released to customers (graph relation of improvement-outcome-review: 'notice of when the release was deployed') |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether any rule governs telling customers, by message, what became of the feedback they gave (consent to be contacted, opting out) | US federal and the states where customers are (not listed); then Canada, federal and provincial | communications and privacy statutes and regulator guidance; Business Support's published privacy requirements |
| `pt-customer-experience-1` | Whether a stated need or a reply may hold a customer contact's personal data, and for how long | US federal and states (not listed); Canada, federal and provincial | privacy statutes; Business Support's published privacy requirements and retention schedule |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Whether reporting back to customers sits in Customer feedback & discovery (capability is a proposal; domain map wording does not mention it). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What a stated need must contain; whether the Roadmap steward's intake is a check or a receipt; what follows a disagreement between the two stewards. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What a reply may say about timing, about feedback the round did not consider, and what follows for customers who have left or asked not to be contacted. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How a stated need is revised or withdrawn, and how long stated needs and replies are kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | In Customer need synthesis, Feedback loop closure, Improvement outcome review and Roadmap item handoff the accountable role is also the only approver of its own drafts; no source says whether separation is intended. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | Whether customers are told anything while a roadmap round ends without consensus; Feedback loop closure promises nothing about timing and no scenario covers a round without consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | Competency questions were appended after another agent's block (concurrent append); the pt-roadmap block sits before the production-environment-establishment block, not at the very end. | ontologies/product-team/domain-models/reviews/roadmap-cycle.md |
| `pt-finance-1` | Whether unspent R&D funds carry over to a later period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether a commitment may exceed the agreed R&D portion, or be combined with operating budget for the same work. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What 'named R&D work' is (roadmap item, innovation trial or other) and who names it. Needs agreement from pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | How a committed R&D fund is changed or withdrawn, for example when the roadmap drops the work. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | What the Team finance steward's 'budget fit of the committed R&D fund' contribution is, and whether it is a check with a result. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Edge outside this journey: r-d-fund-allocation requires profit-share-allocation (precondition 1 rests on the agreed R&D portion); to be reported when pt:journey/profit-funded-marketing-and-r-d is run. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Glossary: 'R&D portion' is used in the 'Split' entry without a row of its own; proposed above. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Which evidence (usage, feedback, support signals) must be present before an outcome conclusion is drafted, and how long after release. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the context-map row 'feedback & needs' carries customer feedback on a released change, or only stated needs. Needs agreement from pt-customer-experience. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether an outcome judgement informs product health (row 'product health' to Product succession & continuity); the graph does not relate the capability to it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the team agrees an outcome judgement by consensus, or only the roadmap change it leads to (pt:journey/improvement-outcome-review stage 5 uses Team decision record). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What becomes of roadmap items already handed on, and of work planned from them, when the team agrees a new order. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What follows when a drafted roadmap item cannot be made to say what the team meant; whether it returns to the team's consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a scope question found while defining an item goes to Scope change initiation and the item is held meanwhile. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Journeys pt:journey/product-scope-change (stage 6) and pt:journey/compliant-path-redesign (stage 5) use Roadmap item handoff to 'update the roadmap'; updating the roadmap is not in the capability's description and the roadmap changes only by consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether anything flows back from Project management on the 'roadmap items' row, and whether items are pushed or read. Needs agreement from pt-management. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether post-release usage insights or customer feedback on a change can identify a customer or a person; personal-data flags assume not. Not reviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Roadmap steward role (candidate). | ontologies/management/domain-models/domain-map.md |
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
