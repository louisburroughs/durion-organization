---
id: mgmt:domain-model/review/corporate-communication-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing a corporate communication

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/corporate-communication-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`, `mgmt-strategy-governance-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Is a briefing to industry analysts or an industry group a corporate communication that a role holder approves at stage 3 (Corporate communications) and releases at stage 4 of mgmt:journey/corporate-communication-release, or is passing the disclosure gate and being given by a person enough? If approval is needed, whose? | The specification's outcome for industry-and-analyst-relations (a scenario on approval), and the journey's stages for an industry briefing (whether it passes through stages 3 and 4) |
| `mgmt-strategy-governance-1` | Do 'industry analysts' include financial or securities analysts who follow companies for investors, or do those relationships sit in Existing investor relations (Finance & Investor Relations)? | Where part of the capability sits (Strategy or Existing investor relations), and so its owner |
| `mgmt-strategy-governance-pass2-mgmt` | At stage 4 ('Release and record') of mgmt:journey/corporate-communication-release, the only stage role is mgmt:role/brand-communications-steward, but for an industry briefing only the CEO and the CTO may call publish-briefing and withdraw-briefing (tools/operations/industry-and-analyst-relations.yaml), and the CTO is a role at no stage. Who releases and records an industry briefing: should the stage roles name the CEO and the CTO for a briefing, or should the steward be allowed to release one a person has given? | The journey's stage 4 roles, and the callers and outcome of publish-briefing and withdraw-briefing |
| `mgmt-strategy-governance-pass2-mgmt` | With no outward context-map row to industry analysts & associations, publish-briefing always stops at mgmt.undecided.analyst-briefing-link-not-agreed, so no briefing can be given as the files stand. Is an outward external-party row (through an anti-corruption layer) to be added so a briefing that passes the gate can be given? | The specification outcome of 'A briefing that has passed the disclosure gate is given to analysts by a person' (today unreachable under the contract) |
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
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | external party: industry analysts & associations | Briefings given in the corporation's name (the only row runs into the team: market intelligence) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | external party: trade and industry groups | The corporation's participation (membership, representation, contributions); the context map names 'Industry analysts & associations' only as a source of market intelligence |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether any rule limits what a company, private or not, may tell analysts selectively (for example rules on selective disclosure), and whether it reaches industry analysts as well as securities analysts | US federal securities law and the states involved; Canada (provincial securities law) | Securities regulator guidance (SEC; Canadian Securities Administrators) |
| `mgmt-strategy-governance-1` | What competition law limits on information exchanged among competitors in a trade or industry group | US federal antitrust law; Canada federal competition law | Competition regulator guidance (FTC/DOJ; Competition Bureau Canada) |
| `mgmt-strategy-governance-1` | Whether membership dues or payments to analysts or industry groups have tax or reporting consequences for a Delaware corporation | US federal and Delaware; Canada | Tax authority guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who decides to join or leave a trade or industry group, whether its cost falls under the limit for outside buying (limits not yet defined), and who represents the corporation in it | ontologies/management/domain-models/domain-map.md (open questions, Governance) |
| `mgmt-strategy-governance-1` | Who briefs on which topic beyond the graph's candidate split (CEO accountable, CTO technical briefings); a role question | ontologies/management/domain-models/domain-map.md (open questions, roles) |
| `mgmt-strategy-governance-1` | Boundary with Market intelligence gathering (its open question 6). Proposed: this capability holds the relationship and records what analysts give; Market intelligence gathering collects and interprets it | ontologies/management/domain-models/domain-map.md (open questions, Strategy) |
| `mgmt-strategy-governance-1` | The capability is part_of Strategy in the graph while the journey's home and its outward briefings sit with Brand & corporate communications; both are in the Strategy & Governance shared kernel, so no cross-domain link is affected | ontologies/management/domain-models/domain-map.md (open questions, Strategy & Governance) |
| `mgmt-strategy-governance-1` | Correcting or withdrawing a briefing already given; what the relationship record holds and how long it is kept | ontologies/management/domain-models/domain-map.md (open questions, Brand & corporate communications) |
| `mgmt-strategy-governance-1` | Licence terms of analyst and association material (shared with Market intelligence gathering, open question 8) | ontologies/management/domain-models/domain-map.md (open questions, Strategy) |
| `mgmt-strategy-governance-pass2-mgmt` | The stage 2 contracts (disclosure-policy, outbound-disclosure-compliance-check) name the sources of material as Brand & corporate communications, Existing and New investor relations and 'others' but not Strategy or industry briefings, so the industry-and-analyst-relations requires edges have no matching input on the gate's side; a wording alignment in both contracts (needs agreement from mgmt-risk-compliance for the Compliance half) | ontologies/management/domain-models/domain-map.md (open questions, Governance) |
| `mgmt-strategy-governance-pass2-mgmt` | mgmt.undecided.material-left-without-passing-gate is not in the industry-and-analyst-relations contract or tool design, though a briefing is material that leaves the company; add it to the contract's error behaviour and publish-briefing | ontologies/management/knowledge-catalog/contracts/industry-and-analyst-relations.md (open questions) |
| `mgmt-strategy-governance-pass2-mgmt` | No event is emitted when a briefing is given, so neither the disclosure gate nor Corporate communications learns that one was given; whether an event is needed inside the Strategy & Governance shared kernel | ontologies/management/tools/operations/industry-and-analyst-relations.yaml (open_questions) |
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
