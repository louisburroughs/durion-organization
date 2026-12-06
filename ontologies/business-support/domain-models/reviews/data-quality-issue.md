---
id: bss:domain-model/review/data-quality-issue
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving a business data quality problem

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/data-quality-issue` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `bss-data-management-security-pass2-bss`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Can a data quality expectation approved in Data governance & stewardship bind a Product Team (the graph's mode reason says expectations 'bind the data's owners'), when CLAUDE.md lists only Management-approved standards, Business Support's security and privacy policies and legal and financial obligations as constraints a team must accept? Or are expectations agreed with the owner, or published as advice? | A specification's outcome (scenario 1 would say the expectation binds the owner; a new scenario on an owner who does not meet it) and possibly the capability's mode reason |
| `bss-data-management-security-1` | What follows when the data's owner does not fix a quality problem at source: nothing (the problem stays open and is reported back), facilitation, or escalation? | A journey's stages (a stage after stage 4) and a specification's outcome |
| `bss-data-management-security-1` | Where is a quality problem in corporate business data held by Management Team subdomains (finance, people) fixed? The stage 4 gap says no capability there names it. | A journey's stages (stage 4 has no Management Team capability) and possibly a capability's owner |
| `bss-data-management-security-pass2-bss` | Is the problem report found while preparing data (pt:capability/analytics-data-preparation output 'A data quality problem found') personal data? The Product Team contract says no; the Business Support tool design (propose-quality-assessment, check-data-quality) marks the same report as personal data. | A specification's outcome (which side may hold or pass the evidence, and the personal-data flags of the hand-over at stage 1) |
| `bss-data-management-security-pass2-bss` | Does pt:capability/catalog-error-correction take Data governance & stewardship's approved assessment as an input at stage 4? Its contract lists only the Catalog steward in other journeys as the source of 'That the entry is wrong, and the evidence'. | A journey's stages (whether stage 3's output is received at stage 4) and a specification's outcome of Catalog error correction |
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
| `bss-data-management-security-1` | pt:subdomain/business-analytics | bss:subdomain/data-governance-stewardship | A data quality problem found while preparing data (stage 1); already reported by pt-go-to-market-1 |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | Product Team subdomains holding the data (open: pt:subdomain/catalog-stewardship-change-control, Product Development) | The approved assessment of a quality problem, put to the data's owner to fix at source (stage 3 to 4) |
| `bss-data-management-security-1` | Product Team subdomains holding the data (open) | bss:subdomain/data-governance-stewardship | The owner's report that the problem is fixed at source (stage 4 to 5) |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | open (users of the data) | Notice to users of the data that a problem existed and has been fixed (stage 5) |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | Management Team subdomains holding corporate business data (finance, people) | A quality problem in corporate business data, for fixing at source (stage 4 gap) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law requires a business to keep business or customer data accurate, or to tell anyone when data it holds was inaccurate | US federal and the states involved (not listed); Canada (federal) | Regulator guidance on data accuracy (for example the Office of the Privacy Commissioner of Canada on the accuracy principle; US state privacy regulators) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Graph mode reason of bss:capability/data-quality-management ('a role approves expectations that bind the data's owners') against the context-map design rule in CLAUDE.md that the only constraints a Product Team must accept as they are are Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations. Would change a specification's outcome; raised for the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Who the users of the data are and how they are told at stage 5 (from the data catalog, by the owner, or by Data governance & stewardship). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What a quality expectation consists of and what starts one; no threshold recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How a problem that looks like a security breach leaves this journey for Security operations & incident response. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether evidence of a quality problem holds personal data (treated as personal data on a cautious reading in the tool design); review with Privacy & data protection. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Context-map rows for the quality problem in, the assessment out, the fix report back and the notice to users (Product Teams, Technical Team, Management Team). | ontologies/business-support/domain-models/context-map.md |
| `bss-data-management-security-pass2-bss` | pt:role/business-analyst is a stage 1 role of bss:journey/data-quality-issue but a caller of no operation in operations/data-quality-management.yaml (the report arrives as an input from 'open'). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | No typed edge from bss:capability/data-quality-management to bss:capability/data-loss-recovery-support, although the contract (guarantee 5) and the journey's hands_to describe the hand-on to non-breach data loss. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-pass2-bss` | The competency-question section for this journey was inserted after the 'Handling a complaint about a Management Team member' section; another agent's section ('Reviewing engagement and retention') had been appended concurrently and now follows it, so this section is not the last in the file. No text was lost. | ontologies/business-support/domain-models/competency-questions.md |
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
