---
id: bss:catalog/capability/kaizen-and-gemba-walk-organization
status: accepted
steward: bss:role/improvement-walk-host
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/kaizen-and-gemba-walk-organization]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Coaching & Advice, "Team & individual coaching"; Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?", "Who organizes the kaizen and gemba walks through which teams share process improvements?", "Which Coaching & Advice subdomain organizes the kaizen and gemba walks?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - bss:catalog/capability/team-process-improvement
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-047)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-066)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-116)
---

# Kaizen and gemba walk organization

Organizing and hosting the kaizen and gemba walks through which teams show each other their process improvements, leaving each team to decide what it improves and adopts (graph description).

## Where it sits

Subdomain **Team & individual coaching**, in the Business Support Team's **Coaching & Advice** domain ("Also organizing the kaizen and gemba walks through which teams share process improvements with each other", domain map). Two rows of the domain map's Decisions from review place it there: the walks are organized in Coaching & Advice, in Team & individual coaching. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the **Project management** subdomain of every team (Product Team: "participation in the walks, showing the team's own improvements and bringing back others'"; Management, Technical and Business Support Teams: "participation in the walks as a peer team"), and to **Service catalog & service levels** ("publication of the walks so teams know how to join or ask for one").

The context maps carry the walks to the other three teams: "Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way" (Business Support context map, Product Teams, Technical Team and Management Team sections), mirrored as "Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way" in the Product Team and Technical context maps and as "Business Support Team | Project management | ..." in the Management context map. The row carrying the walks to the Business Support Team's own Project management is decided and is drawn in the context maps: Business Support, Project management to Team & individual coaching, request for a walk, open host service, the same as the Two-way walk rows for the other teams (FINAL-SET.md, bss-066; open question 1).

## Roles

- **Accountable:** Improvement walk host (`bss:role/improvement-walk-host`).
- **Contributing:** Self-management coach (`bss:role/self-management-coach`): "Follow-up coaching for teams wishing to adopt an improvement seen on a walk".
- **Taking part, in `bss:journey/team-process-improvement` stage 4:** Business Support work coordinator (`bss:role/bss-work-coordinator`) and Management Team work coordinator (`mgmt:role/management-work-coordinator`), through each team's own Cross-team improvement sharing.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, secondary **AI-autonomous**; provider **in-house**. Reason given there: "Scheduling, invitations and logistics can run by AI within limits; hosting the walk between teams needs a person." Decided (steward survey, Coaching & Advice 9; FINAL-SET.md, bss-047): the primary mode stays AI-assisted, and `mode_secondary: ai-autonomous` stays, limited to sending invitations and settling logistics for a walk a person set up. A person still hosts and sets up the walk; no AI agent decides what is shown or adopted. The tool design drops "person present" for invitations and keeps review after effect (open question 6, closed).

## Starts when

- A team offers an improvement to show, or asks for a walk (steward survey, Coaching & Advice 9). Only process changes a team offers through its Cross-team improvement sharing reach a walk, once the team says the change is in use; "in use" is part of the offer, not a separate record (steward survey, Coaching & Advice 10). No cadence is needed for a walk to start.
- In `bss:journey/team-process-improvement`, stage 4, "Sharing through kaizen and gemba walks": the Business Support Team has carried out a process change it adopted by consensus, and it is available to show at a walk (`bss:catalog/contract/team-process-improvement`, guarantee 4).

## Ends when

The walk has been held: the teams that took part have shown each other their process improvements, and each takes back what it chooses, to decide for itself what to adopt (`bss:journey/kaizen-gemba-walk`, outcome "Teams have seen each other's improvements and each has decided for itself what to adopt"). Each team's decision is made in that team, not here. The review of a kaizen walk sits here, in Team & individual coaching, not in a Product Team's Improvement outcome review, which covers product improvements only (Product Team steward survey, Product Evolution 18). How the review is done is a later stage of the home journey and is not covered here (open question 5).

## Exceptions

Settled by a source:

- **Each team decides what it adopts; there is no central quality function.** The host, Team & individual coaching and AI decide, approve or rank no team's process change (domain map, Decisions from review; graph description "leaving each team to decide what it improves and adopts"; `bss:journey/kaizen-gemba-walk` stage 4, gap "There is no central quality function; adoption is each team's own decision").
- **A walk is a service, never a gate.** A team's process change, once its team has adopted it by consensus, stands and is carried out without waiting for a walk (context map, design principle "Enable, don't gate"; `bss:catalog/contract/team-process-improvement`, guarantee 1).
- **Hosting needs a person.** A person sets up and hosts the walk; AI may send invitations and settle logistics for it (graph mode reason; steward survey, Coaching & Advice 9).
- **A walk is optional.** A team may decline; its absence is not a failure (steward survey, Coaching & Advice 9).
- **A walk shows only the process.** No coaching content is shown, and nothing that identifies a member unless that member agrees (Business Support steward survey, Team Management 14). What was said in a coaching engagement stays behind the confidentiality wall (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`), and the policy also governs each team's own process-improvement and walk-sharing capabilities, whose side declines coaching content offered for a walk (Product Team steward survey, Management 13). Follow-up coaching after a walk is Team coaching, at the team's request.
- **What may be shown follows one rule.** Business Support's security and privacy policies hold one rule for every team: customer, personal and confidential material is withheld or redacted (steward survey, Coaching & Advice 11). The rule is sent to Team & individual coaching from Privacy & data protection (published language, constraint); Security policy & risk is a co-author for confidential material only (FINAL-SET.md, bss-062). The rule is not yet written.
- **What is kept of a walk.** For each walk Business Support keeps the offering team, the date, the process change shown, the host (by role) and the number of attendees. It keeps no list of attendee names and no member work (FINAL-SET.md, bss-116).

Not settled; each is an open question:

- What form a "walk" (a visit to where the work happens) takes for a remote US workforce (gap, `bss:journey/kaizen-gemba-walk` stage 2; open question 4).

## Rules it depends on

- [`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`](../policies/coaching-content-stays-behind-confidentiality-wall.md): nothing said in coaching is shown at a walk.
- [`pt:catalog/invariant/consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md): what a team takes back is adopted, if at all, by that team's own consensus, never by a vote; applied in each team, not here.

The decision "each team improves its own processes; there is no central quality function" is recorded in the four domain maps' Decisions from review and in no catalog entry (`bss:catalog/capability/team-process-improvement`, open question 6). No new policy was written here.

## Used by

- `bss:journey/team-process-improvement`, "Improving the team's own processes", stage 4, Sharing through kaizen and gemba walks. This entry, its specification and its contract were written for this use.
- Not taken through phase 5 for this capability: `bss:journey/kaizen-gemba-walk` (home journey; stages 1, 2, 3 and 5), `bss:journey/team-practice-harvest` (1), `bss:journey/anonymised-pattern-sharing` (5), `mgmt:journey/mgmt-process-improvement` (4), `pt:journey/team-process-improvement` (4), `tech:journey/team-process-improvement` (4).

## Specification

[`../specifications/kaizen-and-gemba-walk-organization.feature`](../specifications/kaizen-and-gemba-walk-organization.feature)

## Contract

[`../contracts/kaizen-and-gemba-walk-organization.md`](../contracts/kaizen-and-gemba-walk-organization.md) (draft). Cross-domain: [`../contracts/team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md`](../contracts/team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md), for the Management Team's Project management, the only other team this journey reaches.

## Personal data

None by design: a walk deals in teams and their process improvements, and personal material is withheld or redacted (steward survey, Coaching & Advice 11). No list of attendee names is kept, only their number (FINAL-SET.md, bss-116). Nothing is stored in this repository.

## Open questions

1. Closed (FINAL-SET.md, bss-066): the row is drawn, Business Support Project management to Team & individual coaching, request for a walk, open host service, the same as the Two-way walk rows for the other teams. Still not covered by a source: Coaching & Advice hosts a walk at which its own team is a peer. The like point for the Business Support Team's own disagreement, coaching and TMLU facilitation is settled (domain map, Decisions from review, 7 December 2026; steward survey, Coaching & Advice 6); hosting a walk is not named in it.
2. Closed (steward survey, Coaching & Advice 9): a team's offer or request starts a walk; no cadence is needed. The four domain maps still say "Who organizes the walks is an open question" in one row and answer it in a later row.
3. Closed (steward survey, Coaching & Advice 9): a walk is optional.
4. **The form of a walk for a remote US workforce** (gap, `bss:journey/kaizen-gemba-walk` stage 2).
5. **How a walk's usefulness is reviewed** (gap, `bss:journey/kaizen-gemba-walk` stage 5); not in this journey. Where it sits is closed: in Team & individual coaching (Product Team steward survey, Product Evolution 18).
6. Closed (FINAL-SET.md, bss-047): primary mode AI-assisted, `mode_secondary: ai-autonomous` limited to sending invitations and settling logistics for a walk a person set up; no change of primary mode.
7. Closed: which rule decides what is shown is Business Support's security and privacy rule (steward survey, Coaching & Advice 11), sent from Privacy & data protection (FINAL-SET.md, bss-062); not yet written. What is kept of who took part is closed (FINAL-SET.md, bss-116): the offering team, date, process change shown, host by role and number of attendees; no names, no member work.
8. **Publication of the walks** in the service catalog: the graph relates the capability to Service catalog & service levels; the context-map row between them carries "coaching and conflict coaching services" and does not name the walks.
9. **Role question, parked:** who holds the Improvement walk host role is for the Management domain map's open questions.
