---
id: bss:catalog/capability/kaizen-and-gemba-walk-organization
status: draft
steward: TBD
version: 0.1.0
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
---

# Kaizen and gemba walk organization

Organizing and hosting the kaizen and gemba walks through which teams show each other their process improvements, leaving each team to decide what it improves and adopts (graph description).

## Where it sits

Subdomain **Team & individual coaching**, in the Business Support Team's **Coaching & Advice** domain ("Also organizing the kaizen and gemba walks through which teams share process improvements with each other", domain map). Two rows of the domain map's Decisions from review place it there: the walks are organized in Coaching & Advice, in Team & individual coaching. A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the **Project management** subdomain of every team (Product Team: "participation in the walks, showing the team's own improvements and bringing back others'"; Management, Technical and Business Support Teams: "participation in the walks as a peer team"), and to **Service catalog & service levels** ("publication of the walks so teams know how to join or ask for one").

The context maps carry the walks to the other three teams: "Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way" (Business Support context map, Product Teams, Technical Team and Management Team sections), mirrored as "Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way" in the Product Team and Technical context maps and as "Business Support Team | Project management | ..." in the Management context map. No row carries the walks to the Business Support Team's own Project management (open question 1).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Improvement walk host (`bss:role/improvement-walk-host`).
- **Contributing:** Self-management coach (`bss:role/self-management-coach`): "Follow-up coaching for teams wishing to adopt an improvement seen on a walk".
- **Taking part, in `bss:journey/team-process-improvement` stage 4:** Business Support work coordinator (`bss:role/bss-work-coordinator`) and Management Team work coordinator (`mgmt:role/management-work-coordinator`), through each team's own Cross-team improvement sharing.

## How it is done

Candidate, from the graph: mode **AI-assisted**, secondary **AI-autonomous**; provider **in-house**. Reason given there: "Scheduling, invitations and logistics can run by AI within limits; hosting the walk between teams needs a person." Decided (steward survey, Coaching & Advice 9): AI may send invitations and settle logistics for a walk a person set up, and a person hosts; no AI agent decides what is shown or adopted. The primary candidate mode (AI-assisted) does not allow an unattended command, so the tool design keeps a person with AI until the mode is reviewed (open question 6).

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
- **What may be shown follows one rule.** Business Support's security and privacy policies hold one rule for every team: customer, personal and confidential material is withheld or redacted (steward survey, Coaching & Advice 11). The rule is not yet written.

Not settled; each is an open question:

- What form a "walk" (a visit to where the work happens) takes for a remote US workforce (gap, `bss:journey/kaizen-gemba-walk` stage 2; open question 4).
- What is kept of who took part (open question 7).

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

None by design: a walk deals in teams and their process improvements, and personal material is withheld or redacted (steward survey, Coaching & Advice 11). What is kept of which members take part is open (open question 7). Nothing is stored in this repository.

## Open questions

1. **No context-map row** carries the walks between Team & individual coaching and the Business Support Team's own Project management, though the graph relates them ("participation in the walks as a peer team") and the journey's stage 4 needs it. With it comes a point no source covers: Coaching & Advice hosts a walk at which its own team is a peer. The like point for a hiring disagreement is parked, not decided (domain map, Decisions from review, 5 December 2026).
2. Closed (steward survey, Coaching & Advice 9): a team's offer or request starts a walk; no cadence is needed. The four domain maps still say "Who organizes the walks is an open question" in one row and answer it in a later row.
3. Closed (steward survey, Coaching & Advice 9): a walk is optional.
4. **The form of a walk for a remote US workforce** (gap, `bss:journey/kaizen-gemba-walk` stage 2).
5. **How a walk's usefulness is reviewed** (gap, `bss:journey/kaizen-gemba-walk` stage 5); not in this journey. Where it sits is closed: in Team & individual coaching (Product Team steward survey, Product Evolution 18).
6. AI may send invitations and settle logistics for a walk a person set up (steward survey, Coaching & Advice 9). Open: whether the capability's mode is changed so those commands may run with no person present (the primary candidate mode, AI-assisted, does not allow it).
7. Which rule decides what is shown is closed: Business Support's security and privacy rule (steward survey, Coaching & Advice 11), not yet written. Open: what is kept of who took part.
8. **Publication of the walks** in the service catalog: the graph relates the capability to Service catalog & service levels; the context-map row between them carries "coaching and conflict coaching services" and does not name the walks.
9. **Role question, parked:** who holds the Improvement walk host role is for the Management domain map's open questions.
