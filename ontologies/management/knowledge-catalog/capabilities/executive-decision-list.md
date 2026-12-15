---
id: mgmt:catalog/capability/executive-decision-list
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/executive-decision-list]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Governance row; Decisions from review; open question 6)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - mgmt:catalog/capability/reserved-authority-definition
  - mgmt:catalog/capability/consensus-decision-making
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-088)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-060)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
---

# Executive decision list

Keeps and publishes the list of decisions that belong to the CEO or the CTO, so that everything not on it stays a consensus decision of the Management Team.

The list names kinds of decision and the executive role they belong to. It takes none of those decisions, and it is not the definition of what is reserved to the Management Team as against the other teams: that is [Reserved authority definition](reserved-authority-definition.md), which the list stands beside (Management glossary, "Executive decision list").

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The Governance row of the Management domain map: "Governance keeps the list of decisions that belong to the CEO or the CTO."

The graph relates the capability to two subdomains in other Management domains:

- **Consensus decisions & escalation** (Team Management): "consensus decisions on everything that is not on the list".
- **Employment & separation** (Human Resources): "investigation of a complaint whose outcome the list gives to an executive".

No context-map row carries the list to either (see Open questions, 5).

## Roles

- **Accountable:** Corporate secretary (`mgmt:role/corporate-secretary`).
- **Contributing:** Chief executive officer (`mgmt:role/chief-executive-officer`), "Proposal of the decisions named for the CEO"; Chief technology officer (`mgmt:role/chief-technology-officer`), "Proposal of the decisions named for the CTO"; Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), "Application of the list when framing team decisions".
- **In the journeys:** the Governance rules steward (`mgmt:role/governance-rules-steward`) at stage 1 of *Making a Management Team decision by consensus*; the board member (`mgmt:role/board-member`) at stages 3 and 5 of *Handling a complaint about a Management Team member*.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with a deterministic secondary mode; provider **in-house**. Reason given there: "AI can maintain the list from recorded decisions and publish it by rule; each change needs approval as it alters authority."

## Starts when

One of these (each from a candidate journey):

- A matter is brought to the Management Team and it must be known whether it is a consensus decision or a named executive decision (`mgmt:journey/mgmt-consensus-decision`, stage 1).
- The Management Team or the board proposes that a decision should belong to the CEO or the CTO, or no longer should (`mgmt:journey/executive-decision-list-change`, stage 1).
- The board has decided to set, change or fill a C-level role (`mgmt:journey/c-level-role-change`, stage 4).
- A complaint about a Management Team member is to be routed, or its outcome decided (`mgmt:journey/management-member-complaint`, stages 3 and 5; `mgmt:journey/management-member-complaint-investigation`, stage 5).

## Ends when

- For a matter: it is known whether the matter is on the list, and so whether it belongs to a named executive or stays a consensus decision.
- For a change: the change is decided, the updated list is approved and published (`mgmt:journey/executive-decision-list-change`, outcome "The executive decision list is updated, approved and published"), or the proposed change is declined and the list in force stands. Recording the change in the corporate records is [Corporate records keeping](corporate-records-keeping.md); announcing it is [Internal corporate announcements](internal-corporate-announcements.md) (same journey, stage 3).

## Exceptions

Settled by a source:

- **A matter not on the list stays a consensus decision.** "Consensus stays the rule" (Management domain map, Decisions from review).
- **The outcome of a complaint about a member below C-level** is decided by the C-level executives; **a complaint about a C-level executive** is decided by the board and is not on the list (same, "Who decides the outcome of a complaint about a Management Team member?").
- **A deadlock is not a listed decision.** The CEO or the CTO decides a deadlock only after Business Support's coaching has not resolved it; that is [Own-deadlock handling](own-deadlock-handling.md), not this list (same, "How are the Management Team's own deadlocks resolved?").

- **The board approves a change to the list**, because the list defines reserved authority; the Management Team decides the change by consensus first (steward survey decisions, Team Management 12; Strategy & Governance 1).
- **Each entry names the executive or executives it belongs to**: the CEO and the CTO jointly for the outcome of a complaint about a member below C-level, a termination, and the reserved debt, equity and sale of the company (mgmt-088, mgmt-085). An executive who is a party to the matter steps aside (Team Management 12).
- **A claim decision above a delegated limit** (to pursue, settle or withdraw a claim, or agree an agency penalty) is the CEO's once it is added to the list in Governance; until the change is decided and approved, it is not on the list in force (Risk & Compliance 13). The board decides material matters.
- **A matter found on the list** is handed to the executive the list names, and the consensus journey ends for the team; the version of the list in force when the matter was checked holds (Team Management 13).

Settled by the open register (9 December 2026):

- **The list holds the decisions recorded and no others** (mgmt-088): the outcome of a complaint about a member below C-level (CEO and CTO jointly); the CTO's agreement to a shared vendor's risk assessment and exit plan; the CTO's agreement to a standard; the subjects on which the CEO's or the CTO's answer settles a Management Team deadlock; a termination (both); and binding emergency decisions by domain. Everything else outside the board's reserved set is decided by Management Team consensus. A later addition needs a recorded decision and the board's approval.
- **Classification of the own-deadlock subjects** (mgmt-085, Option A): it is kept on this list in Governance and the board approves a change. Technical matters (the CTO settles) are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals; strategy and product direction (the CEO settles); people and hiring: on opening a vacancy the answer binds (L-29a), on choosing a candidate it is direction only (L-29); the reserved debt, equity and sale of the company (both, no tie-breaker); finance and sales (direction only), which include a team's pricing or contract above the limit. A matter that fits no subject, or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement), is direction only and is never a tie-break inside the team.
- **A founder is not hired** (open register 2, mgmt2-011, Board answer 1): when a founder leaves, the board appoints the successor CEO or CTO, and the appointment sits in Governance; the Management Team's hiring journey (`mgmt:journey/mgmt-member-hiring`) assists and gives the board its view, and the board, not the team, appoints. The list follows the appointment as it follows any board decision on a C-level role (`mgmt:journey/c-level-role-change`, stage 4; open question 7). Confirmed by The Board on 10 December 2026 (Confirmation 1): the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints (Governance); the appointee then joins through the usual new-hire intake. To be checked against the founding documents once they are in the RAG.
- **The reserved set is a decision list, not separate policy content** (open register 2, mgmt2-060): the classification is kept on this list in Governance and the board approves a change. Which matters are reserved stays policy content (mgmt2-061) and is not answered here. There is no weight test for the Management Team's own deadlocks: every matter that coaching did not resolve may go to the CEO or the CTO, and weight decides only who answers, as this list sets it (The Board, P-10, fourth open register; mgmt5-079). A matter on this list, or a reserved matter, is referred as the list says, not treated as a deadlock (The Board, C-01, fifth open register, 11 December 2026).
- **An emergency that touches both the CEO's and the CTO's domains** (mgmt-087): each decides the part in their own domain and they decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision. If they cannot agree in the time the emergency allows, the shared part goes to the board, the tie-breaker for the founder-level pair (the C-suite may have tie-breakers, teams may not). the board is told at once through [Board reporting](board-reporting.md). If one executive is unavailable, the other acts, as recorded.

Not settled; each is an open question:

- Who decides a single-executive entry when that executive is a party to the matter: Team Management 12 says the party steps aside, but names a replacement only for the joint complaint outcome.

## Rules it depends on

- [The Management Team decides by consensus unless a decision is on the executive decision list](../policies/consensus-unless-on-the-executive-decision-list.md) (draft; written with this entry from the domain map's Decisions from review).
- [Code of conduct and conflict-of-interest rule set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (draft): the conflict-of-interest rule applies to a listed decision as to any other ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8: the member with the stake declares it and stands aside; P-40 on what standing aside covers); its text is not yet published.
- No external constraint is linked. What Delaware law (US, for the entity), the corporate documents or the board's resolutions give to officers is not in the RAG.

## Used by

- `mgmt:journey/mgmt-consensus-decision`, stage 1, "Check whether the matter is a consensus decision or a named executive decision".
- `mgmt:journey/executive-decision-list-change`, stage 1, "Proposal of the change", and stage 3, "Recording and publication of the list".
- `mgmt:journey/c-level-role-change`, stage 4, "Update of the executive decision list".
- `mgmt:journey/management-member-complaint`, stage 3, "Routing to the investigator", and stage 5, "Decision on the outcome".
- `mgmt:journey/management-member-complaint-investigation`, stage 5, "Passing of findings to the C-level executives".

## Personal data

None in the list: it names kinds of decision and roles, never people. A matter checked against the list is named by its kind. A complaint and its findings stay in Governance (intake) and Employment & separation (investigation); they never enter the list.

## Specification

[`../specifications/executive-decision-list.feature`](../specifications/executive-decision-list.feature)

## Contract

[`../contracts/executive-decision-list.md`](../contracts/executive-decision-list.md) (draft)

## Open questions

1. *Settled* (9 December 2026, open register mgmt-088): no other decisions are on the list than the recorded ones (see Exceptions); open question 6 of the domain map is closed apart from the both-domains emergency, which mgmt-087 settles. A later addition needs a recorded decision and the board's approval.
2. *Settled* (Team Management 12): the Management Team decides a change by consensus and the board approves it.
3. *Settled* (Team Management 12, widened by mgmt-088 and mgmt-085): each entry names the executive or executives it belongs to; the joint entries are the outcome of a complaint about a member below C-level, a termination, and the reserved debt, equity and sale of the company.
4. *Partly settled* (Team Management 12): an executive who is a party steps aside. For the joint entry the other executive decides; for a single-executive entry, who decides in its place is not recorded.
5. **No context-map row** carries the list from Governance to the Management Team's Consensus decisions & escalation, or to Employment & separation. Both are relations in the graph only.
6. **Keeping the list and the reserved-authority definition consistent** is not recorded (Reserved authority definition, open question 6).
7. **What the board's decision on a C-level role does to the list** (`mgmt:journey/c-level-role-change`, stage 4): whether a listed decision follows the role or must be decided again is not recorded.
8. **Law** (Delaware, US, for the entity; then Canada if Durion has a Canadian entity or officers): what the bylaws or the board must give to an officer for a decision to belong to that officer is not in the RAG.
9. **Role question, parked** (Management domain map, open question 7): who holds the corporate secretary role.
