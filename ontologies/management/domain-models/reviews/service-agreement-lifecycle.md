---
id: mgmt:domain-model/review/service-agreement-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing and renewing a shared-service agreement

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/service-agreement-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-experimentation-innovation-1`, `tech-experimentation-innovation-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | May AI send walk invitations or settle logistics with no person present (kaizen and gemba walk organization, contract open question 5)? | The outcome of the scenario that a person hosts and AI only helps; with no person present the tool must hold invitations for a person to send. |
| `sourcing` | How do the non-payment stop and resumption reach the product and how does their effect come back (non-payment service stop, open question 3)? | Which subdomain owns carrying out the stop in the product (Revenue collection in the billing service, or the Product Team's DevOps through the billing integration). |
| `tech-experimentation-innovation-1` | Where are the proposed service levels of a Technical Team service drafted? Stage 2 is 'Description of the service on offer and its proposed service levels'; Service level definition covers Business Support services and Technical service offering has no service levels in the graph. | A capability's owner (Service level definition in Business Support, or Technical service offering), and this specification's outcome. |
| `tech-experimentation-innovation-1` | Does the service catalog list Technical Team services? The context maps carry 'service catalog' two-way between Packaging & dissemination and Service catalog & service levels, and the Technical journey publishes the offering there, yet Business Support's glossary says it is not decided. | The stages of mgmt:journey/service-agreement-lifecycle (stage 5) and tech:journey/technical-service-offering-cycle (stage 3) for a Technical Team service. |
| `tech-experimentation-innovation-pass2-tech` | Is the Technical Team a party to stage 4 (Agreement of terms and service levels) and stage 6 (Renewal, change or withdrawal) of mgmt:journey/service-agreement-lifecycle when the service is a Technical Team service? Stage 4 names only mgmt:role/shared-services-agreement-owner and bss:role/service-catalog-owner, stage 6 only the Shared-services agreement owner, and Service agreement management's precondition 4 needs the Service catalog owner (Business Support) to agree as the providing side. | The stages of mgmt:journey/service-agreement-lifecycle (roles at stages 4 and 6) and the outcome of mgmt:catalog/specification/service-agreement-management for a Technical Team service. |
| `tech-experimentation-innovation-pass2-tech` | When the agreement for a Technical Team service is withdrawn or changed at stage 6, must the approved technical service offering description be withdrawn or replaced? No operation, scenario or error code covers it, and read-offering-description would still return the description of a withdrawn service. | The outcome of tech:catalog/specification/technical-service-offering (a withdrawal scenario) and possibly a hand-back stage from stage 6 to Packaging & dissemination. |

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

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Business Support glossary, 'Service catalog' ('Whether it also points to Technical Team and Management Team services is not decided') against the Technical and Business Support context maps (row 'service catalog', two-way, with Packaging & dissemination) and tech:journey/technical-service-offering-cycle stage 3, which publishes the Technical offering in the catalog. Reported, not resolved. |
| `tech-experimentation-innovation-1` | mgmt:catalog/contract/service-agreement-management and mgmt:catalog/contract/service-standards-alignment are written for Business Support services only, while mgmt:journey/service-agreement-lifecycle and the Management context map's Technical Team row cover Technical Team services too. Reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether a Product Team's trade classification is kept in Compliance's application or in a team record handed over; the contract only says Compliance holds it. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Whether complaints received in Governance about Management Team members need a record separate from Human Resources' case records, and where it is kept (contract open question 6). | ontologies/management/domain-models/domain-map.md |
| `sourcing` | The personal-data and AI-agent flags of the complaint, retention-review and support-measurement operations are not yet reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Whether design system releases and accessibility practice go in the one register of recommendations and adoptions (contract open questions 4 and 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What a description of a Technical Team service holds (scope, how to ask, limits) is not recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What follows when the Innovation disseminator declines a description while an agreement is falling due for renewal. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No cross-domain contract exists for the rows 'service catalog' (owned by Business Support's Service catalog & service levels) or 'service agreements: research, tools, methods' (owned by Shared services management); this run did not write them because the other side owns what each row carries. Until one exists, Technical service offering emits no event. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether stage 1 of mgmt:journey/service-agreement-lifecycle (Business Support's demand and performance review) covers Technical Team services; no edge was proposed from the stage-1 capabilities for that reason. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Innovation disseminator role (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | On the two-way row 'service catalog', bss:catalog/contract/service-catalog-publication names Packaging & dissemination only as a receiver of the published catalog, never as a source of a listing, while the Technical contract sends its description the other way. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No Management tool design (service-standards-alignment.yaml, service-agreement-management.yaml) names a Technical role as caller or a Technical input; only the Technical read-offering-description lists Management and Business Support callers. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: passed
- `generate_tools --check`: passed
