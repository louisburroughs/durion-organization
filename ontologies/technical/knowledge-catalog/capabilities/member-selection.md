---
id: tech:catalog/capability/member-selection
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/member-selection]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-member-selection
  - mgmt:catalog/specification/common-member-selection
  - mgmt:catalog/contract/common-member-selection
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 7)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 1)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-044)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-04)
---

# Member selection

Choosing who joins the Technical Team as one of its own members.

This is a **binding entry**: the capability fills a slot of the common shape *Hiring a team member*, and the slot's files govern. Only what is particular to the Technical Team is written here.

## Where it sits

Subdomain **Membership & hiring**, in the Technical Team's **Team Management** domain ("Selecting and hiring the team's own members within corporate personnel and budget procedures", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Business Support's Candidate screening support ("preliminary candidate screening").

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** Talent pathway steward (`tech:role/talent-pathway-steward`), "Input on mentor and capability needs for the selection"; Consensus facilitator (`tech:role/consensus-facilitator`), "Facilitation of the team's consensus on whom to select".
- **Deciding:** the Technical Team's members.

## How it is done

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "The team chooses whom it will work with by consensus; trust, fit and accountability for a selection decision rest with people."

## Fills the slot

`tech:capability/member-selection` `is_a` `mgmt:capability/common-member-selection` (graph). The slot's entry, specification and contract are written once, in the Management catalog, and **they govern**; this entry adds no rule and has no specification or contract of its own. Its tool design, [`member-selection.yaml`](../../tools/operations/member-selection.yaml), written against the slot's contract, holds only the team's two requests to Business Support, for candidate screening and for hiring-practice training, with the team's own events; the Membership coordinator calls them after the team's consensus to ask (fifth open register, tech5-044 A, bss5-026; R-04):

- Entry: [Member selection (common)](../../../management/knowledge-catalog/capabilities/common-member-selection.md)
- Specification: [`common-member-selection.feature`](../../../management/knowledge-catalog/specifications/common-member-selection.feature)
- Contract: [`common-member-selection`](../../../management/knowledge-catalog/contracts/common-member-selection.md)

## This team's bindings

- **"The team"** is the Technical Team; the selected person becomes one of its own members.
- **The team's membership role** (accountable) is the Membership coordinator (`tech:role/membership-coordinator`).
- **The team's consensus role** (contributing: the team's selection decision) is the Consensus facilitator (`tech:role/consensus-facilitator`).
- **A contributing role the slot does not name:** the Talent pathway steward (`tech:role/talent-pathway-steward`), for mentor and capability needs. It is a role edge in the graph, not a recorded difference of the journey.
- **Capabilities it meets in `tech:journey/member-hiring`** (graph):
  - stage 6 (`selection`), used with it: [Consensus decision-making](consensus-decision-making.md), which fills Consensus decision-making (common), and the team's own addition [Conduct and conflict-of-interest application](conduct-and-conflict-of-interest-application.md);
  - stage 7 (`employment`): [Hiring within corporate procedures](hiring-within-corporate-procedures.md) `requires` this capability (typed edge in the graph: the hand-over carries the team's selection). Unlike the Product Team, where one capability fills both slots, the Technical Team has two.
- **Not bound here:** the capabilities of stages 4, 5, 7 and 8 that the shape shares (Business Support's and the Management Team's) are used as the shape lists them.

## Recorded differences

One touches the stage this capability is used in; none changes the capability itself. In the `props.deviations` of `tech:journey/member-hiring`:

- `add-capability`, stage `selection`: `tech:capability/conduct-and-conflict-of-interest-application`. Reason: "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026."

## Used by

- `tech:journey/member-hiring`, "Hiring a Technical Team member", stage 6, Selection of the new member.
- `tech:journey/mentor-capacity`, stage 4, and `tech:journey/graduate-and-developing-employee-placement` (journey map; neither taken through phase 5 yet).

## Open questions

1. The slot's open questions hold for this team as written there (who interviews and what record is kept, whether the team may keep looking, lawful selection criteria, who tells the candidates not selected). *Settled (The Board's escalation answers E-0, E-2 and K-04, 10 December 2026, `open-register-3/REVISIT.md`; they supersede open register tech-066):* after Business Support's consensus facilitation a selection the team cannot agree goes to the Management Team, whose input on a hiring decision goes back to the team: the team must still reach consensus, and the Consensus facilitator records the decision (E-3). A team never sends a matter to the board of directors. Settled (The Board, K-04, 10 December 2026): with no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. The wording matches C-32 as E-2 keeps it (pt3-009).
2. **How candidates and the screened shortlist reach the team.** The graph relates this capability to Business Support's Candidate screening support, and the journey uses Business Support's sourcing, intake and screening at stages 4 and 5; the Technical Team's context map has no row between Membership & hiring and those subdomains. The journey records as a gap whether the team posts and sources candidates itself (`tech:journey/member-hiring`, stage 4).
3. **Mode.** The slot has no mode. This filler is human-only, as Business Support's is, and the Product Team's is AI-assisted (the slot's difference 5). Business Support's version carries a guarantee that no AI agent selects, ranks or rejects a candidate; the common contract carries none, so nothing in a catalog states it for this team. Whether it should is for the steward.
4. **A member with a personal stake in a candidate.** *Settled for the Technical Team until Governance's conflict-of-interest rule is recorded (Team Management 7, 7 December 2026):* the member who declares an interest stands aside and the others select; if too few remain to reach consensus, the failed-hiring route applies (Business Support's consensus facilitation, then the Management Team, whose input on a hiring decision goes back to the team; E-0 and E-2). See [Conduct and conflict-of-interest application](conduct-and-conflict-of-interest-application.md), guarantee 7 of its contract. The slot still stops on it (`mgmt.undecided.personal-stake-in-decision`) until its own files carry the decision.
5. **Selection, placement and admission.** *Settled (Talent Development 7; Management steward survey, Human Resources 8; conflict 7, 9 December 2026):* the order is employment, then the role holder decides the placement, then the Technical Team admits the person by consensus ("admission to the team", not selection), then graduate intake and onboarding; a placed person needs no further team selection and admission carries no comparison of candidates, so this capability is not run again for the person, and a hire the team selected itself skips placement. The admission is a whole-team consensus decision ([Consensus decision-making](consensus-decision-making.md)). Admission by consensus is not a "further selection" in the sense of Human Resources 8. Still open: which capability in Membership & hiring records the admission (the graph names none, and `tech:journey/graduate-and-developing-employee-placement` still uses this capability at its admission stage; whether to name one is for this team and The Board). *Settled (open point 1, 9 December 2026):* a declined placement returns to the capability that decided it, `mgmt:capability/technical-team-placement` (Talent acquisition), as an uncompleted placement. The role holder decides again: another placement, or the person stays where they are. The person's employment is unchanged, and Employment & separation holds the record only. The Technical Team records the decline as its own decision, with a team-level reason and no comparison of people. No applicant record is created, and the person is not put on a Technical journey on a decline. A further placement into the team is a new admission consensus, not an appeal; there is no waiting period, and the ask must state what changed (P-73, 10 December 2026; see [Placed person admission](placed-person-admission.md)).
6. **Role question, parked:** who holds the Membership coordinator role is for the Management domain map's open questions.
