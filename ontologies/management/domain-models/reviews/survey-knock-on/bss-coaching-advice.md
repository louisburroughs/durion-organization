---
id: mgmt:domain-model/review/survey-knock-on/bss-coaching-advice
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Coaching & Advice (Business Support Team)

The decisions come from `ontologies/business-support/domain-models/decisions-steward-survey.md`, the "Coaching & Advice" rows 1 to 19. Rows 14, 16, 17 and 18 say "Same as" and were skipped. Rows 15 and 19 concern capabilities outside Coaching & Advice and appear only under "Other domains' files". Every file changed keeps `status: draft`, and each has the decisions it carries added to its `sources`. "CA n" means "Coaching & Advice n". Paths are relative to `ontologies/business-support/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| CA 2, 11 | knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md | Rule rewritten: on escalation, only the list of steps taken crosses the wall, never the content and never whether the people settled. Anonymised patterns follow Business Support's security and privacy rule and the Management Team's aggregate-only policy. "Agreed outcomes" removed. The people coached may tell their team themselves. Open question 1 closed, open question 2 updated |
| CA 1, 2, 4 | knowledge-catalog/capabilities/escalation-readiness-guidance.md | Kept as guidance and never a condition. Every matter goes to consensus facilitation, then to Governance, and the other steps are information only. Open questions closed |
| CA 1, 2, 4 | knowledge-catalog/specifications/escalation-readiness-guidance.feature | Three scenarios added: consensus facilitation is named first for any matter; the other steps are information only; an engagement fact is not told to the team |
| CA 1, 2, 4 | knowledge-catalog/contracts/escalation-readiness-guidance.md | Engagement-fact input removed. Guarantees 2 and 4 changed, 7 and 8 added. The engagement-fact row now uses the wall code. Open questions 3 and 7 closed |
| CA 1, 2, 4 | tools/operations/escalation-readiness-guidance.yaml | Engagement input and `bss.undecided.engagement-fact-shown-to-team-before-escalation` removed. Guarantees updated |
| CA 1–6 | knowledge-catalog/capabilities/consensus-facilitation.md | Starts when, Ends when, Exceptions and Rules updated: every matter is covered, any member may ask alone, requests go through intake, help-ended is reported, a new team is offered facilitation, and the Business Support Team's own case proceeds. Open questions closed |
| CA 1–6 | knowledge-catalog/specifications/consensus-facilitation.feature | Five scenarios added: facilitation comes before Governance; any member may ask alone; a new team is offered facilitation and accepts by asking; help ended is reported; the Business Support Team's own disagreement is facilitated by a member not party to it |
| CA 1–6 | knowledge-catalog/contracts/consensus-facilitation.md | Hiring-only input removed. Output "That the help has ended" added. Precondition 1 rewritten. Guarantee 4 now covers every matter, and guarantees 7–10 added. Own-team row removed; two rows narrowed |
| CA 1–6 | tools/operations/consensus-facilitation.yaml | `request-consensus-facilitation` replaced by `record-facilitation-request`, which takes its input from Service catalog & service levels with a person present. `record-help-ended` added. Hiring input removed from `record-facilitation-given` |
| CA 1–4, 8 | knowledge-catalog/capabilities/disagreement-mediation.md | New section "An unfulfilled TMLU commitment", carrying the folded capability. Used by and open questions updated |
| CA 1–4, 8 | knowledge-catalog/specifications/disagreement-mediation.feature | Scenarios added: one member alone; whether the people settled is told to nobody; help ended; the unfulfilled TMLU commitment case; the case without the TMLU record; an unsettled commitment goes to facilitation, then escalation |
| CA 1–4, 8 | knowledge-catalog/contracts/disagreement-mediation.md | Input "That a TMLU commitment is unfulfilled" and output "That the help has ended" added. Guarantees 8–11 added. Every-person row replaced by rows using existing codes. TMLU policies cited by link |
| CA 1–4, 8 | tools/operations/disagreement-mediation.yaml | `request-conflict-coaching` replaced by `record-conflict-coaching-request`, with no AI. `record-help-ended` added |
| CA 1, 2 | knowledge-catalog/capabilities/escalation-process-history.md | Consensus facilitation is always among the steps. The history never says whether the people settled |
| CA 1, 2 | knowledge-catalog/specifications/escalation-process-history.feature | Scenario renamed for any escalated matter. Two scenarios added: the history never says whether the people settled; a "not the applicable step" notice is not shown |
| CA 1, 2 | knowledge-catalog/contracts/escalation-process-history.md | Step-outcome and not-applicable rows merged into the wall code. The outside-team row is limited to the Management Team's own deadlock |
| CA 1, 2 | tools/operations/escalation-process-history.yaml | `bss.undecided.coaching-not-applicable-in-process-history` and `bss.undecided.step-outcome-in-process-history` removed |
| CA 2–4 | knowledge-catalog/capabilities/individual-management-coaching.md | Only the member starts coaching, and the team may only suggest it. The team is not told. Help ended is reported |
| CA 2–4 | knowledge-catalog/specifications/individual-management-coaching.feature | Scenarios added: only the member starts coaching; the team is not told; help ended |
| CA 2–4 | knowledge-catalog/contracts/individual-management-coaching.md | Guarantees 7 and 8 added. The rows for a request on someone else's behalf and for a fact told to the team now use existing codes |
| CA 2–4 | tools/operations/individual-management-coaching.yaml | Request input now comes from Service catalog & service levels. Undecided codes removed. `record-help-ended` added |
| CA 2, 4, 6 | knowledge-catalog/capabilities/team-coaching.md | Business Support Team's own case, help ended, and "agreed outcomes" removed |
| CA 2, 4, 6 | knowledge-catalog/specifications/team-coaching.feature | Scenarios added for the Business Support Team's own case and for help ended |
| CA 2, 4, 6 | knowledge-catalog/contracts/team-coaching.md | Guarantees 6 and 7 and the help-ended output added |
| CA 2, 4, 6 | tools/operations/team-coaching.yaml | Guarantees on the request updated. `record-help-ended` added |
| CA 4, 5, 6, 13 | knowledge-catalog/capabilities/tmlu-needs-identification.md | Needs come before responsibilities are allocated. The Business Support Team's own case proceeds. Management Team members have TMLUs |
| CA 4, 5, 6, 13 | knowledge-catalog/specifications/tmlu-needs-identification.feature | Two scenarios added: needs come before allocation; the Business Support Team's own needs identification proceeds |
| CA 4, 5, 6, 13 | knowledge-catalog/contracts/tmlu-needs-identification.md | Allocation input removed. Guarantees 6 and 7 added. Order, own-team and not-ratified rows removed. Related capabilities changed: `parallel_with` became `precedes` for tech responsibility allocation, and `precedes` was added for bss responsibility allocation |
| CA 4, 5, 6, 13 | tools/operations/tmlu-needs-identification.yaml | Allocation input and three undecided codes removed. `bss:role/bss-tmlu-record-keeper` added as a caller |
| CA 3, 6, 7, 13 | knowledge-catalog/capabilities/quarterly-tmlu-review-facilitation.md | Review dates are held only on the team's request, for reminders, and the interval stays Governance's. Only the member starts individual coaching. The Business Support Team's own case proceeds. Open question 3 closed; 2, 4 and 8 updated |
| CA 3, 6, 7, 13 | knowledge-catalog/specifications/quarterly-tmlu-review-facilitation.feature | Coaching scenario narrowed to the member's own request. Two scenarios added: dates are held only on request, for reminders; there is no reminder without a request |
| CA 3, 6, 7, 13 | knowledge-catalog/contracts/quarterly-tmlu-review-facilitation.md | Input "The team's review dates" added and the reminder output tied to it. Guarantee 6 changed, and guarantees 7 and 8 added. Due-date row narrowed. Own-team and not-ratified rows merged into the team-without-link row. Open questions 3 and 4 updated |
| CA 3, 6, 7, 13 | tools/operations/quarterly-tmlu-review-facilitation.yaml | Request: two codes removed and the bss TMLU record keeper added as a caller. `notify-review-due`: input "The team's review dates" added, closed (`open: false`). Record-ended: guarantee 8 added |
| CA 6, 7, 13 | knowledge-catalog/capabilities/tmlu-procedure-guidance.md | An uncertain case passes to a person with no stop. A person in the TMLU facilitator role reviews the AI's explanation. The Business Support Team's own case proceeds. Open questions 4, 5 and 8 updated |
| CA 6, 7, 13 | knowledge-catalog/specifications/tmlu-procedure-guidance.feature | Unusual-case scenario widened to uncertain cases. Scenario added: a person reviews the AI's explanation |
| CA 6, 7, 13 | knowledge-catalog/contracts/tmlu-procedure-guidance.md | Guarantee 4 changed, and guarantees 7 and 8 added. The unusual-case row and the own-team and not-ratified rows removed or merged. Open questions 4, 5 and 8 updated |
| CA 6, 7, 13 | tools/operations/tmlu-procedure-guidance.yaml | `bss.undecided.tmlu-procedure-unusual-case`, the own-team code and the mgmt code removed. `request-facilitator-help` closed. What is approved names the person in the TMLU facilitator role |
| CA 1, 6, 12, 13 | knowledge-catalog/capabilities/tmlu-commitment-negotiation-support.md | A negotiation without agreement records nothing and goes to facilitation, then escalation (open question 2 closed). Other-teams question updated |
| CA 1, 6, 12, 13 | knowledge-catalog/specifications/tmlu-commitment-negotiation-support.feature | Two scenarios added: a negotiation without agreement; the Business Support Team's own negotiation |
| CA 1, 6, 12, 13 | knowledge-catalog/contracts/tmlu-commitment-negotiation-support.md | Guarantees 6 and 7 added. The no-agreement row now uses `pt.declined.consensus-not-reached`. Own-team and mgmt rows merged into the team-without-link row |
| CA 1, 6, 12, 13 | tools/operations/tmlu-commitment-negotiation-support.yaml | Request: two codes removed and the bss TMLU record keeper added as a caller. `record-facilitation-ended` covers both outcomes and uses `pt.declined.consensus-not-reached` |
| CA 9, 10, 11 | knowledge-catalog/capabilities/kaizen-and-gemba-walk-organization.md | A walk is optional and starts on a team's offer or request, with no cadence. Only offered changes that are in use reach a walk. AI may send invitations for a walk a person set up. One Business Support rule governs what is shown. Open questions 2 and 3 closed; 6 and 7 updated |
| CA 9, 10, 11 | knowledge-catalog/specifications/kaizen-and-gemba-walk-organization.feature | AI scenario changed. Four scenarios added: an offer or request starts a walk; only what a team offers reaches it; a team may decline; material is withheld or redacted |
| CA 9, 10, 11 | knowledge-catalog/contracts/kaizen-and-gemba-walk-organization.md | Input "That a walk is due" replaced by "Request for a walk". Preconditions 1 and 2 rewritten. Guarantees 6 and 7 added. Cadence and participation rows removed. Edges from cross-team improvement sharing changed from `requires` to `triggers`. Open questions 2, 3 and 5 closed |
| CA 9, 10, 11 | tools/operations/kaizen-and-gemba-walk-organization.yaml | Operation `request-walk` added. Due-walk input replaced. `bss.undecided.walk-cadence` and `bss.undecided.walk-participation-required` removed. Guarantees 6 and 7 used |
| CA 2, 11 | knowledge-catalog/capabilities/anonymised-pattern-sharing.md | "Agreed outcomes" removed. The aggregate-only policy now binds, and the Business Support rule is added |
| CA 2, 11 | knowledge-catalog/specifications/anonymised-pattern-sharing.feature | Wall scenario: no outcome passes. Scenario added: one rule for what a pattern may hold |
| CA 2, 11 | knowledge-catalog/contracts/anonymised-pattern-sharing.md | Guarantee 5 changed and guarantee 6 added. The two rules cited by link |
| CA 2, 11 | tools/operations/anonymised-pattern-sharing.yaml | Guarantee 6 added to the record and hand-over operations |
| CA 6 | knowledge-catalog/capabilities/external-coach-engagement.md | Buyer settled for the Business Support Team's own case: the team buys within its limits |
| CA 6 | knowledge-catalog/contracts/external-coach-engagement.md | Input, buyer row and open question 2 narrowed to match |
| CA 6 | knowledge-catalog/capabilities/unresolved-issue-handover.md | The parked own-team point is settled |
| CA 6 | knowledge-catalog/contracts/unresolved-issue-handover.md | Own-team row removed and guarantee 6 added. Open question 8 added (see Open points) |
| CA 6 | tools/operations/unresolved-issue-handover.yaml | `bss.undecided.consensus-facilitation-of-own-team` removed. Guarantee 6 added |
| CA 2, 3 | knowledge-catalog/capabilities/mediation-suitability-screening.md | "Not the applicable step" is not recorded for the process history (open question 1 closed) |
| CA 2, 3 | knowledge-catalog/specifications/mediation-suitability-screening.feature | Scenario added: nothing of the check is recorded for the process history |
| CA 2, 3 | knowledge-catalog/contracts/mediation-suitability-screening.md | Request comes from one person through intake. The "not the applicable step" output removed, and its row now uses the wall code |
| CA 2 | tools/operations/mediation-suitability-screening.yaml | Operation `record-coaching-not-applicable` removed |
| CA 2, 3, 4, 8 | knowledge-catalog/contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md | Help-ended added to Exposed. Engagement fact given only on escalation. Request comes from one person through intake. Every-person row replaced. Open questions 1, 2 and 5 closed |
| CA 9, 10, 11 | knowledge-catalog/contracts/team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md | Request for a walk added to Required. Offer includes "in use". A walk is optional. AI's part stated. Cadence and participation rows removed. Open questions 1–3 closed |
| CA 2, 3, 4 | knowledge-catalog/contracts/team-individual-coaching-to-responsibilities-tmlus-coaching.md | Only the member asks; the team is not told; help ended. Two undecided rows now use existing codes. Open questions 1–3 closed |
| CA 1, 4, 6, 12 | knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md | No-agreement row now uses `pt.declined.consensus-not-reached`. Open questions 1 and 2 closed, 5 updated |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| CA 8 | business-support | Remove node `bss:capability/tmlu-commitment-mediation` and all its edges (not applied: the product-team graph still has `pt:capability/tmlu-negotiation` precedes `bss:capability/tmlu-commitment-mediation` and the file to edit is not this one; removing the node now would leave that edge pointing at nothing. Repoint or remove that edge, then remove the node) |
| CA 8 | business-support, product-team, technical, management | Repoint journey `uses` edges from `bss:capability/tmlu-commitment-mediation` to `bss:capability/disagreement-mediation`: `bss:journey/tmlu-commitment-dispute` (stages 3, 5), `bss:journey/unfulfilled-commitment-resolution` (3), `bss:journey/escalation-support` (4), `pt:journey/tmlu-review` (3), `tech:journey/tmlu-commitment-shortfall` (3), `mgmt:journey/mgmt-member-tmlu` (5) (applied: technical (`tech:journey/tmlu-commitment-shortfall` stage 3 now uses `bss:capability/disagreement-mediation`; the other teams' journeys are for their stewards)) (applied: business-support) (applied: product-team (pt:journey/tmlu-review stage 3 now uses bss:capability/disagreement-mediation)) |
| CA 8 | business-support, product-team | Move the typed edges of the folded capability to `bss:capability/disagreement-mediation`: `precedes` from `bss:capability/tmlu-commitment-negotiation-support`, `bss:capability/tmlu-review` and `pt:capability/tmlu-review`; `requires` `bss:capability/mediation-suitability-screening` and `pt:capability/facilitation-and-mediation-requests`; `precedes` `pt:capability/tmlu-record-keeping`, `pt:capability/deadlock-escalation`, `bss:capability/escalation-process-history` (applied: business-support) (applied: product-team (the precedes edge from pt:capability/tmlu-review moved to bss:capability/disagreement-mediation; the existing parallel_with between the two stays; pt:capability/tmlu-negotiation precedes the folded capability is not in the row and was left)) |
| CA 8 | business-support | Add `governed_by` from `bss:capability/disagreement-mediation` to `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record` and `pt:catalog/policy/team-keeps-its-own-tmlu-records`; move the `relates_to` of `bss:role/tmlu-facilitator` (applied) |
| CA 5 | business-support | Replace `bss:capability/tmlu-needs-identification` `parallel_with` `tech:capability/responsibility-allocation` with `precedes`; add `precedes` to `bss:capability/responsibility-allocation`; reorder stages 3 and 4 of `bss:journey/new-member-onboarding` (applied: the typed edges; not applied: the reorder of stages 3 and 4 of `bss:journey/new-member-onboarding`, which names no exact change) |
| CA 5 | management | `mgmt:journey/product-team-rebuild`: needs identification before responsibility allocation (applied: Management graph) |
| CA 9, 10 | business-support, management, product-team, technical | Change `requires` to `triggers` from `bss:capability/cross-team-improvement-sharing`, `mgmt:capability/cross-team-improvement-sharing`, `pt:capability/cross-team-improvement-sharing` and `tech:capability/cross-team-improvement-sharing` to `bss:capability/kaizen-and-gemba-walk-organization` (applied: technical: `tech:capability/cross-team-improvement-sharing` now `triggers` the walk organization) (applied: business-support) (applied: product-team) |
| CA 13 | management | Add `mgmt:capability/member-tmlu-record-keeping` (label "Member TMLU record keeping"), `part_of` `mgmt:subdomain/responsibilities-tmlus` (needs `mgmt-team-management`) (not applied: the owning agent, `mgmt-team-management`, recorded it as not applied: no decision sets the capability's mode, provider or owner, and it depends on ratification of the members' TMLUs) |
| CA 2 | business-support | Remove the contributing `relates_to` of `bss:role/consensus-facilitator` to `bss:capability/mediation-suitability-screening` ("Recording that conflict coaching was not the applicable step") (applied) |
| CA 11 | business-support | Add `governed_by` from `bss:capability/anonymised-pattern-sharing` to `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, and to the Business Support security and privacy rule once it is written (also from `bss:capability/kaizen-and-gemba-walk-organization`) (applied for `bss:capability/anonymised-pattern-sharing`; the Business Support security and privacy rule is not written yet, so nothing is added for it or for kaizen and gemba walk organization) |
| CA 9 | business-support | Review `props.mode` of `bss:capability/kaizen-and-gemba-walk-organization`: AI-assisted allows no unattended invitation, though the decision permits one (not applied: a review, not an exact change; the capability's secondary mode already lists ai-autonomous) |
| Technical Team Management 11 (pass 2) | business-support | Set `props.mode` of `bss:capability/tmlu-procedure-guidance` to `ai-led-human-approved` (a TMLU facilitator approves each explanation before it reaches the team). Then its tool design's operations need approval `before_effect` (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| CA 2 | Business Support | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Widen: also facts about an engagement told to a team, outcomes, whether the people settled, and "not the applicable step" notices. Add the capabilities now raising it to "Raised by" |
| CA 3 | Business Support | `bss.not-ready.conflict-coaching-not-requested` | Widen: also a request made on another person's behalf |
| CA 3 | Business Support | `bss.not-ready.individual-coaching-not-requested` | Widen: also a request by the team or its TMLU steward on a member's behalf |
| CA 12 | Product Team | `pt.declined.consensus-not-reached` | Add `bss:capability/tmlu-commitment-negotiation-support` and the cross-domain TMLU contract to "Raised by" |
| CA 13 | Business Support | `bss.undecided.tmlu-facilitation-for-team-without-link` | Widen: covers the Management Team's own members and needs identification, reviews and procedure guidance |
| CA 7 | Business Support | `bss.undecided.tmlu-review-due-date-not-known` | Narrow: no dates given by the team and no interval set |
| CA 9 | Business Support | `bss.not-ready.no-walk-due-or-improvement-offered` | Reword: no team has offered an improvement or asked for a walk |
| CA 11 | Business Support | `bss.not-permitted.walk-material-withheld` (proposed) | Customer, personal or confidential material is withheld or redacted from a walk or pattern; would replace `bss.undecided.walk-shows-member-work` once the rule is written |
| CA 2 | Business Support | `bss.undecided.engagement-fact-shown-to-team-before-escalation`, `bss.undecided.step-outcome-in-process-history`, `bss.undecided.coaching-not-applicable-in-process-history`, `bss.undecided.coaching-not-applicable-record`, `bss.undecided.individual-coaching-fact-told-to-team` | Retire: settled; no Coaching & Advice file uses them |
| CA 3 | Business Support | `bss.undecided.conflict-coaching-without-every-person`, `bss.undecided.individual-coaching-asked-for-someone-else` | Retire: settled |
| CA 5 | Business Support | `bss.undecided.tmlu-needs-and-responsibility-allocation-order` | Retire: settled |
| CA 6 | Business Support | `bss.undecided.tmlu-facilitation-of-own-team`, `bss.undecided.consensus-facilitation-of-own-team` | Retire once the Team Management files below stop using the second |
| CA 7 | Business Support | `bss.undecided.tmlu-procedure-unusual-case` | Retire: settled |
| CA 9 | Business Support | `bss.undecided.walk-cadence`, `bss.undecided.walk-participation-required` | Retire: settled |
| CA 12 | Business Support | `bss.undecided.tmlu-negotiation-without-agreement` | Retire: settled |
| CA 13 | Management | `mgmt.undecided.management-tmlu-not-ratified` | Retire, or remove Coaching & Advice capabilities from "Raised by" |
| CA 8 | Business Support | `bss.undecided.earlier-steps-before-tmlu-commitment-coaching`, `bss.undecided.tmlu-commitment-coaching-outcome-told`, `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | Retire with the folded capability's files |
| Service Management 1 (pass 2) | Business Support | `bss.undecided.outside-coaching-buyer-and-budget`, `bss.undecided.outside-coaching-for-capacity-shortfall` | Retire: settled; no catalog or tool file uses them any more |
| Service Management 2, 3 (pass 2) | Business Support | `bss.provider-unavailable.outside-coaching-provider-not-delivered`; `bss.not-permitted.coaching-content-behind-confidentiality-wall` | First: reword "what follows" to "the matter returns to the choice of remedy". Second: add `bss:capability/external-coach-engagement` to "Raised by" (more than the agreed need to a provider, more than process history back) |
| Fin. Advisory other 17, Procurement Advisory other 11 (pass 2) | Business Support | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Hold the CA 2 row's widening to "not the applicable step" notices until the conflict in Open points (pass 2) is settled |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| CA 4 | Business Support, Service catalog & service levels | Business Support, Consensus facilitation & escalation support | Requests for consensus facilitation (service request intake) | Customer–supplier, between domains (applied) |
| CA 4 | Business Support, Service catalog & service levels | Business Support, Conflict coaching & advice | Requests for conflict coaching | Customer–supplier, between domains (applied) |
| CA 4 | Business Support, Service catalog & service levels | Business Support, TMLU facilitation | Requests for TMLU facilitation | Customer–supplier, between domains (applied) |
| CA 1, 4 | Business Support, Consensus facilitation & escalation support | Product Team, Consensus decisions & escalation | Consensus facilitation, every matter; "help has ended" back (Two-way; both maps) | Open host service (applied: business-support) (applied: product-team) |
| CA 1 | Business Support, Consensus facilitation & escalation support | Technical, Management and Business Support Teams, Consensus decisions & escalation (and the Management Team's own) | Widen the existing hiring-decision rows to every matter | Open host service (applied: technical) (applied: business-support) (applied: management, already present) |
| CA 6 | Business Support, TMLU facilitation | Business Support, Responsibilities & TMLUs (Team Management) | TMLU needs, negotiation and reviews for the team's own members | Customer–supplier, between domains (applied) |
| CA 6 | Business Support, Team & individual coaching | External, Training & coaching providers | Outside coach bought by the Business Support Team for its own case (existing row; note the buyer) | Anti-corruption layer (applied) |
| CA 9 | Product, Technical and Management Teams, Project management | Business Support, Team & individual coaching | Request for a walk (widen the existing Two-way walk rows) | Open host service (applied: technical) (applied: business-support) (applied: product-team) (applied: management, already present) |
| CA 11 | Business Support, Data Management & Security (Security policy & risk / Privacy & data protection) | Business Support, Team & individual coaching | Rule on what may be shown or shared | Published language (constraint) (not applied: the source names two possible subdomains, Security policy & risk or Privacy & data protection) |
| CA 11 | Management, the subdomain that owns `people-risk-reported-in-aggregate-only` (to confirm) | Business Support, Team & individual coaching | Aggregate-only policy for anonymised patterns | Published language (constraint) (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| CA 6 | Business Support | Decisions from review, 5 December 2026: Business Support facilitating its own disagreement, "parked, not decided". Now settled (applied) |
| CA 1 | Business Support | Consensus facilitation & escalation support: "earlier steps (direct discussion, renegotiation, conflict coaching)". Consensus facilitation should be named as the required step before escalation (applied) |
| CA 2 | Business Support | context-map.md design principle 3 and section 2 say "agreed outcomes" cross the wall. No outcome crosses (not applied: the text is in context-map.md, not in the domain map; left to the context-map cartographer) |
| CA 8 | Business Support | Any mention of a separate TMLU commitment mediation capability or journey stage (applied: the domain map has no mention of a separate TMLU commitment mediation capability or stage) |
| CA 9 | Business Support, Management, Product Team, Technical | "Who organizes the walks is an open question" still stands in one row. Walk cadence and participation are now settled (applied) (applied: business-support) (applied: product-team (no open question on the walks is listed in the Product Team domain map; its row is a decision)) |
| CA 13 | Management | Open question 2, whether Management Team members have TMLUs. Closed: they are agreed by consensus (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| CA 4 | `pt-management` | product-team/tools/operations/facilitation-and-mediation-requests.yaml and its contract | A person asks and AI only drafts. The team's operation is the request. Close the team's record when Business Support reports help ended (applied) |
| CA 3 | `pt-management` | product-team/knowledge-catalog/contracts/tmlu-review.md | "The team or a member" asks for coaching. Change to: only the member; the team may suggest (applied) |
| CA 12 | `pt-management` | product-team tmlu-record-keeping (entry, contract, tool) | Consensus before recording; legal hold needs no TMLU-steward approval (applied) |
| CA 8 | `pt-management`, `tech-team-management`, `mgmt-team-management` | Their catalog and tool files citing `bss:catalog/*/tmlu-commitment-mediation` | Cite `disagreement-mediation` instead (not applied by mgmt-team-management: no Team Management file cites it, nothing to change) (not applied by pt-management: no Product Team Management catalog or tool file cites it; only the Product Team graph and four journey review notes do) |
| CA 4 | `bss-service-management` | Service catalog and service request intake files | List consensus facilitation, conflict coaching, TMLU facilitation and walks as catalog services. Route requests. Offer facilitation to a new team at start-up |
| CA 12 | `bss-team-management` | business-support tmlu-record-keeping files; `own-tmlu-legal-hold-not-approved` | Legal hold needs no TMLU-steward approval |
| CA 6 | `bss-team-management` | business-support contracts escalation-to-management-team.md and consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md, and tools/operations/escalation-to-management-team.yaml | Stop using `bss.undecided.consensus-facilitation-of-own-team` |
| CA 9, 10 | `bss-team-management` | business-support cross-team-improvement-sharing and team-process-improvement | Offer includes "in use". Walk optional. `requires` becomes `triggers` |
| CA 5 | `bss-team-management`, `tech-team-management` | responsibility-allocation files | Needs identification precedes allocation |
| CA 12, 10 | `tech-team-management` | technical tmlu-record-keeping and cross-team-improvement-sharing | As for the other teams |
| CA 10 | `mgmt-team-management` | management/tools/operations/team-process-improvement.yaml (`list-process-changes`) | Remove `bss:role/improvement-walk-host` as a caller: only offered changes reach a walk (applied) |
| CA 13 | `mgmt-team-management` | New `mgmt:capability/member-tmlu-record-keeping` | Entry, specification, contract and tool design (not applied: the node is not yet in the graph and no decision sets its mode, provider or owning role, which the entry and tool design need; Legal other 20 and FA 19 tie the capability to ratification of the members' TMLUs, which CA 13 does not state in those words) |
| CA 9, 10 | `mgmt-team-management` | management cross-team-improvement-sharing | Offer includes "in use". `requires` becomes `triggers` (applied; the graph edge itself is the steward's) |
| CA 7 | `mgmt-strategy-governance` | TMLU procedures (tmlu-procedure-stewardship) | The review interval stays Governance's procedure content |
| CA 11 | `bss-data-management-security` | New policy in business-support/knowledge-catalog/policies/ | Write the one rule on what may be shown at a walk or shared as a pattern |
| CA 11 | `mgmt-human-resources` | management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md; retention-risk-review contract | The policy now binds anonymised pattern sharing (applied) |
| CA 15 | Owning agents of the billing service (`tech-architecture-standards`, `mgmt-finance-investor-relations`, `pt-product-development`) | technical/knowledge-catalog/contracts/billing-service-sourcing.md; management/knowledge-catalog/contracts/non-payment-service-stop.md | Carry the billing-service decision; nothing sits in Coaching & Advice |
| CA 19 | `tech-ai-agent-engineering`, `mgmt-shared-operations` | technical/knowledge-catalog/contracts/model-integration.md; model-provider-watch.md | AI model provider contract held by the Management Team, with its register; nothing sits in Coaching & Advice |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| All | `validate_catalog.py` and `validate_tools.py` could not be run: this session had no shell. The validators' rules were followed by reading them |
| CA 4, 9, 2 | Seven operations were added (two of them replacing renamed operations) and three removed (consensus facilitation, disagreement mediation, individual and team coaching, walks, suitability check). `permissions.yaml` and `access-capabilities.yaml` need `generate_tools.py`, a shared step |
| CA 8 | The `tmlu-commitment-mediation` entry, specification, contract and tool design are left in place. They must be deleted together with the graph node in Pass 2, or references and generated files break |
| CA 9 | AI may send walk invitations unattended, but the capability's AI-assisted mode forbids unattended commands. The tool design keeps a person present until the graph mode is reviewed |
| CA 4 | The "help has ended" report was added to consensus facilitation, conflict coaching, and individual and team coaching. The TMLU capabilities already record support ended. Other capabilities were not changed |
| CA 13 | Management Team members have TMLUs, but whether TMLU facilitation serves them, and the Technical Team, still has no context-map row |
| CA 11 | Business Support's rule is not written, so `bss.undecided.walk-shows-member-work` stays. What is kept of who took part in a walk is open |
| CA 2 | An unresolved-issue hand-over tells the Consensus facilitator that conflict coaching did not settle a matter. The decision says whether the people settled is never told on escalation. Whether that also binds inside Coaching & Advice is not decided |
| CA 6, 9 | No context-map row carries the walks to the Business Support Team's own Project management. CA 6 covers its coaching and TMLU facilitation, not the walks |
| CA 7 | "With no stop" is carried. The explanation is still reviewed after the effect, because the graph mode is AI-autonomous. Whether review comes before is left to the mode |
| CA 14, 16, 17, 18 | "Same as" rows; skipped as the brief requires |

## Pass 2: rows from other domains

Rows addressed to `bss-coaching-advice` in the other agents' "Other domains' files" sections. Paths are relative to `ontologies/business-support/`. The ` (applied)` / ` (not applied: ...)` marks were not written into the other agents' notes files: this run was told to edit only Coaching & Advice's own files and this notes file, so the main session should copy the outcome below into those rows.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-data-management-security` | DMS 16 | knowledge-catalog/{capabilities,specifications,contracts}/consensus-facilitation.* | Exception, scenario "A data owner asks for facilitation on a data problem it has not fixed" and guarantee 12: the owning team is facilitated only at its own request (applied) |
| `bss-financial-advisory` | FA other 17 | knowledge-catalog/*/mediation-suitability-screening.* | Not applied: conflicts with another recorded decision. FA other 17, Procurement Advisory other 11 and Management Strategy & Governance other 17 keep the fact and result of the check (including "not the applicable step") as process history, shown on escalation. Product Team Go-to-Market 19 says "nothing is kept of a mediation check". Pass 1 had read Coaching & Advice 2 as recording nothing. Files left as pass 1 left them (nothing recorded) |
| `bss-procurement-advisory` | Procurement Advisory other 11 | knowledge-catalog/*/mediation-suitability-screening.* | Not applied: the same conflict as FA other 17 |
| `bss-service-management` | Service Management 1 | knowledge-catalog/{capabilities,specifications,contracts}/external-coach-engagement.*; tools/operations/external-coach-engagement.yaml | Capacity as well as expertise. Business Support buys from its own team budget, within its limits, through sourcing advice, the contract and signature routing. Precondition 3 rewritten; input "That a provider is under contract" now comes from `bss:capability/signature-routing`. Scenario added. Rows and tool references for `bss.undecided.outside-coaching-buyer-and-budget` and `bss.undecided.outside-coaching-for-capacity-shortfall` removed; `record-need-scope` closed. Open questions 1 and 2 closed (applied) |
| `bss-service-management` | Service Management 2 | same files | The Self-management coach starts the engagement and the work coordinator only coordinates (entry Roles, guarantee 7, scenario). A provider that does not deliver returns the matter to the choice of remedy (guarantee 8, scenario, new output to `bss:subdomain/consensus-decisions-escalation`). Uses the existing code `bss.provider-unavailable.outside-coaching-provider-not-delivered`; no new code. Callers were already the Self-management coach only (applied) |
| `bss-service-management` | Service Management 3 | same files | Hand-over limited to the need the coached person agreed; hand-back limited to process history (sessions held, finished or not). Two scenarios; guarantee 6 rewritten; wall code now covers both directions (applied) |
| `bss-team-management` | TM6 | knowledge-catalog/{capabilities,specifications,contracts}/consensus-facilitation.* | Exception, scenario "A first TMLU a transferred member and the team cannot agree is mediated by a member outside the debate" and guarantee 11 (applied) |
| `bss-team-management` | TM14, TM16 | kaizen-and-gemba-walk-organization.*, team-coaching.*, tmlu-commitment-negotiation-support.* | Walks show only the process, and identify no member without that member's agreement (entry, scenario, guarantee 8, tool guarantees). Coaching offered on request and not built into every introduction (team coaching entry open question 2 closed, scenario step, contract guarantee 4). Own-team TMLU facilitation by a member not party cited. `bss.undecided.tmlu-facilitation-of-own-team` is used by no Coaching & Advice file (applied) |
| `mgmt-human-resources` | HR 17 | knowledge-catalog/{capabilities,specifications,contracts}/anonymised-pattern-sharing.*; tools/operations/anonymised-pattern-sharing.yaml | Patterns reach Organizational well-being only after a privacy check: exception, scenario, precondition 5, guarantee 7, hand-over operation. Which capability holds the check stays open (applied) |
| `mgmt-shared-operations` | SO15 | Unattended AI operations | Not applied: names no exact change. Coaching & Advice agrees. Its only unattended operations are in escalation readiness guidance and TMLU procedure guidance; neither has an irreversible effect or one outside Durion, and TMLU procedure guidance moves to approval before effect (Technical Team Management 11) |
| `mgmt-strategy-governance` | SG7, other 17 | knowledge-catalog/capabilities/escalation-process-history.md | "Starts when" now says it answers Escalated deadlock resolution's request, and the team supplies the steps Business Support never saw. The part of other 17 on keeping the suitability check is not applied (the conflict under FA other 17) (applied) |
| `pt-go-to-market` | GTM 19 | Mediation files | Not applied: "nothing is kept of a mediation check" conflicts with FA other 17, Procurement Advisory other 11 and Strategy & Governance other 17. The rest (minimum personal data, aggregates only) is already what Coaching & Advice's files say |
| `pt-management` | Management 9, 11, 13, 14 | tmlu-commitment-negotiation-support.*, escalation-readiness-guidance.* (and tool), consensus-facilitation.*, kaizen-and-gemba-walk-organization.*, disagreement-mediation.* | 9: input, scenario and guarantee 8 for the fact-only event that a facilitated first TMLU was recorded. 11: any member may ask for the check of remaining steps, and the Consensus facilitator may offer it after a failed facilitation (escalation readiness guarantee 9, consensus facilitation guarantee 13, scenarios). 13: the team's side declines coaching content offered for a walk (scenario). 14: never a go-between between teams; a complaint is pointed to Human Resources except where law puts the employer on notice (guarantees 12 and 13, two scenarios, open question 8 closed). Which laws put the employer on notice stays open (applied) |
| `pt-product-evolution` | PE 18 | knowledge-catalog/capabilities/kaizen-and-gemba-walk-organization.md | A walk's review sits in Team & individual coaching, not in Improvement outcome review. "Ends when" and open question 5 (applied) |
| `tech-team-management` | TM9 | business-support context-map.md; kaizen journey stage 1 | Not applied: both are shared files (context map, graph journey) for the cartographer and the knowledge steward. The TMLU facilitation row to the Technical Team is in `tech-team-management`'s context-map rows. No catalog file of Coaching & Advice changes |
| `tech-team-management` | TM11 | knowledge-catalog/{capabilities,specifications,contracts}/tmlu-procedure-guidance.* | A TMLU facilitator approves each explanation before it reaches the team: scenario rewritten, guarantee 7, entry "How it is done" and open question 8. The tool design is unchanged: its mode must equal the graph's (AI-autonomous). The mode change is listed under Graph changes needed (applied) |

### Open points (pass 2)

| Decision | Why it could not be carried through |
| --- | --- |
| FA other 17, Procurement Advisory other 11, Strategy & Governance other 17 against Go-to-Market 19 (and pass 1's reading of CA 2) | Recorded decisions disagree on what is kept of a mediation suitability check: the fact and result as process history, shown on escalation; or nothing. Needs the steward. It changes a specification's outcome (mediation suitability screening and escalation process history) |
| Strategy & Governance 7 against Coaching & Advice 1 | SG7 says direct discussion and consensus facilitation must come before escalation. CA 1 says only consensus facilitation is required and other earlier steps are information only. Escalation readiness guidance follows CA 1. Needs the steward; it changes a specification's outcome |
| Technical Team Management 11 | The tool design of TMLU procedure guidance keeps review after the effect until the graph's mode is changed (Graph changes needed). This row was added in pass 2, after the knowledge steward may have read this file |
| Management 14 | Which laws put the employer on notice of a complaint raised in conflict coaching, and what follows then, is not recorded (US federal and the states involved, which are not listed; Canada) |
| All | `validate_catalog.py` and `validate_tools.py` could not be run: no shell in this session. The validators' rules were checked by reading `scripts/validate_tools.py` (input and output parties, mode and approval rules) |
