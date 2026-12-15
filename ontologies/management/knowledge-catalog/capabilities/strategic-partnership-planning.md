---
id: mgmt:catalog/capability/strategic-partnership-planning
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/strategic-partnership-planning]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, Strategy & Governance 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 11)
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Strategy; Decisions from review, "Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed?", "How do the executives fit a Management Team that decides by consensus?", "Who owns trade compliance ...?"; open question 6)
  - "ontologies/management/domain-models/context-map.md (section 3, External parties: strategic partners; \"Anything leaving the company passes the disclosure gate in Governance and Compliance\")"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/strategic-partnership-planning)
  - ontologies/technical/domain-models/journey-map.md (tech:journey/research-partnership, stage 2)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:rag/organizational-operating-model
---

# Strategic partnership planning

Identifies and plans alliances with strategic partners in support of the corporate goals, up to the point a partnership is agreed.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map says corporate strategy is informed by strategic partners, and the context map connects strategic partners to Strategy, two-way, for alliances and joint plans ([policy](../policies/strategic-partnerships-planned-up-to-agreement.md), points 1 to 3). Screening the partner sits in Compliance, drafting and negotiation support in Business Support's Legal domain, and signature for the corporation in Governance.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`; assessment of technology partners and alliances); Portfolio steward (`mgmt:role/portfolio-steward`; fit of a partnership with the product portfolio).
- In `tech:journey/research-partnership`, stage 2, the Chief technology officer takes part, puts the request to the Management Team and records its answer (The Board, R-11, 11 December 2026); the CEO stays accountable for the capability as a whole; the Technology researcher (`tech:role/technology-researcher`) brings the research partnership in stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: AI can screen and profile partners, but approaching them and shaping an alliance depends on trust between people. (Here "screen" means profiling a partner's fit; it is not the sanctions and export screening that sits in Compliance.)

## Starts when

A potential strategic partner is identified, by Strategy or brought by a team or investor (trigger of `mgmt:journey/strategic-partnership-planning`). In `tech:journey/research-partnership` it is used at stage 2, "Alignment with strategic partnerships".

## Ends when

The partner's fit with the corporate goals is assessed and the opportunity is either taken forward to screening and negotiation of terms, or declined. The partnership counts as agreed only when it is signed for the corporation (journey outcome, stage 4); planning stops there, because running a strategic partner once a partnership is agreed is out of scope for now ([policy](../policies/strategic-partnerships-planned-up-to-agreement.md), point 4).

## Exceptions

Settled by the sources:

- Analysis, profiles and a draft plan are not an agreed partnership: nothing is agreed until the partnership is signed for the corporation (journey outcome; candidate mode).
- Running the partnership after it is agreed is not taken on here: out of scope for now (decision).
- Licensing Durion's intellectual property to the partner is not taken on: out of scope for now (same decision).
- A possible sanctions or export match on the partner is decided in Compliance, not here ([policy](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)).
- What is said or given to a potential partner about Durion leaves only after it passes the disclosure gate; internal plans and the portfolio model are never exposed directly ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 to 4).

Not settled; each is an open question:

- The partner is blocked in screening: what follows for the plan (open question 4).
- The partner withdraws, or negotiation fails, before signature.
- A partner brought by a Product Team, the Business Support or Technical Team, or an investor: no context-map row carries it to Strategy (open question 3).

## Rules it depends on

- [Strategic partnerships are planned in Strategy, up to the point a partnership is agreed](../policies/strategic-partnerships-planned-up-to-agreement.md) (Management Team, draft; new in this run).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [The trade-compliance programme and the screening sit in Compliance](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (Management Team, draft).
- [Contracts above a delegated signature limit are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft): the partnership is signed for the corporation at stage 4.
- [Code of conduct and conflict-of-interest rule set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft), where the decision to pursue is a consensus decision: points 4 to 8, the member with the stake declares it and stands aside (P-40 on what standing aside covers); its text is not yet published.
- No external constraint is stated: the RAG holds no source on what binds a Delaware (US) corporation entering an alliance (antitrust or competition rules on cooperation between companies, US federal or state; Canada's rules). See Open questions.

## Used by

- `mgmt:journey/strategic-partnership-planning`, stage 1, "Identification and fit assessment of the partner".
- `tech:journey/research-partnership`, stage 2, "Alignment with strategic partnerships" (not taken through phase 5 for this capability's side).

## Specification

[`../specifications/strategic-partnership-planning.feature`](../specifications/strategic-partnership-planning.feature)

## Contract

[`../contracts/strategic-partnership-planning.md`](../contracts/strategic-partnership-planning.md) (draft)

## Open questions

1. Settled (Strategy & Governance 1): the decision to pursue or decline a partnership is the Management Team's consensus; the graph's accountable role is still a candidate.
2. Settled (Talent Development 11; Q-084; mgmt4-052 and R-11, fourth open register, 11 December 2026): a research partnership needs the Management Team's agreement and a research agreement before anything is shared. It comes here as the Technical Team's "Request for the Management Team's agreement to a research partnership" from Research partnership coordination, naming the partner organisation only; the Chief technology officer (`mgmt:role/chief-technology-officer`) puts it to the Management Team and records the answer, which goes back on the same two-way row.
3. Settled in part (Strategy & Governance 2): a partner reaches Strategy only through the domain that owns the relationship (an investor through Existing investor relations, a key account through its Product Team); the context-map rows are not yet written. No context-map row carries a potential partner from a Product Team, the Business Support or Technical Team, or Existing investor relations into Strategy, or a partner from Strategy to Compliance (screening), Enterprise risk or Business Support's Contract support. Reported as hand-overs with no row.
4. What "blocked" in screening means for the plan, and whether negotiation may start while a match awaits Compliance's decision (also open in the screening entry).
5. *Settled* (Strategy & Governance 5): a partnership agreement, a corporate contract with no team limit, is signed through Above-limit contract signature. Whether the board approves a partnership: open only if the partnership is a company-level transaction in the board's reserved set (Strategy & Governance 1); otherwise it is the Management Team's consensus (open question 1).
6. What a partnership plan holds, and whether "alliances and joint plans" with partners feed Strategic theme setting as an input (the theme-setting contract takes them from the external party, "when there is any").
7. Personal data: a partner's profile may name contact persons, owners or representatives. Where that is held, for how long, and under which privacy rules is not recorded. Needs agreement from `bss-data-management-security`.
8. Outside evidence is missing: whether US federal or state antitrust or competition rules, and Canada's, bear on alliances between competitors, and on what may be shared with a partner. No law is stated here.
