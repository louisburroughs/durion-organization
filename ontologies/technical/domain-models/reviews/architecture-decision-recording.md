---
id: tech:domain-model/review/architecture-decision-recording
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recording an architecture decision

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/architecture-decision-recording` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | What counts as the record of a business decision that an architecture decision is linked to (contract open question 2)? A build is proposed only if business decisions are kept in a form a check in code can resolve. | The specification outcome of business-decision-traceability (precondition 2 and when a link is 'not found'), and whether its realization is build or manual. |
| `tech-architecture-standards-1` | Whose architecture decisions does Business decision traceability link: only the Technical Team's own, or a Product Team's as well? A Product Team's Architecture and framework selection already records each choice with the business decision it implements (pt:catalog/contract/architecture-and-framework-selection guarantee 1), and no context-map row brings a Product Team's decision records into the Technical Team. | The journey's stage 3 (whether it is the recording team's own step or the Technical Team's) and the capability's reach and possibly its owner. |
| `tech-architecture-standards-1` | What happens to an architecture decision that implements no business decision, or whose business decision is not recorded: left unlinked, flagged, or returned to the recording team? Rule 10 says ADRs are linked to the business decisions they implement; guide 8 step 16 says 'linked where it implements a business decision'. | The specification's outcome for an unlinkable architecture decision (tech.undecided.adr-without-business-decision). |
| `tech-architecture-standards-1` | What counts as the record of a business decision that a link may point to: a DDR (Proposed, not mandated), a domain map's Decisions from review row, a team decision record, or any of these? | The specification's outcome for linking (precondition 2; tech.undecided.business-decision-record-not-defined). |
| `tech-architecture-standards-pass2-tech` | May an architecture decision that is recorded but not linked to a business decision (stopped at stage 3 on tech.undecided.adr-without-business-decision or tech.undecided.product-team-decision-records-route) still be passed to standards at stage 4? The edge is precedes, not requires, and Decision input to standards' precondition 1 asks only that the decision be recorded, but its input describes the decisions as 'each linked to the business decision it implements'. | The specification outcome of tech:capability/decision-input-to-standards for an unlinked decision, and whether the edge from Business decision traceability to it becomes requires. |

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
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/architecture-decision-practice-adrs | A Product Team's recorded architecture decisions, for linking at stage 3 of tech:journey/architecture-decision-recording (the same gap decision-input-to-standards and technical-risk-reporting report) |
| `tech-architecture-standards-1` | pt:subdomain/domain-modeling-context-mapping | tech:subdomain/architecture-decision-practice-adrs | A Product Team's records of business decisions (DDRs or model decision records) that an architecture decision is linked to |
| `tech-architecture-standards-1` | tech:subdomain/specification-contract-methods | tech:subdomain/architecture-decision-practice-adrs | The DDR side of the link (graph: Specification practice coach contributes 'Links from ADRs to the DDR records of the business decisions'); no row joins the two subdomains |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | tech:journey/architecture-decision-recording puts linking an architecture decision to its business decision in the Technical Team (stage 3), while pt:capability/architecture-and-framework-selection (pt-product-development) records each Product Team choice already 'with the business decision it implements' (pt:catalog/contract/architecture-and-framework-selection guarantee 1) and pt:catalog/policy/rules-classified-by-kind point 4 keeps the link in the team's own records. If the Technical Team linked a Product Team's decisions it would duplicate that work and cut across 'practices and tooling, not execution' (Technical domain map scope decision). Would change: the journey's stage 3 and the capability's reach. Not resolved; the entry links only the Technical Team's own records until decided. |
| `tech-architecture-standards-1` | Guidelines rule 10 ('Keep architecture decisions in ADRs, linked to the business decisions they implement', Established) and guide 8 step 16 ('linked where it implements a business decision') differ on whether every ADR has a business decision. Internal to the guidelines, not cross-team; would change the specification's outcome for an unlinkable decision. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Governance-report-handling records must sit in a part of the hiring and employment application that Governance cannot see; whether one bought application can separate access this way is not checked. | ontologies/management/domain-models/domain-map.md (open questions) |
| `sourcing` | Anonymised-pattern-sharing is proposed manual so that no tool stores coaching themes; whether a privacy check by the Privacy officer is needed before sharing (contract open question 3) is unchanged by the realization. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Industry-and-analyst-relations keeps a small register of relationships that may hold personal contact details; whether it is kept in the publishing application or a contact record is not decided. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Customer-experience-design is grouped with customer success tooling, not the product design workspace, to keep it from designing the interface; the alignment with interface changes then crosses two applications. | ontologies/product-team/domain-models/domain-map.md (open questions) |
| `tech-architecture-standards-1` | Size and frequency of the Reference architect's sampled review of links. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What follows when the sampled review finds a link wrong (withdraw, correct, tell the recording team). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Where ADR practice sits (Architecture decision practice (ADRs) or Specification & contract methods); the contributing role here comes from the second. Needs agreement from tech-knowledge-engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which Product Team capability records ADRs at stage 2 (model-decision-record or architecture-and-framework-selection). Needs agreement from pt-product-development and pt-product-ontology. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No catalog rule states for Architecture & Standards what tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies states for Knowledge Engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Retention of decision records and their links (Records management & retention, Business Support). | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect role. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | The errors vocabulary row for tech.undecided.product-team-decision-records-route lists only tech:catalog/contract/decision-input-to-standards as raising it; tech:catalog/contract/business-decision-traceability raises it too. | ontologies/technical/knowledge-catalog/contracts/errors.md (next consolidation) |
| `tech-architecture-standards-pass2-tech` | The graph has tech:capability/business-decision-traceability governed_by pt:policy/rules-classified-by-kind, while the capability entry says that policy governs a Product Team's own records, not this capability. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
