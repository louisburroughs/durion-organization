---
id: mgmt:catalog/capability/strategic-theme-setting
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/strategic-theme-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Strategy; Team Management, Consensus decisions & escalation; Decisions from review, "How do the executives fit a Management Team that decides by consensus?"; open questions 3 and 6)
  - ontologies/management/domain-models/context-map.md (section 1, rows from Governance, Strategy and Existing investor relations; section 3, external parties and Product Teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Strategic theme setting

Sets the corporate themes and goals that the product portfolio and capital follow.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The operating model lists corporate strategy among what the Management Team retains (`mgmt:rag/organizational-operating-model`, "Management Team"); the domain map places it in Strategy.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (technology input to the corporate themes and goals); Portfolio steward (translation of the themes into portfolio priorities); Board member (board oversight of the corporate themes and goals).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: choosing the corporate themes and goals is accountable judgement by people; AI supplies analysis, options and drafts.

## Starts when

The strategy is due for renewal, or a material change in the market, investors or the portfolio calls it into question (trigger of the candidate journey `mgmt:journey/corporate-strategy-cycle`). In `mgmt:journey/people-strategy-and-workforce-planning` the capability is not started: its current themes and goals are taken in at stage 1.

## Ends when

The themes and goals are set and have passed on as the context maps state: strategic themes and goals to Product portfolio management, strategic priorities to Capital planning, and strategic themes to the Product Teams.

## What informs it

From the domain map and the context map: investors (investor feedback, from Existing investor relations), strategic partners (alliances, joint plans), large clients and key accounts (strategic account input) and industry analysts and associations (market intelligence). Each outside party connects through an anti-corruption layer (context map, External parties).

Decided (steward survey decisions, Strategy & Governance 2): each input reaches Strategy only through the domain that owns the relationship: investors through Existing investor relations; key accounts through their Product Team. An investor binds the strategy only through an agreement, a board seat or a vote. The vision and mission fold into theme setting, and the corporate measures are set before anything is submitted to the board.

## Exceptions

Settled by the maps:

- Themes and goals are set within the authority Governance grants (context map, Governance to Strategy, "Decision rights, approvals").
- Consensus is the rule for the Management Team's collective decisions, and Governance keeps the list of decisions that belong to the CEO or the CTO; the entries are those recorded in [Executive decision list](executive-decision-list.md) (open register mgmt-088). Setting the themes and goals is not on that list, and it is not in the board's reserved set: it is a consensus decision of the Management Team, which the board oversees (Strategy & Governance 1).

Not settled; each is an open question:

- The Management Team does not reach consensus on the themes and goals. Its deadlock route is recorded (Business Support coaches the team through it; if that does not resolve it, the matter may go to the CEO or the CTO). There is no weight test: every Management Team matter that coaching did not resolve may go to the CEO or the CTO; weight decides only who answers, as the executive decision list kept in Governance sets it, and a reserved matter needs both (The Board, P-10, fourth open register, 11 December 2026; mgmt5-079). On strategy the CEO answers (mgmt-085).
- A theme or goal is changed or withdrawn while an investment case, a capital allocation or a people strategy rests on it.

## Rules it depends on

No catalog policy or invariant covers this capability yet. It rests on statements in the maps, none of which has a catalog entry:

- "Strategy is set within the authority governance grants" (Management context map, section 1).
- "Consensus stays the rule, and Governance keeps the list of decisions that belong to the CEO or the CTO" (Management domain map, Governance).
- [Consensus decision making](consensus-decision-making.md) (Management Team, draft): how the team's collective decision is taken.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 1, "Intake of corporate themes, portfolio plans and funding envelopes".
- Also, in the graph, not taken through phase 5: `mgmt:journey/corporate-strategy-cycle` (stage 5), `mgmt:journey/portfolio-capital-allocation` (stage 1), `mgmt:journey/new-venture-to-running-team` (stage 2), `mgmt:journey/strategic-partnership-planning` (stage 1), `mgmt:journey/product-sale-or-spin-off` (stage 1) and `mgmt:journey/certification-and-external-audit` (stage 1).

## Specification

[`../specifications/strategic-theme-setting.feature`](../specifications/strategic-theme-setting.feature)

## Contract

[`../contracts/strategic-theme-setting.md`](../contracts/strategic-theme-setting.md) (draft)

## Open questions

1. *Settled* (Strategy & Governance 1): the Management Team's consensus. The graph still names the Chief executive officer as the accountable role; that is a role question, parked.
2. *Settled* (Strategy & Governance 1): the board oversees and does not approve.
3. *Settled* (Strategy & Governance 1): strategy is set by Management Team consensus outside the board's reserved set.
4. People strategy follows the corporate themes and goals (graph edge from `mgmt:capability/people-strategy` to Strategy), but no context-map row carries anything from Strategy to Talent acquisition. Reported as a hand-over with no row.
5. "Strategic themes and goals" (to Product portfolio management), "strategic priorities" (to Capital planning) and "strategic themes" (to Product Teams) are three wordings in the maps. Whether they are one fact or three is not recorded; the terms are in no glossary.
6. Whether a theme binds a Product Team. Themes are not among the constraints a team must accept as they are (Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations), and the Product Team map shows them only as coming "into the Product Team".
7. How often the themes and goals are renewed, and what counts as a "material change", is not recorded.
8. Which Management subdomain uses Business Support's analytics methods (Management domain map, open question 3; placed in Strategy until decided).
9. *Settled* (Strategy & Governance 2): the vision and mission fold into theme setting; the corporate measures stay in Corporate performance measurement and are set before board submission. In `mgmt:journey/corporate-strategy-cycle`, the vision-and-mission stage folds into this capability's stage (listed for the graph).
