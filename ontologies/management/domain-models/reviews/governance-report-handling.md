---
id: mgmt:domain-model/review/governance-report-handling
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a report about Governance

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/governance-report-handling` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`, `mgmt-human-resources-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | How does a report about Governance that concerns a C-level executive reach the board without passing through Governance, which keeps the board link (stage 2 gap)? Options: a new context-map row from Employment & separation to the board; through Governance's board reporting with Governance seeing only that a matter exists; or another route. | The capabilities and roles at stage 2 of mgmt:journey/governance-report-handling (whether board-reporting and the Corporate secretary stay in it), and the outcome of the scenario 'A report about a C-level executive is left to the board'. |
| `mgmt-human-resources-1` | Is a complaint about a Management Team member whose responsibilities are in Governance received in Governance (as a complaint about a Management Team member) or in Human Resources (as a report about Governance)? Already asked in ontologies/management/domain-models/reviews/management-member-complaint.md. | Which intake capability stage 1 uses (management-member-complaint-intake or governance-report-handling), and the outcome of the receipt scenario. |
| `mgmt-human-resources-1` | Who decides the outcome of a report about Governance that is not about one Management Team member below C-level (about Governance's rules, or a decision it took)? | The roles at stage 5 and the outcome of the scenario 'The findings go to whoever decides'. |
| `mgmt-human-resources-pass2-mgmt` | When a report about Governance concerns a C-level executive, does governance report handling still hand the person reporting over to Organizational well-being for protection (the report is already in Human Resources, so no domain boundary is crossed), or does protection wait for the board route? Today the only hand-over to protection is in hand-over-report-for-investigation, which refuses such a report. | The outcome of the scenario 'A report about a C-level executive is left to the board' and the scope of guarantee 4 in mgmt:catalog/contract/governance-report-handling; whether stage 3 of mgmt:journey/governance-report-handling applies to every report. |
| `mgmt-human-resources-pass2-mgmt` | Complaint investigation's guarantee 6 sends findings not about a Management Team member below C-level to corrective outcome decisions, while governance report handling says the decider for a report about Governance as a function is not defined (mgmt.undecided.governance-report-decider-not-defined). Should reports about Governance be excluded from that guarantee, or is corrective outcome decisions the decider? | The capabilities and roles at stage 5 of mgmt:journey/governance-report-handling, and the outcome of the scenario 'The findings go to whoever decides, and decide nothing themselves' (and guarantee 6 of mgmt:catalog/contract/complaint-investigation). |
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
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | external party: board of directors & advisors | A report about Governance that concerns a C-level executive, for the external investigator the board manages (journey stage 2; the board connects only to Governance and Team budget & profit-share allocation on the context map). |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | mgmt:role/chief-executive-officer and mgmt:role/chief-technology-officer (Executive decision list, Governance) | The findings on a report about a Management Team member below C-level, for the decision on the outcome (journey stage 5). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Any protection against retaliation for a person who reports a concern about the people who run a company (whistleblower protection), and whether it depends on what the concern is about. | US federal and the states involved (not listed); then Canada (federal and provincial) | Regulator or statute pages (for example www.dol.gov whistleblower pages, www.eeoc.gov on retaliation, www.nlrb.gov on concerted activity; www.canada.ca) |
| `mgmt-human-resources-1` | Any rule on how a workplace report or complaint must be received, kept and investigated, and what the person reporting and the person concerned must be told. | US federal and the states involved (not listed); then Canada | Regulator guidance (www.eeoc.gov; www.canada.ca) |
| `mgmt-human-resources-1` | Whether Delaware corporate law, the certificate of incorporation or the bylaws give the board a role in complaints about officers, and how a report may reach the board directly. | US, Delaware (entity) | Durion's corporate documents (not in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Whether this capability or complaint investigation carries the investigation of a report about Governance (both at stage 4, both described as investigating); this draft proposes complaint investigation records it. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Whether a requires edge from governance-report-handling to complaint-investigation (findings for stage 5) should be added beside the triggers edge in the other direction. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | What applies when a report questions the code of conduct or the conflict-of-interest rule themselves, which Governance sets and investigations measure conduct against. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Who receives the report inside Employment & separation and how it passes to investigation (role question). | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-human-resources-1` | What a report holds, a withdrawn report, and what the person reporting and the person concerned are told. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-1` | Existing error codes reused here (mgmt.not-permitted.c-level-complaint-investigated-in-house, mgmt.not-permitted.investigator-is-subject-of-complaint, mgmt.undecided.substitute-investigator, mgmt.not-found.investigation-findings-not-recorded, mgmt.undecided.findings-handover-to-executives-not-agreed, mgmt.not-permitted.investigation-findings-requested-outside-human-resources, mgmt.undecided.investigation-notice-to-people-concerned) should list mgmt:catalog/contract/governance-report-handling among their raisers in errors.md. | ontologies/management/knowledge-catalog/contracts/errors.md (main session) |
| `mgmt-human-resources-pass2-mgmt` | Three steps are carried twice across governance-report-handling and complaint-investigation: the investigator-independence check (check-report-route and check-investigator-independence), the hand-over of the person reporting to protection (hand-over-report-for-investigation and record-investigation-opened) and the hand-over of findings (hand-over-findings-to-decider and hand-over-findings-to-executives). Settle together with the parked question of which capability carries the investigation. | ontologies/management/domain-models/domain-map.md (open questions) |
| `mgmt-human-resources-pass2-mgmt` | complaint-investigation.yaml names Employment & separation, not governance report handling, as the source of the complaint, and no event joins the two capabilities (governance-report-handling.yaml defines no event). | ontologies/management/tools/operations/complaint-investigation.yaml (open_questions) |
| `mgmt-human-resources-pass2-mgmt` | Stage 2 of the journey lists the Corporate secretary and Board reporting, both in Governance, while guarantee 1 keeps the report out of Governance; to be revisited once the route to the board is decided. | ontologies/management/domain-models/journey-map.md via graph.yaml (mgmt:journey/governance-report-handling stage 2) |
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
