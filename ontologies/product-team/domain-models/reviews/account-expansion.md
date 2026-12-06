---
id: pt:domain-model/review/account-expansion
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Expanding an existing customer account

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/account-expansion` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-customer-experience-pass2-pt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | What does a customer's acceptance of its setup require, and what follows when the customer does not accept? | The specification of pt:capability/customer-onboarding (a scenario for acceptance and for non-acceptance) and stage 6 of pt:journey/customer-onboarding |
| `pt-customer-experience-1` | Does every expansion pass through stage 5 of pt:journey/account-expansion, or only one that calls for additional setup, and does the Customer success partner or the Onboarding specialist decide that it does? The domain-map decision on customer-specific setup is worded for a new customer. | The stages of pt:journey/account-expansion and the outcome of the customer-onboarding specification |
| `pt-customer-experience-1` | When does onboarding end and the relationship pass to Customer success & accounts (and what does that mean for an existing customer, whose relationship never left it)? | The specification of pt:capability/customer-onboarding and stage 8 of pt:journey/customer-onboarding |
| `pt-customer-experience-1` | In stage 5 of pt:journey/account-expansion, does training follow the customer's acceptance of the additional setup, as in pt:journey/customer-onboarding (stages 6 and 7), or run alongside it? | The stages of pt:journey/account-expansion (one stage or two) and the edge between Customer onboarding and Customer training delivery |
| `pt-customer-experience-pass2-pt` | When the customer does not accept the additional setup of an expanded account at stage 5, what becomes of the subscription already changed at stage 4? The journey outcome offers 'or the opportunity is closed', but Account expansion closes an opportunity only before it is brought to be agreed (guarantee 5) and Subscription order handling names no reversal. | The outcome and stages of pt:journey/account-expansion (whether stage 5 can end the journey without the expansion standing) and the specification outcome of pt:capability/subscription-order-handling or pt:capability/account-expansion (a scenario for an expansion whose setup is not accepted) |
| `sourcing` | What counts as the record of a business decision that an architecture decision is linked to (contract open question 2)? A build is proposed only if business decisions are kept in a form a check in code can resolve. | The specification outcome of business-decision-traceability (precondition 2 and when a link is 'not found'), and whether its realization is build or manual. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `mgmt:capability/complaint-intake`, `mgmt:capability/governance-report-handling` | None |
| None | None | `bss:capability/anonymised-pattern-sharing` | None |
| None | None | `pt:capability/customer-experience-design`, `pt:capability/customer-onboarding`, `pt:capability/sales-channel-selection`, `pt:capability/customer-account-reviews` | None |
| None | None | `pt:capability/product-design-system-upkeep` | None |
| None | None | `bss:capability/data-quality-management` | None |
| None | None | `pt:capability/customer-training-delivery`, `pt:capability/support-demand-planning`, `pt:capability/support-service-design` | None |
| None | None | `pt:capability/customer-integration-building` | None |
| None | None | `mgmt:capability/industry-and-analyst-relations`, `tech:capability/capacity-planning-practice` | None |
| None | None | `mgmt:capability/code-of-conduct-application` | None |
| None | None | `tech:capability/business-decision-traceability` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `mgmt:capability/complaint-intake` | buy | employee-relations case management | Recording and routing a complaint is case intake that bought employee-relations case handling offers, and Complaint investigation is already proposed as buy in the same application. A person drives every session, so no unattended agent is needed. | A person receives every complaint; an AI agent only helps record it and check its route in a session that person drives (guarantee 1)<br>No complaint about a Management Team member and no report about Governance is recorded here (guarantees 5 and 6)<br>Intake records no outcome and investigates nothing (guarantee 7) |
| `bss:capability/anonymised-pattern-sharing` | manual | coaching practice | Team coaching is proposed as manual, and any tool that stored themes would sit on the wrong side of the confidentiality wall. The coach strips, judges and shares by hand; AI help with wording needs no stored record. | A shared pattern names no person and holds nothing said in coaching (guarantee 1)<br>The re-identification judgement stays with the coach; AI works only on what is already stripped (guarantees 2 and 3)<br>Only patterns cross the confidentiality wall, whoever asks (guarantee 5) |
| `pt:capability/customer-experience-design` | buy | customer success planning | A drafted design and improvement plan agreed by consensus is document work that the customer success tooling already proposed can hold. It never touches the interface, so it stays out of the product design workspace. | A design is recorded as agreed only on the team's consensus (guarantee 2)<br>It never designs or changes the product's interface or design system (guarantee 5)<br>No AI agent records agreement or an alignment with no person present (guarantee 6) |
| `pt:capability/product-design-system-upkeep` | buy | product design tooling | User experience design and accessibility design are proposed as buy in the product design workspace, and a design system is kept in that kind of design tool. Consistency checks are a feature of such tools. | A change is current only once the Product designer has approved it; AI approves none (guarantee 1)<br>Nobody outside the team changes or approves a change to the product's design system (guarantee 3)<br>It claims no accessibility or legal conformance (guarantee 5) |
| `bss:capability/data-quality-management` | buy | data governance and quality | Data catalog maintenance is proposed as buy, and quality expectations and rule checks are a common feature of bought data catalog and quality tools. The data is fixed at source by its owner, outside the tool. | No expectation, assessment or follow-up stands or is sent until the Data steward approves it (guarantee 1)<br>Checks run only against an approved expectation, and the data is not changed here (guarantees 2 and 3)<br>No owner is guessed when none is recorded (guarantee 4) |
| `pt:capability/customer-onboarding` | buy | customer onboarding tracking | Onboarding plans and setup tracking are a common feature of bought customer success tools, and New account handover sits in the same application. The environment, migration and integrations stay with DevOps and Product engineering. | Nothing is put to the customer for acceptance until every part is handed back (guarantee 3)<br>Onboarding agrees no terms and changes no subscription (guarantee 4)<br>It grants no access to the customer's environment (guarantee 6) |
| `pt:capability/customer-training-delivery` | buy | customer education content | Course material sits beside help content, which is proposed as buy in the customer support desk. Training itself is delivered by a person. | Training teaches only meaning from the approved catalog (guarantee 1)<br>Unapproved course material is never used to train customers (guarantee 2)<br>Training is delivered by a person (guarantee 4) |
| `pt:capability/support-demand-planning` | buy | support workforce forecasting | Volume forecasting and comparison with actuals are a common feature of bought support desks, and Support performance measurement is proposed as buy there. The forecast is recorded unattended and reviewed afterwards. | The forecast is recorded unattended and the effort estimate is reviewed afterwards, not before (guarantees 1 and 2)<br>The effort needed is never a member's commitment or the team's decision (guarantee 4)<br>No comparison is recorded for a period with no support requests (guarantee 3) |
| `pt:capability/support-service-design` | buy | support desk configuration | Channels, hours, priorities and escalation procedures are configuration of the support desk already proposed as buy for Support request handling. The design takes effect only on the team's consensus. | A design takes effect only once the team has agreed it by consensus (guarantees 2 and 3)<br>Nothing is bought here; a tool the design names goes to Purchasing & outside services (guarantee 4)<br>Product incidents are escalated to SRE as reported incidents (guarantee 5) |
| `pt:capability/customer-integration-building` | buy | software development tooling | Building an integration is code work in the product's repository and pipeline, which Feature implementation already proposes to buy. Durion writes the integration; the tooling is bought. | Nothing is handed back before the Product engineer approves it (guarantee 2)<br>No environment, migration, production deployment or customer acceptance happens here (guarantee 4)<br>It grants no access to the customer's environment (guarantee 5) |
| `mgmt:capability/industry-and-analyst-relations` | manual | external relations | The capability is human-only and its volume is small; a person holds the relationships and gives the briefings. What is recorded is a short register of relationships and briefings given or withheld, kept where corporate communications are published. | No briefing that has not passed the disclosure gate leaves the company (guarantee 1)<br>No internal plan or the portfolio model reaches analysts directly (guarantee 2)<br>Every briefing is recorded as given or withheld with reasons (guarantee 4) |
| `mgmt:capability/code-of-conduct-application` | manual | team conduct record | The capability is human-only and, like Decision conflict handling, is applied by people in the team's own work. Only the concern and its referral are recorded in the team register. | The concern is measured against Governance's code; the team applies none of its own (guarantee 1)<br>A complaint about a Management Team member goes to Governance and is not investigated or decided by the team (guarantees 2 and 3)<br>No AI agent judges a concern or refers a complaint (guarantee 5) |
| `tech:capability/business-decision-traceability` | build | decision record link checking | Resolving a link from an architecture decision record to a business decision record is a check in code over Durion's own records, like the ontology consistency checks Durion builds. No bought tool links the two kinds of record in Durion's terms. | Links are made without waiting for a person, and the sampled review happens afterwards, not as a step a link waits on (guarantee 4)<br>No link is kept to a business decision that cannot be found (guarantee 3)<br>A link changes, approves or rejects neither decision, and a missing DDR is never a fault (guarantees 2 and 5) |
| `pt:capability/sales-channel-selection` | buy | sales planning | A channel proposal and the team's agreement are records the customer sales tooling already proposed can hold. The choice is the team's, by consensus. | Channels stand only once the team has reached consensus (guarantees 2 and 3)<br>AI findings and options enter only as the Account executive chooses them (guarantee 4)<br>No sales-partner channel is proposed while sales partners are out of scope (guarantee 5) |
| `pt:capability/customer-account-reviews` | buy | customer success management | Account health monitoring and renewal management are proposed as buy in the same application, and review records are a common feature of customer success tools. The review is a conversation a person holds. | An outcome is recorded only on what was said in the review (guarantee 1)<br>The at-risk flag alone is never recorded as the cause (guarantee 3)<br>A review agrees no terms and changes no subscription (guarantee 4) |
| `mgmt:capability/governance-report-handling` | buy | employee-relations case management | Recording a report is case intake like Complaint intake and Complaint investigation in the same application. Its records need access that excludes Governance. | The report is recorded in Employment & separation and is not visible to Governance (guarantee 1)<br>Nothing about the individuals leaves Human Resources except the findings for the decision (guarantee 6)<br>A person receives and routes the report; AI only helps prepare the record (guarantee 7) |
| `tech:capability/capacity-planning-practice` | buy | practice publishing | Reliability practice guidance and observability pattern design are proposed as buy in the publishing application, and a capacity planning practice is published the same way. The tooling it offers is the Product Team's to run. | A practice is offered only once the Reliability practice engineer has approved it (guarantee 1)<br>An offered practice binds no team; only an approved standard binds (guarantee 5)<br>A practice changes no team's budget (guarantee 6) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/customer-onboarding-education | That a customer's subscription was changed on expanded terms that call for additional setup (pt:journey/account-expansion, stage 4 to stage 5) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-onboarding-education | The new account or the expanded agreed terms the setup is for (already raised by New account handover as pt.undecided.handover-to-onboarding-not-agreed) |
| `pt-customer-experience-1` | pt:subdomain/customer-onboarding-education | external party: customers | The setup put for acceptance, and training delivered to the customer's users |
| `pt-customer-experience-1` | external party: customers | pt:subdomain/customer-onboarding-education | What the customer needs set up, its data to migrate, its acceptance answer and who attends training |
| `pt-customer-experience-1` | pt:subdomain/marketing | pt:subdomain/customer-onboarding-education | A request for training before a launch or major release (pt:journey/release-education-readiness, stage 2) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether customer training and setup material given to customers' users must meet a digital accessibility standard, and which | US federal and the US states involved (not listed); then Canada, federal and provincial | regulator guidance on digital accessibility (for example ADA.gov, on the allow-list) and Canadian federal and provincial accessibility regulators |
| `pt-customer-experience-1` | What privacy rules govern a customer's data, including personal data, passed from the customer for migration into its environment | US federal and the customers' US states (not listed); then Canada, federal and provincial | privacy regulator guidance; Business Support's published privacy requirements |
| `pt-customer-experience-1` | Whether and how long a record of the customer's users who attended training may be kept | US federal and the US states involved (not listed); then Canada, federal and provincial | privacy regulator guidance; the retention schedule from Records management & retention |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | How the agreed terms (new account or expanded subscription) reach Customer onboarding & education: no context-map row from Sales & customer contracts or Pricing & subscriptions; through Customer success & accounts (shared kernel) is possible but not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Which side owns what the rows 'Customer onboarding & education / DevOps' and '/ Product engineering' carry; the two new cross-domain contracts take the From side, as existing contracts do (customer-environment-and-data-migration contract, open question 6). Needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The context map's section 2 names no between-domains pattern for Customer Experience and Product Development; the two new contracts treat the rows as agreed messages. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the context-map rows to DevOps and Product engineering, worded for 'a new customer's setup', also carry the additional setup of an expanded account. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How a customer's data reaches DevOps for migration and which classification and privacy rules govern it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether an integration is approved in Product engineering before it is handed back, and by which role; Customer integration building has no catalog contract. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Who grants a customer's users access to its environment (Identity & access management or the Product Team alone). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Who checks the accessibility of customer training, and against what. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether, where and how long the customer's users who attend training are recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How training reaches customers; no context-map row from Customer onboarding & education to Customers. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether course material handed to customers publishes catalog content outside the team (guidelines rule 15) and whether it passes Governance's disclosure gate. Needs agreement from mgmt-strategy-governance on the gate. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether training must be covered by the customer's plan or contract. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Boundary with Help content currency for revising training (help-content-currency contract, open question 9). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Customer success partner and Support specialist are named at stage 3 of pt:journey/at-risk-account-recovery beside Customer training delivery with no graph edge to it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | A new policy entry was written from the domain map's Decisions from review row on customer-specific setup (pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education); the steward may confirm it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | pt:capability/customer-onboarding and pt:capability/customer-training-delivery are joined by parallel_with, but the training contract's precondition 1 (a stated training need) rests on the onboarding contract's guarantee 5 for this journey, so the graph hides a dependency the contracts state (a triggers or requires edge). Typed-edge correction only; the order question itself is already with the steward. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | No sending-side contract has an output for 'that the subscription was changed on expanded terms and what the expansion calls for': Account expansion's outputs end at Sales & customer contracts, Subscription order handling sends the changed subscription only to Customer success & accounts (no row), and record-onboarding-plan has no event; the onboarding contract's input has no matching output. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | The training need: the onboarding tool design (record-onboarding-plan) sends it to pt:role/education-content-author, while the training contract names the Onboarding specialist as its source; no event is written for it inside the subdomain. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | Contributing role edges to the two capabilities are worded for a new customer ('Delivery of training to newly onboarded customers', 'Handover of newly signed customers') and say nothing of an expansion. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | Training beyond a customer's agreed terms has no error code (training contract open question 5); onboarding has pt.not-permitted.onboarding-agrees-no-terms for setup but training has no counterpart. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-pass2-pt` | Concurrent appends: the four pt-expansion questions were appended at the end of the file as it stood when re-read; another agent's block (pt-designsystem) landed between the kaizen block and this one, so this block is not the last in the file. No existing text was edited. | ontologies/product-team/domain-models/competency-questions.md |
| `sourcing` | Governance-report-handling records must sit in a part of the hiring and employment application that Governance cannot see; whether one bought application can separate access this way is not checked. | ontologies/management/domain-models/domain-map.md (open questions) |
| `sourcing` | Anonymised-pattern-sharing is proposed manual so that no tool stores coaching themes; whether a privacy check by the Privacy officer is needed before sharing (contract open question 3) is unchanged by the realization. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Industry-and-analyst-relations keeps a small register of relationships that may hold personal contact details; whether it is kept in the publishing application or a contact record is not decided. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Customer-experience-design is grouped with customer success tooling, not the product design workspace, to keep it from designing the interface; the alignment with interface changes then crosses two applications. | ontologies/product-team/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
