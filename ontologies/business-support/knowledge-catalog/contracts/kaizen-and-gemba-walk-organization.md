---
id: bss:catalog/contract/kaizen-and-gemba-walk-organization
status: accepted
steward: bss:role/improvement-walk-host
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/kaizen-and-gemba-walk-organization
graph_nodes: [bss:capability/kaizen-and-gemba-walk-organization]
sources: [bss:catalog/capability/kaizen-and-gemba-walk-organization, bss:catalog/specification/kaizen-and-gemba-walk-organization, bss:catalog/contract/team-process-improvement, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13), ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-047), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-062), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-066), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-116), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-034, bss5-035)]
---

# Kaizen and gemba walk organization: capability contract

Promises every team that offers an improvement or asks for a walk a kaizen and gemba walk, organized and hosted by a person in Team & individual coaching, at which teams show each other their process improvements; and promises that a walk is optional for every team, that the walk decides, approves and ranks nothing, that each team decides for itself what to adopt, and that no process change waits for a walk. Written for `bss:journey/team-process-improvement`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for a walk | That a team asks for a walk to be held | Each team's Project management (steward survey, Coaching & Advice 9) | no | when the walk is not prompted by an offer |
| An improvement offered to show | A process change a team offers through its Cross-team improvement sharing, with the team's statement that the change is in use, which is part of the offer and not a separate record (steward survey, Coaching & Advice 10) | Each team's Project management, through its Cross-team improvement sharing (`bss:capability/cross-team-improvement-sharing`, `mgmt:capability/cross-team-improvement-sharing`; Business Support Team: no context-map row, open question 1) | no. Customer, personal and confidential material is withheld or redacted under Business Support's security and privacy rule (steward survey, Coaching & Advice 11) | when a team offers one |
| A checked anonymised pattern | A pattern that passed the stage 4 re-identification check, with the fact that it passed; shown at a walk as a theme from Business Support's coaching practice, not as a team's improvement, so precondition 2 is untouched (fifth open register, bss5-035) | Team & individual coaching (`bss:capability/anonymised-pattern-sharing`); same subdomain, so no context-map row | no | when the Improvement walk host offers a pattern as a theme for the walk |
| A team's taking part | That a team will take part in the walk, and as a peer team; taking part is optional (steward survey, Coaching & Advice 9) | Each team's Project management (graph `relates_to` edges, "participation in the walks as a peer team") | no. Which members take part is the team's; only the number of attendees is kept here, never their names (FINAL-SET.md, bss-116) | to plan the walk |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Walk plan | When and how the walk is held, and which improvements are shown | Improvement walk host; the teams taking part | no |
| Walk invitation | That a walk will be held, with its plan, so a team can take part | Each team's Project management; to the Management Team through `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks` | no |
| The walk | The walk itself: teams showing each other their process improvements | The teams taking part | no |
| That the walk was held | A fact about the walk: the offering team, the date, the process change shown, the host (by role) and the number of attendees; never a list of attendee names, member work or what any team then adopts (FINAL-SET.md, bss-116) | Held in Team & individual coaching; readable by the teams that took part | no |

What a team adopts is **not** an output of this capability. It is decided in that team (its Project management and Consensus decisions & escalation).

## Preconditions

1. A team has offered an improvement to show, or has asked for a walk (scenario "A team's offer or request starts a walk"; steward survey, Coaching & Advice 9). No cadence is needed for a walk to start.
2. An improvement is shown only when the team that made it has offered it through its Cross-team improvement sharing and said that the change is in use (scenario "Only what a team offers reaches a walk"; steward survey, Coaching & Advice 10; made true by the team's Cross-team improvement sharing).
3. A pattern from Business Support's coaching practice is put in a walk plan only after it has passed the re-identification check in Data protection impact checks (stage 4 of `bss:journey/anonymised-pattern-sharing`; scenario "A pattern is shown at a walk only after the privacy check"; fifth open register, bss5-034 and bss5-035). Made true in `bss:capability/data-protection-impact-checks`.

## Guarantees

1. The walk is organized and hosted, and the teams that take part show each other their process improvements (scenario "A walk is held and each team decides for itself what to adopt").
2. Each team takes back what it chooses and decides for itself, by its own consensus, what to adopt; the Improvement walk host, Team & individual coaching and AI decide, approve, reject or rank no team's process change. There is no central quality function (scenarios "A walk is held and each team decides for itself what to adopt" and "There is no central quality function"; domain map, Decisions from review).
3. A person sets up and hosts the walk; AI may send invitations and settle logistics for a walk a person set up, with no person present when it sends them and with review after the effect (secondary mode ai-autonomous, limited to that), and decides nothing about what is shown or adopted (scenario "A person hosts and AI only helps with scheduling, invitations and logistics"; graph mode reason; steward survey, Coaching & Advice 9; FINAL-SET.md, bss-047).
4. A walk is never a condition: a process change a team has adopted by consensus stands and is carried out without a walk, and no approval from Team & individual coaching is needed (scenario "A process change does not wait for a walk"; context map, design principle "Enable, don't gate"; `bss:catalog/contract/team-process-improvement`, guarantee 1).
5. Nothing said in a coaching engagement is shown at a walk (scenario "Nothing said in coaching is shown at a walk"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
6. A walk is optional: a team may decline an invitation, and its absence is not a failure (scenario "A team may decline a walk"; steward survey, Coaching & Advice 9).
7. What is shown at a walk follows one rule in Business Support's security and privacy policies, the same for every team: customer, personal and confidential material is withheld or redacted (steward survey, Coaching & Advice 11). The rule is not yet written.
8. A walk shows only the process: no coaching content, and nothing that identifies a member unless that member agrees; coaching content offered for a walk is declined on the offering team's side (scenarios "A walk shows only the process and identifies no member without that member's agreement" and "A team declines coaching content offered for a walk"; Business Support steward survey, Team Management 14; Product Team steward survey, Management 13).

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A walk is to be planned and no team has offered an improvement or asked for a walk | `bss.not-ready.no-walk-due-or-improvement-offered` | No walk is planned | A team offers an improvement or asks for a walk |
| The host, or AI, is asked to approve, reject or rank a team's process change, or to decide what a team adopts | `bss.declined.walk-adoption-stays-with-each-team` | Nothing is decided for the team (guarantee 2) | The team decides by its own consensus |
| Something said in a coaching engagement is proposed for showing at a walk | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | It is not shown (guarantee 5) | The team shows only what it chooses of its process improvements |
| *Proposed.* It must be known what form a walk takes for a remote workforce | `bss.undecided.walk-form-for-remote-teams` | No form is assumed | Stop and raise the open question (open question 4) |
| An improvement to be shown, or the record of who took part, would show customer, personal or confidential material, or an individual member's work | `bss.not-permitted.walk-material-withheld` (replaces `bss.undecided.walk-shows-member-work`, FINAL-SET.md, bss-116) | Nothing naming a member is shown or recorded without that member's agreement; the material is withheld or redacted (guarantees 7 and 8) | The team withholds or redacts it |
| *Proposed.* A pattern without a passed check is to be put in the walk plan | `bss.not-permitted.pattern-not-checked-for-walk` (*Proposed* shape; fifth open register, bss5-035) | It is not put in the plan (precondition 3; guarantees 5 and 8 stand) | The host sends it to the stage 4 check, or leaves it out |

A team that declines a walk is not an error (guarantee 6).

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2, in that each team adopts by its own consensus; applied in the team, not here.
- Domain maps, Decisions from review, "Each team improves its own processes ... There is no central quality function": guarantee 2; error `bss.declined.walk-adoption-stays-with-each-team`. Not a catalog entry of its own (`bss:catalog/capability/team-process-improvement`, open question 6).
- Context-map design principle "Enable, don't gate": guarantees 4 and 6. Not a catalog entry of its own.
- Business Support's security and privacy rule on what may be shown or shared (steward survey, Coaching & Advice 11): guarantee 7. Not yet written; it is sent to Team & individual coaching from Privacy & data protection (FINAL-SET.md, bss-062).

## Related capabilities

Edges to capabilities of `bss:journey/team-process-improvement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | A team's offer starts a walk (steward survey, Coaching & Advice 9 and 10). Replaces the earlier `requires`: a walk is optional, so sharing does not depend on one |
| `mgmt:capability/cross-team-improvement-sharing` | triggers | `bss:capability/kaizen-and-gemba-walk-organization` | The same decision. Replaces the earlier `requires` |
| `bss:capability/team-process-improvement` | precedes | `bss:capability/kaizen-and-gemba-walk-organization` | Stage 3 before stage 4: a carried-out change is available to show at a walk (`bss:catalog/contract/team-process-improvement`, guarantee 4). Not `requires`: a walk is held for other teams' improvements too (precondition 1), and a change does not wait for a walk (guarantee 4) |

## Links

- Capability entry: [`../capabilities/kaizen-and-gemba-walk-organization.md`](../capabilities/kaizen-and-gemba-walk-organization.md)
- Specification: [`../specifications/kaizen-and-gemba-walk-organization.feature`](../specifications/kaizen-and-gemba-walk-organization.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?"; the same rows in the Management, Product Team and Technical domain maps.
- Cross-domain contracts it relies on: [`team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md`](team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md) (Management Team). The rows to the Product Teams and the Technical Team are not used by this journey; their contracts wait for a journey that crosses them.

## Open questions

1. Closed (FINAL-SET.md, bss-066): the row is drawn, Business Support Project management to Team & individual coaching, request for a walk, open host service. Coaching & Advice then hosts a walk at which its own team is a peer (entry, open question 1).
2. Closed: a team's offer or request starts a walk; no cadence is needed (steward survey, Coaching & Advice 9).
3. Closed: a walk is optional (steward survey, Coaching & Advice 9).
4. The form of a walk for a remote US workforce (entry, open question 4).
5. Closed (steward survey, Coaching & Advice 9; FINAL-SET.md, bss-047): AI may send invitations and settle logistics for a walk a person set up, and a person hosts. The primary mode stays AI-assisted; the secondary mode ai-autonomous is limited to invitations and logistics; the tool design drops "person present" for invitations and keeps review after effect.
6. Closed: which rule decides is Business Support's security and privacy rule (steward survey, Coaching & Advice 11), sent from Privacy & data protection (FINAL-SET.md, bss-062); the rule is not yet written. The record of who took part holds the offering team, date, process change shown, host by role and number of attendees, and no names (FINAL-SET.md, bss-116).
7. How the walks are published in the service catalog (entry, open question 8).
