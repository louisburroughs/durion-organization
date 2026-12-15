---
id: tech:catalog/capability/transfer-candidate-availability
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/transfer-candidate-availability]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review, "Who decides a transfer?" and "Who forms the first members of a new Product Team")
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture)
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-064)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, Availability)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29)
---

# Transfer candidate availability

Makes members who are ready available for selection by a Product Team or the Business Support Team, which decides the transfer. It lists; it selects nobody, moves nobody and decides no transfer.

## Where it sits

Subdomain **Advancement & transfer pathways**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Membership & hiring** of a Product Team and of the Business Support Team ("selection of the member"). The Technical Team context map carries "members available for selection" out to the Product Teams and to the Business Support Team; the Product Team context map mirrors the row (Membership & hiring, "Into the Product Team"); the Business Support context map has no such row (Open questions 6).

In the Management graph, Venture establishment (`mgmt:capability/venture-establishment`, Product portfolio management) relates to this subdomain as its "source of members available for transfer". Decided (C-29, 10 December 2026): a new row from Transfer candidate availability to Product portfolio management carries the same counts-and-consent view a selecting team is given, for forming a new team's first members or rebuilding a team that has lost most of its people. The row is for the cartographer to draw (Open questions 2).

## Roles

- **Accountable:** Talent pathway steward (`tech:role/talent-pathway-steward`).
- **Contributing:** Capability assessor (`tech:role/capability-assessor`): "Readiness evidence for the selecting team"; Chief technology officer (`mgmt:role/chief-technology-officer`): asks for and reads the view when forming or rebuilding a team, accountable on the Product portfolio management side; Portfolio steward (`mgmt:role/portfolio-steward`): contributes to asking for and reading the view (R-54).
- **The member concerned** confirms the profile before it is listed (graph mode reason). No role in the graph stands for a member.
- **In `mgmt:journey/new-venture-to-running-team`, stage 5:** the stage's roles are the Portfolio steward (`mgmt:role/portfolio-steward`), the Talent pathway steward, the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) and the Employment and separation officer (`mgmt:role/employment-and-separation-officer`). The Management graph also gives the Chief technology officer a contributing role in Venture establishment: "Selection of first members with technical skills".
- **On the receiving side:** Membership coordinator (`pt:role/membership-coordinator`) and Business Support membership coordinator (`bss:role/bss-membership-coordinator`) (Technical journey map, *Adjusting membership after a member is selected by another team*, stage 1; Product Team journey map, *Technical Team member selection*, stage 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, secondary mode deterministic; provider **in-house**. Reason given there: "AI can prepare the profile of a ready member; the member and a role confirm it before it is listed for selection."

Which steps the secondary deterministic mode covers is not recorded (Open questions 9).

## Starts when

- A readiness review finds a member ready to transfer (`tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, trigger and stage 1, "Making the member available for selection").
- A Product Team or the Business Support Team asks which Technical Team members are available for a need it has (`tech:journey/candidate-request-from-receiving-team`, stages 2 and 4).
- In `mgmt:journey/new-venture-to-running-team`, stage 5, "Forming of the first members", or when Product portfolio management rebuilds a team that has lost most of its people: Product portfolio management asks which members are available and is given the same view as a selecting team (C-29).

## Ends when

- The ready member is available for selection, with a profile the member and the Talent pathway steward have confirmed; or
- the asking team has the ready members that match its need, or knows that none is ready (`tech:journey/candidate-request-from-receiving-team`, outcome).

Outside this capability: the selection (the receiving team's), the hand-over of a selected member (Member transfer handover), the adjustment of the Technical Team's membership, and the report of outcomes and of members who stay unselected (Advancement and transfer reporting).

A listing ends when the readiness finding it rests on lapses (Technical steward survey, Talent Development 3: a finding lapses after a set period and needs a new review). When else a listing ends (on selection, on the member's withdrawal, on leaving the team) is not recorded (Open questions 5).

## Exceptions

Settled by a recorded decision:

- **Availability decides nothing.** The member must be selected by a Product Team or the Business Support Team ([policy](../policies/transfer-needs-selection-by-the-receiving-team.md)). A request to have a member assigned, placed or moved on availability alone is declined.
- **A person the Technical Team has declined is not marked unfit.** When the team declines a placed person (`tech:capability/placed-person-admission`), the decline limits the asking, not the person (leftover L2, 9 December 2026); the person's development plan continues where they are, and nothing about the decline is listed here as a fact about the person.
- **No member is listed who has not been found ready.** Readiness is judged in Readiness review against the published criteria (graph description of `tech:capability/readiness-review`); this capability does not judge it.
- **A finding renewed before it lapses counts as current** (The Board, K-22, 10 December 2026), so a member's wait can pass 12 months while the finding still stands.
- **No member is listed on a lapsed finding.** A readiness finding lapses after a set period and needs a new review (Talent Development 3); the period is 12 months (P-80, third open register, 10 December 2026, draft). A member whose finding has lapsed is not listed, and a listing resting on it ends. The transfer journeys start at the finding, so this capability is their first stage.
- **Forming or rebuilding a team.** When Product portfolio management forms a new Product Team's first members or rebuilds a team that has lost most of its people, it is given the same counts-and-consent view as a selecting team and selects; the member must agree (Human Resources 10). The view never replaces a running Product Team's own selection of members from the Technical Team, which sits in Membership & hiring (C-29, 10 December 2026, with `pt-management`'s condition). In Product portfolio management the Chief technology officer asks for and reads the view, accountable, with the Portfolio steward contributing (R-54, The Board, 10 December 2026).
- **Cover and redeployment are not decided.** A request for the view for cover of a product or for redeployment in a collective separation raises `tech.undecided.availability-for-cover-or-redeployment-not-defined` (third open register, tech3-038).

Not settled; each is an open question:
- The member does not confirm the profile, or does not want to be put forward (Open questions 4).
- A ready member stays unselected for a long time: handled in `tech:journey/unselected-ready-member`. Decided (tech-064): a ready member left unselected for long is one whose readiness finding still stands (not lapsed), who is listed as available here, and whom no team has selected for the whole of the set period; Advancement and transfer reporting gives the count to the Management Team, not by name. The period is 12 months, the same period after which a readiness finding lapses (P-80, third open register, draft).
- A listed member is no longer ready, or leaves the team (Open questions 5).

## Rules it depends on

- [A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft; written with this entry from the domain map's Decisions from review).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft): the receiving Product Team's selection is its own, by consensus.
- The safeguard this capability serves, "clear advancement and transfer criteria, so the Technical Team is neither a second-class team nor a permanent holding area" (Technical domain map, Talent Development), is called a *proposed* safeguard in the operating model, which is evidence and not policy. It has no catalog entry.

No rule in any catalog says what a profile holds, who may see it or for how long (Open questions 3).

## Used by

- `mgmt:journey/new-venture-to-running-team`, "Authorizing and establishing a new venture", stage 5, Forming of the first members. The specification and contract are written for this use and for the transfer journeys it rests on.
- Also, in the graphs, not taken through phase 5: `tech:journey/transfer-to-product-team` (stage 1), `tech:journey/transfer-to-business-support` (stage 1), `tech:journey/candidate-request-from-receiving-team` (stages 2 and 4), `tech:journey/unselected-ready-member` (stage 1), `tech:journey/membership-adjustment-after-transfer` (stage 1), `pt:journey/technical-team-member-selection` (stage 1), `mgmt:journey/collective-separation` (stage 2), `mgmt:journey/product-cover-arrangement` (stage 3), `mgmt:journey/product-team-rebuild` (stage 2) and `mgmt:journey/product-succession-or-retirement` (stage 5).

## Specification

[`../specifications/transfer-candidate-availability.feature`](../specifications/transfer-candidate-availability.feature)

## Contract

[`../contracts/transfer-candidate-availability.md`](../contracts/transfer-candidate-availability.md) (draft). Cross-domain: [`../contracts/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](../contracts/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md) (draft); [`../contracts/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md`](../contracts/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md) (draft, tech3-014).

## Personal data

That a member is ready, the readiness evidence and the profile are facts about an identifiable member. They are held where the work sits, in Advancement & transfer pathways, and never in this repository. A receiving team holds what it is shown once it is shown it; what it may keep about a member it does not select is not recorded.

No law is stated here. Which rules apply to passing an employee's assessment and development information between teams of one employer (US federal law first, then the states involved, which are not listed; Canada differs federally and by province) has no source in the RAG.

## Open questions

1. *Closed (C-29, 10 December 2026):* Product portfolio management selects when it forms a new Product Team's first members or rebuilds a team that has lost most of its people, from the same view a selecting team is given; the member must agree. `tech.undecided.availability-outside-receiving-teams` is retired. *Settled (R-54, The Board, 10 December 2026):* the Chief technology officer asks for and reads the view, accountable, with the Portfolio steward contributing.
2. *Closed (third open register, tech3-014):* the row from Advancement & transfer pathways to Product portfolio management is drawn in both maps, and its cross-domain contract and event are written as drafts. The Management side's consuming operation is still to be written by `mgmt-strategy-governance`.
3. **What a profile holds, who may see it and for how long.** "Readiness evidence for the selecting team" is the only wording (graph). Whether remaining development needs are shown before selection (they are handed over after it, in Member transfer handover) is not recorded.
4. **The member's say.** The graph's mode reason has the member confirm the profile before it is listed. Whether a member may decline to be put forward at all, for one team or for every team, is undecided (Technical journey map, *Answering a team's request*, stage 3, gap: "No capability covers asking a member whether they want to be put forward").
5. **When a listing ends,** and which role ends it: on selection, on the member's withdrawal, or when the member leaves the team. Decided for one case: a listing ends when its readiness finding lapses (Talent Development 3), 12 months after the finding (P-80).
6. **The Business Support side.** The Technical context map shows "members available for selection" out to the Business Support Team; the Business Support context map has no such row, and the Technical journey map records that `bss:capability/member-selection` does not mention members made available by the Technical Team.
7. **Use for cover, redeployment and retirement.** Four Management journeys use this capability (cover for a product, rebuilding a team, collective separation, a retired product's team). Rebuilding a team is decided (C-29; Exceptions), and the capability is `parallel_with` Product Team rebuilding (tech3-030, proposed edge). Cover and redeployment are not decided and raise `tech.undecided.availability-for-cover-or-redeployment-not-defined` (tech3-038); a retired product's team is not decided either. Their own gaps are open (whether Technical Team people may provide cover as individuals; whether affected people are offered places first). Not covered here.
8. **How a receiving team selects** from those available is not yet defined (Product Team journey map, gap).
9. **Which steps are deterministic** under the secondary mode is not recorded.
10. **Who holds the Talent pathway steward and Capability assessor roles.** *Closed (R-09, The Board, fifth open register, 11 December 2026):* holding the Talent pathway steward role is a responsibility given to a member in their TMLU after the team's consensus; the TMLU steward (`tech:role/tmlu-steward`) is accountable and the Consensus facilitator (`tech:role/consensus-facilitator`) convenes that consensus. Who may hold it (for example, whether the holder must be an experienced mentor) is policy content no source sets. Who holds the Capability assessor role is still parked in the Management domain map's open questions.
