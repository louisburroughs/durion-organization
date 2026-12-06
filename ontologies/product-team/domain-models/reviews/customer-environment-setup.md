---
id: pt:domain-model/review/customer-environment-setup
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Preparing a new customer's environment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/customer-environment-setup` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `pt-product-development-pass2-pt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | How does Product engineering reach a new customer's technical people and systems when building its integrations: only through Customer onboarding & education, or through its own external-party row (with an anti-corruption layer)? | The roles on stage 4 of pt:journey/customer-environment-setup (and stage 5 of pt:journey/customer-onboarding), and the inputs and scenarios of pt:catalog/specification/customer-integration-building. |
| `pt-product-development-1` | Does a built integration go through Release deployment in DevOps before it is handed back for the customer's acceptance, and where is it run and supported afterwards? | The journey's stages (a release stage between 4 and 6), and the specification's outcome for the hand-back. |
| `pt-product-development-pass2-pt` | Is a built customer integration approved by the Product engineer before it is handed back to Customer onboarding & education? The capability contract makes it precondition 3 (pt:catalog/contract/customer-integration-building), while the cross-domain contract treats it as undecided (pt.undecided.customer-integration-approval-before-handback in pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work). | The outcome of pt:catalog/specification/customer-integration-building (scenario 'An integration is not handed back until the Product engineer has approved it') and the condition on the hand-back at stage 6 of pt:journey/customer-environment-setup. |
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
| `pt-product-development-1` | external party: customers (their technical people and systems) | pt:subdomain/product-engineering | Technical facts about the customer's systems and working with the customer's technical people on an integration (graph mode reason); the context map has customers only with Sales, Customer support and Customer success. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | What law governs customer data (including personal data) that an integration between the product and a customer's systems carries: classification, privacy, cross-border transfer. | US federal and the states involved (not listed); Canada federal and provinces (if customers are there) | Regulator guidance (FTC; state privacy regulators; Office of the Privacy Commissioner of Canada) via Business Support's privacy research |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | The data handling rules (classification, privacy) for customer data an integration carries are not linked; needs agreement from bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for the row 'Customer onboarding & education / Product engineering / Integration work for a new customer's setup'; by existing practice its From side (pt-customer-experience) owns what is exposed and would write it. What the integration request must hold is not defined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | An integration that cannot be built, or that the customer does not accept: whether it is redone, dropped or the setup changed (same gap as customer acceptance in pt:journey/customer-onboarding, stage 6). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which approved standards bind a customer integration; none is written. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Which contract a customer integration is built to (graph mode reason 'to the contract'); and whether the Onboarding specialist's or Delivery engineer's view is a condition of the Product engineer's approval. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether an integration's third-party or open-source components go into the shipped-component record (pt:catalog/policy/team-records-the-components-its-product-ships). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | One condition, two error codes: pt.not-ready.customer-integrations-not-stated (capability contract and tool design) and pt.not-ready.integration-request-not-stated (cross-domain contract). One should be kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | customer-integration-building.yaml declares no events, so pt:event/customer-onboarding/integration-request has no consumer, and no event carries the hand-back of the built integration to Customer onboarding & education. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | Personal-data flags disagree: the integration request is false on the event and 'no, as Proposed' in the cross-domain contract but true in the capability's tool design; the built integration is true in customer-integration-building.yaml and false as an input of record-customer-acceptance in customer-onboarding.yaml. Needs review by bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | Stale text: the capability entry and contract for Customer integration building say no cross-domain contract and no policy entry exist (both now exist), and the cross-domain contract says Customer integration building has no contract (it has). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | pt:capability/customer-integration-building has no governed_by edge to pt:policy/customer-specific-setup-led-in-customer-onboarding-education, though its subdomain and pt:capability/customer-onboarding have one. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | No graph edge from pt:capability/customer-onboarding to pt:capability/customer-integration-building, although customer-onboarding precondition 3 waits for the integrations' hand-back; and whether 'What was not built' counts as the part handed back is not stated. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | Billing set-up (stage 5) is only preceded by integration building, so nothing says whether billing waits when an integration is missing or unbuildable. | ontologies/product-team/domain-models/domain-map.md |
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
