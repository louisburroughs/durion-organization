---
id: tech:domain-model/review/shared-model-reuse
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reusing a shared semantic model

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/shared-model-reuse` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-knowledge-engineering-1`, `tech-knowledge-engineering-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | May AI send walk invitations or settle logistics with no person present (kaizen and gemba walk organization, contract open question 5)? | The outcome of the scenario that a person hosts and AI only helps; with no person present the tool must hold invitations for a person to send. |
| `sourcing` | How do the non-payment stop and resumption reach the product and how does their effect come back (non-payment service stop, open question 3)? | Which subdomain owns carrying out the stop in the product (Revenue collection in the billing service, or the Product Team's DevOps through the billing integration). |
| `tech-knowledge-engineering-1` | Is a Product Team's decision not to adopt a registered model recorded in the registry? The journey's outcome reads '(or decided not to), and the registry records the adoption and version'. | A specification's outcome (Model adoption record would gain a scenario recording a decision not to adopt) and possibly the journey's stage 5. |
| `tech-knowledge-engineering-pass2-tech` | Must the adopting team have recorded its dependency on the model in its own product (Shared asset dependency tracking, stage 4) before its adoption is recorded in Model adoption record (stage 5)? The specification's first scenario has it as a Given, while the contract says no precondition rests on it and the graph edge pt:capability/shared-asset-dependency-tracking precedes tech:capability/model-adoption-record is order only. | A specification's outcome (Model adoption record: either a precondition, an error code and a scenario where an adoption without a dependency record is not recorded, or the Given is removed from the first scenario). |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `bss:capability/kaizen-and-gemba-walk-organization`, `bss:capability/cross-team-improvement-sharing`, `mgmt:capability/cross-team-improvement-sharing`, `mgmt:capability/team-process-improvement`, `pt:capability/cross-team-improvement-sharing`, `pt:capability/team-process-improvement`, `tech:capability/cross-team-improvement-sharing` | None |
| None | None | `tech:capability/technical-service-offering` | None |
| None | None | `tech:capability/external-training-and-certification` | None |
| None | None | `tech:capability/model-adoption-record` | None |
| None | None | `mgmt:capability/retention-risk-review`, `mgmt:capability/complainant-protection-and-support`, `mgmt:capability/complaint-investigation` | None |
| None | None | `pt:capability/support-performance-measurement`, `pt:capability/stopped-service-customer-handling` | None |
| None | None | `tech:capability/accessibility-practice-guidance`, `bss:capability/complaint-route-signposting` | None |
| None | None | `mgmt:capability/trade-compliance-programme`, `pt:capability/product-trade-classification` | None |
| None | None | `mgmt:capability/non-payment-service-stop`, `mgmt:capability/overdue-payment-follow-up` | None |
| None | None | `mgmt:capability/management-member-complaint-intake` | None |
| None | None | `bss:capability/ip-registration-preparation` | None |
| None | None | `tech:capability/design-system-maintenance` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `tech:capability/technical-service-offering` | buy | service catalog submission with approval | Drafting, approving and handing over a service description is a submission to the service catalog and service agreement, which are already proposed in the Business Support desk. A configured desk form with an approval step meets guarantees 1 and 2. | Nothing reaches the catalog or the agreement before the Innovation disseminator approves (guarantee 2)<br>Describing publishes no listing, sets no service level and agrees nothing (guarantee 5)<br>No service described has the Technical Team run anything in production (guarantee 3) |
| `tech:capability/external-training-and-certification` | build | development arrangement record with approval | The arrangement sits with the member's development plan and mentoring, already proposed in the talent development workspace Durion builds. The provider's terms and certificates are translated at the edge. | No budget or time is committed before the Mentor approves (guarantee 2)<br>No payment is made here; payment sits in Payables (guarantee 6)<br>Provider terms and certificates stay behind an anti-corruption layer (guarantee 7) |
| `bss:capability/kaizen-and-gemba-walk-organization` | buy | walk scheduling and logistics | Scheduling, invitations and logistics for walks are ordinary features of the team work planning application already proposed for team process improvement. A person hosts; the tool only schedules. | AI schedules and invites only and decides nothing shown or adopted (guarantee 3)<br>A walk is never a condition for a team's process change (guarantee 4)<br>Nothing said in coaching is shown or recorded at a walk (guarantee 5) |
| `bss:capability/cross-team-improvement-sharing` | manual | walk participation record | The mode is human-only: members show and bring back improvements in person. What is brought back is recorded in the team work planning application as a starting point for team process improvement. | Only changes adopted by consensus and carried out are shown (guarantee 1)<br>What is brought back changes nothing until the team adopts it (guarantee 2)<br>No AI agent shows or chooses what to bring back (guarantee 4) |
| `mgmt:capability/cross-team-improvement-sharing` | buy | walk preparation and lessons record | Same work as the other teams' sharing, with AI preparing and summarizing; it fits the team work planning application already proposed for team process improvement. | An improvement taken back is a candidate, never an adopted change (guarantee 2)<br>What is shown binds no other team (guarantee 3)<br>AI only prepares and summarizes (guarantee 5) |
| `mgmt:capability/team-process-improvement` | buy | process measurement and proposal tracking | The Business Support and Technical Teams' team process improvement are already proposed as buy in the team work planning application; the Management Team's is the same capability. | A measurement or AI draft changes nothing until adopted by consensus (guarantee 1)<br>Work is passed to Team work planning; no work plan is changed here (guarantee 2)<br>No other team's processes are adopted or approved here (guarantee 5) |
| `pt:capability/cross-team-improvement-sharing` | buy | walk preparation and lessons record | Same as the other teams' sharing; the lessons brought back go to the team's own process improvement in the same application. | Only changes agreed by consensus are offered (guarantee 1)<br>A lesson brought back changes nothing until the team decides (guarantee 3)<br>A product or technical innovation is pointed to Innovation sharing (guarantee 5) |
| `pt:capability/team-process-improvement` | buy | process measurement and proposal tracking | Consistent with the other teams' team process improvement, already proposed as buy in the team work planning application. | An AI draft is only a proposal (guarantee 1)<br>A change stands only once agreed by consensus, with no vote or tie-breaker (guarantee 2)<br>Changes to who does what are passed to Responsibilities & TMLUs, not made here (guarantee 3) |
| `tech:capability/cross-team-improvement-sharing` | buy | walk preparation and lessons record | Same as the other teams' sharing, and the Technical Team's team process improvement is already proposed in the team work planning application. | Only agreed changes are shown (guarantee 1)<br>AI material is shown or kept only once the Work coordinator takes it up (guarantee 3)<br>No walk is scheduled or hosted here (guarantee 4) |
| `tech:capability/model-adoption-record` | build | registry adopter record | The adoption record belongs with the shared semantic model registry Durion builds, alongside adoption support and fault notification. It must stay separate from the recommendation and adoption register. | Only approved adoptions are recorded, naming teams and never a person (guarantees 1 and 2)<br>Kept apart from the recommendation and adoption register (guarantee 3)<br>Recording governs nothing in the adopting team's ontology (guarantee 4) |
| `mgmt:capability/retention-risk-review` | buy | people analytics review with approval | Engagement measurement and aggregate people-risk reporting are already proposed in the hiring and employment application; a review drafted there keeps personal data inside Human Resources. | Nothing is passed on before the Reward and retention specialist approves (guarantee 2)<br>Trends leave Human Resources only in aggregate (guarantees 4 and 5)<br>No coaching content is used (guarantee 7) |
| `pt:capability/support-performance-measurement` | buy | support reporting | Measures computed from support records are reporting features of the customer support desk already proposed for support request handling. | Each measure is computed by its rule from the period's support records (guarantee 1)<br>Results inform and decide nothing (guarantee 3)<br>Measuring stays with the team (guarantee 4) |
| `tech:capability/accessibility-practice-guidance` | buy | approved guidance publishing | Like design method guidance, approved practice is published content offered to teams; the publishing application fits. | Nothing is offered before the Design system steward approves (guarantees 1 and 2)<br>Offered practice binds no team (guarantee 4)<br>No accessibility check or approval of a team's design is made (guarantee 6) |
| `mgmt:capability/trade-compliance-programme` | provider_handover | outside counsel hand-over and programme record | The graph provider is third-party: the legal judgement is outside counsel's. The programme, guidance and held classifications sit in the compliance obligations and filings application with sanctions and export screening. | How the rules apply comes only from outside counsel and is recorded (guarantee 2)<br>No version is published that the Trade compliance officer has not decided (guarantee 3)<br>Compliance classifies no product (guarantee 4) |
| `pt:capability/product-trade-classification` | buy | classification submission with approval | The team's approved classification is handed to Compliance, which holds it for screening in the compliance obligations and filings application. The team drafts and approves through its own access there. | Nothing is recorded or passed on before the Product engineer approves (guarantee 2)<br>The classification stays the team's; advice informs it (guarantees 1 and 3)<br>It screens nobody (guarantee 4) |
| `mgmt:capability/non-payment-service-stop` | buy | billing rule configuration | Stopping and resuming by one rule on collection is a configuration of the standard billing service, which already carries payment terms and service suspension. | Service resumes only once the fee is collected; no credit or later payment (guarantee 4)<br>Same rule for every customer; the Product Team does not act on it (guarantee 5)<br>No subscription is ended or off-boarded here (guarantee 6) |
| `mgmt:capability/overdue-payment-follow-up` | buy | billing rule configuration | Retrying failed payments by rule is a standard feature of the billing service already proposed for billing operations. | No credit and no later payment during follow-up (guarantee 2)<br>Follow-up stops no service; unpaid fees go to the service stop (guarantee 3)<br>Nothing is treated as collected that the provider has not reported (guarantee 5) |
| `pt:capability/stopped-service-customer-handling` | buy | support answering from billing status | Answering from the stopped-service status, recorded for later review and escalated to a person on dispute, fits the customer support desk already proposed. The status is read through the billing integration or desk, which is open. | Answers come from the stopped-service status and are recorded for review (guarantee 1)<br>The team never stops, resumes, waives or credits (guarantee 2)<br>A disputed stop or charge goes to a person, never AI alone (guarantee 3) |
| `bss:capability/complaint-route-signposting` | manual | reading published routes | The coach tells the person the published route inside the engagement, and nothing about the concern may be recorded outside it. The only tool need is reading the published routes. | Nothing said, and not whether a concern was raised, leaves the engagement (guarantee 5)<br>The coach does not receive, investigate or decide the complaint (guarantee 4)<br>Only the published routes are used (guarantee 6) |
| `mgmt:capability/complainant-protection-and-support` | manual | restricted case record | The mode is human-only; like well-being programmes, a person does the work and the record is kept in the hiring and employment application under Organizational well-being. | Taken up by a person, never an AI agent (guarantee 1)<br>Nothing here investigates or changes the outcome (guarantee 3)<br>Nothing about the individual complainant leaves Human Resources (guarantee 5) |
| `mgmt:capability/complaint-investigation` | buy | restricted case record | An investigation case record with restricted access sits beside corrective outcome decisions in the hiring and employment application. AI organises evidence only in a session a person drives. | A person makes and confirms findings; AI never makes one (guarantee 2)<br>Nobody is given a case about themselves (guarantee 3)<br>A complaint about a C-level executive is not investigated here (guarantee 4) |
| `mgmt:capability/management-member-complaint-intake` | manual | restricted intake record | The mode is human-only and the complaint is received in Governance, apart from Human Resources. A restricted record in the corporate records and signing application keeps what was received and where it was passed. | A complaint is never passed to the member it is about (guarantee 6)<br>A complaint about a C-level executive goes to the board (guarantee 3)<br>A report about Governance itself is not received in Governance (guarantee 4) |
| `bss:capability/ip-registration-preparation` | provider_handover | provider hand-over and record | The graph provider is third-party: preparation is the outside expert service's. The hand-over, approvals and outcome sit with the intellectual property record already proposed for IP recording. | Nothing is put forward before the IP recorder approves (guarantee 1)<br>Nothing is filed without Management Team approval (guarantee 2)<br>Preparing assigns nothing and decides no ownership (guarantee 4) |
| `tech:capability/design-system-maintenance` | buy | versioned component release with approval | A design system is a maintained shared component released in versions; it fits the shared component registry already proposed for component maintenance and release. | A release holds only changes the Design system steward approved (guarantees 1 and 2)<br>A release binds no team (guarantee 3)<br>The corporate design system is not changed here (guarantee 5) |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether a Product Team's trade classification is kept in Compliance's application or in a team record handed over; the contract only says Compliance holds it. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Whether complaints received in Governance about Management Team members need a record separate from Human Resources' case records, and where it is kept (contract open question 6). | ontologies/management/domain-models/domain-map.md |
| `sourcing` | The personal-data and AI-agent flags of the complaint, retention-review and support-measurement operations are not yet reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Whether design system releases and accessibility practice go in the one register of recommendations and adoptions (contract open questions 4 and 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The cross-domain contract for the row 'shared model registry; originating team governs' does not list the adopted model reaching Model adoption record in its Required table; adding it needs agreement from pt-product-ontology. The row exists, so this is not a hand-over without a row. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Versioning convention for registered models is not defined (gap, tech:journey/shared-model-version-update stage 2); the record names only the version the registry entry names. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a team leaves Model adoption record or changes its version (stops using a model, product handed over, retired or sold). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Retention period for Model adoption record; the retention schedule sets none (bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything). | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Readers of Model adoption record outside the registry (the governing team, other adopters, Packaging & dissemination). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Mode is deterministic yet the journey names the Semantic registry curator at stage 5: whether a role records each adoption or it follows by rule alone. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Edge outside this journey, already parked by an earlier run: tech:capability/shared-model-fault-notification requires tech:capability/model-adoption-record (its precondition 3; tech:journey/shared-model-fault-or-withdrawal stages 2 then 3). Model adoption record now has its entry and contract, so it could be added. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Semantic registry curator role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-pass2-tech` | Precondition 1 of tech:catalog/contract/model-adoption-record (the model is entered in the registry) rests on tech:capability/semantic-model-registration, but no requires edge joins the two in the Technical graph. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-pass2-tech` | pt:operation/shared-model-registration/approve-model-adoption sends 'An adopted model' only to pt:subdomain/domain-modeling-context-mapping, while pt:catalog/contract/shared-model-registration names Model adoption record as a receiver; the Product Team tool design and contract disagree. Changing it needs agreement from pt-product-ontology. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
