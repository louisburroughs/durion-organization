---
id: tech:domain-model/review/unselected-ready-member
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a ready member who stays unselected

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/unselected-ready-member` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`, `mgmt-human-resources-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | What may the Management Team do after reviewing a report that a ready member has stayed unselected for a long time (for example nothing beyond noting the risk, a suggestion to the Technical Team, a retention action within published rates), given that no team can be required to select a member? | The outcome of stage 5 of tech:journey/unselected-ready-member and the specification of mgmt:capability/retention-risk-review (no scenario states a response today; mgmt.undecided.response-to-long-unselected-member stops it). |
| `mgmt-human-resources-1` | Does the Technical Team's report of ready members long unselected name the member or only count them? | The specification's outcome for stage 5: a counted report can only feed aggregate retention-risk trends; a named one allows a review about one member, with personal data crossing from the Technical Team. |
| `mgmt-human-resources-pass2-mgmt` | Does the Technical Team's report of ready members long unselected reach Talent retention through Advancement outcome intake (which receives advancement outcomes on the same context-map row in five Technical journeys) or go straight to the retention-risk review? | The capabilities stage 5 of tech:journey/unselected-ready-member uses, and a typed edge (advancement-and-transfer-reporting triggers retention-risk-review today, with no edge through mgmt:capability/advancement-outcome-intake). |
| `mgmt-human-resources-pass2-mgmt` | Does stage 5 end when the Technical Team sends the approved report, or does the Technical Team wait for the Management Team's review before the journey reaches its outcome? | The stages and outcome of tech:journey/unselected-ready-member (no edge or output links the review back to a renewed plan or decision). |
| `sourcing` | May AI send walk invitations or settle logistics with no person present (kaizen and gemba walk organization, contract open question 5)? | The outcome of the scenario that a person hosts and AI only helps; with no person present the tool must hold invitations for a person to send. |
| `sourcing` | How do the non-payment stop and resumption reach the product and how does their effect come back (non-payment service stop, open question 3)? | Which subdomain owns carrying out the stop in the product (Revenue collection in the billing service, or the Product Team's DevOps through the billing integration). |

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

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/talent-retention | tech:subdomain/advancement-transfer-pathways | What came of the review of a ready member long unselected (a renewed plan, or the Management Team's response); the row 'Advancement and transfer outcomes' is one-way into the Management Team. |
| `mgmt-human-resources-1` | bss:subdomain/team-individual-coaching | mgmt:subdomain/talent-retention | Anonymised coaching patterns used in mgmt:journey/engagement-and-retention-review stage 3 before the review; no row carries them to Talent retention (not this journey; noted for the capability). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Rules on gathering and using workforce signals (engagement, exit reasons, development status) to judge who may leave, and on holding them inside an employer | US federal and the states where people work (not listed); Canada federal and provincial | Regulator guidance on employee privacy and on employer data use (for example DOL, EEOC; Office of the Privacy Commissioner of Canada, a candidate for the allow-list) |
| `mgmt-human-resources-1` | Non-discrimination limits on retention actions that follow a review (who is offered what to stay) | US federal (EEOC-enforced laws) and the states involved; Canada federal and provincial human rights law | EEOC guidance; Government of Canada (canada.ca) guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Whether anything goes back from Talent retention to the Technical Team after a review (a context-map row would be needed). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Which signals a retention-risk review must draw on (engagement signals, exit feedback, anonymised coaching patterns), and whether non-aggregate engagement signals may be shared within Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What a review contains, how often it is made, how long it is kept and who inside Human Resources may read it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What the 'fairness' in the graph's mode reason requires of the approving person. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The level of aggregation that keeps a person unidentifiable in retention-risk trends (same gap as mgmt:journey/people-risk-reporting stage 1; mgmt.undecided.people-risk-aggregation-level reused, its Raised by should add this contract). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether a valued specialist career inside the Technical Team is an agreed path (stage 3 gap) bears on what the review could suggest. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Reused codes whose 'Raised by' should add mgmt:catalog/contract/retention-risk-review: mgmt.undecided.engagement-signals-shared-within-human-resources, mgmt.undecided.people-risk-aggregation-level, mgmt.undecided.individual-or-aggregate-outcome. | ontologies/management/knowledge-catalog/contracts/errors.md |
| `mgmt-human-resources-pass2-mgmt` | The retention-risk review contract's precondition 2 does not name the cross-domain contract's condition that a long-unselected report is made only once a measure of a long time is set (tech.undecided.long-unselected-not-defined). | ontologies/management/knowledge-catalog/contracts/retention-risk-review.md (open questions) |
| `mgmt-human-resources-pass2-mgmt` | Whether the ready member is told anything about the review; the member is not a caller of any operation in tools/operations/retention-risk-review.yaml. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-pass2-mgmt` | Found after appending (concurrent edits, not made by this run): the intro paragraph for bss:journey/trade-compliance-advice appears twice in competency-questions.md (lines 3203 and 3232 when checked), the first followed by mgmt-tradeadvice questions and the second just before the mgmt-unselected section; check for duplicated text when applying. | ontologies/management/domain-models/competency-questions.md (apply step) |
| `sourcing` | Whether a Product Team's trade classification is kept in Compliance's application or in a team record handed over; the contract only says Compliance holds it. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Whether complaints received in Governance about Management Team members need a record separate from Human Resources' case records, and where it is kept (contract open question 6). | ontologies/management/domain-models/domain-map.md |
| `sourcing` | The personal-data and AI-agent flags of the complaint, retention-review and support-measurement operations are not yet reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Whether design system releases and accessibility practice go in the one register of recommendations and adoptions (contract open questions 4 and 5). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
