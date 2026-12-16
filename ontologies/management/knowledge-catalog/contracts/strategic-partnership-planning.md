---
id: mgmt:catalog/contract/strategic-partnership-planning
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/strategic-partnership-planning
graph_nodes: [mgmt:capability/strategic-partnership-planning]
sources:
  - mgmt:catalog/capability/strategic-partnership-planning
  - mgmt:catalog/specification/strategic-partnership-planning
  - mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/contract/strategic-theme-setting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, Strategy & Governance 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-052)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-11)
---

# Strategic partnership planning: capability contract

Promises the Management Team, and those who screen, negotiate and sign a partnership after it, that a potential strategic partner is assessed against the corporate goals and taken forward or declined, that nothing short of a partnership signed for the corporation is passed on as an agreed partnership, and that nothing about Durion reaches a potential partner without passing the disclosure gate.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Corporate themes and goals | The themes and goals the partnership is to serve | Strategy (`mgmt:capability/strategic-theme-setting`) | no | always |
| Potential strategic partner | Which organization is a potential partner, and why | Strategy; or brought by a team or an investor. *Proposed:* Open: no context-map row carries a partner from a team or from Existing investor relations | *Proposed:* Open: the profile may name the partner's contact persons, owners or representatives (entry, open question 7) | always |
| Alliances and joint plans | What the partner proposes or plans with Durion | External party: strategic partners, through an anti-corruption layer | *Proposed:* Open, as above | when there is any |
| Technology assessment | How a technology partner or alliance fits Durion's technology | Chief technology officer | no | for a technology partner |
| Portfolio fit | How the partnership fits the product portfolio | Portfolio steward (Product portfolio management) | no | always |
| Decision to pursue or decline | That the partnership is to be pursued, or declined | The Management Team's consensus (Strategy & Governance 1) | no | always, before the plan is taken forward |
| Clearance at the disclosure gate | That what is to be given to the partner about Durion has passed the gate | Governance and Compliance | no | before anything about Durion is given to the partner |
| Request for the Management Team's agreement to a research partnership | The partner organisation (no person), the research question and agenda item, why a partner is needed, the material to be shared, and a statement that nothing runs in production (Q-084; mgmt4-052) | Technology research & experiments (Technical Team; `tech:capability/research-partnership-coordination`), on the two-way row; event `tech:event/research-partnership-coordination/partnership-agreement-requested`. The Chief technology officer puts it to the Management Team (R-11) | no | for a research partnership |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Partnership plan taken forward | The partner and the planned partnership, for screening and negotiation of terms | *Proposed:* Open: Compliance (screening), Enterprise risk, and Business Support's Contract support (drafting and negotiation support) per the journey; no context-map row carries any of them | *Proposed:* Open, as above |
| Declined opportunity | That the opportunity was declined, with the reasons | Strategy (kept in the subdomain) | no |
| *Proposed.* Alliances and joint plans | What is planned with the partner, as evidence for the strategy | Strategy (Strategic theme setting) | no |
| The Management Team's answer on a research partnership | Agreed by the Management Team's consensus, or refused with the reason; recorded by the Chief technology officer (R-11) | Technology research & experiments (Technical Team), back on the same two-way row, as `mgmt:event/strategic-partnership-planning/research-partnership-decided` under `tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement` (mgmt4-052; mgmt5-073) | no |

## Preconditions

1. The corporate themes and goals are set (`mgmt:capability/strategic-theme-setting`; specification, "A partner that fits the corporate goals is taken forward to screening and negotiation").
2. A potential strategic partner has been identified (journey trigger; same scenario).
3. Before the plan is taken forward: the decision to pursue the partnership has been taken (same scenario). The decision is the Management Team's consensus (Strategy & Governance 1).
4. Before anything about Durion is given to a potential partner: it has passed the disclosure gate in Governance and Compliance (`mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`, point 2; specification, "What is given to a potential partner passes the disclosure gate").

## Guarantees

1. A plan taken forward goes on to screening and then to negotiation of terms, and the partnership is not yet agreed ("A partner that fits the corporate goals is taken forward to screening and negotiation"). *Proposed:* Open: the route to each (no context-map row).
2. A profile, an assessment or a draft plan is never given or passed on as an agreed partnership; a partnership counts as agreed only once it is signed for the corporation ("An assessment or a draft plan is not an agreed partnership").
3. No decision on a possible sanctions or export match is recorded here; it is left to the Trade compliance officer ("A possible screening match on the partner is decided in Compliance").
4. Nothing about Durion leaves for a partner without passing the disclosure gate, and internal plans and the portfolio model are never given to a partner directly ("What is given to a potential partner passes the disclosure gate").
5. Running a partnership once it is agreed, and licensing Durion's intellectual property to the partner, are not taken on ("Running a partnership once agreed is not taken on").
6. A declined opportunity is recorded as declined, with the reasons, and is not taken forward (journey outcome; entry, "Ends when").
7. The decision to pursue or decline is the Management Team's consensus (Strategy & Governance 1).
8. A partner reaches Strategy only through the domain that owns the relationship: an investor through Existing investor relations, a key account through its Product Team; an investor binds Durion only by agreement, board seat or vote (Strategy & Governance 2).
9. Nothing is shared with a research partner before the Management Team has agreed and a research agreement is in place (Talent Development 11, recorded in `ontologies/technical/domain-models/decisions-steward-survey.md`).

## Error behaviour

Strategy & Governance 1 settled who decides to pursue or decline a partnership (the Management Team's consensus), so `mgmt.undecided.partnership-decision-authority` is no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A partner's fit is to be assessed and no corporate themes and goals are set | `mgmt.not-found.themes-and-goals-not-set` | No fit is assessed against assumed goals | Wait, or ask that themes and goals be set |
| The plan is to be taken forward and no decision to pursue has been taken | `mgmt.not-ready.partnership-not-decided` | Nothing goes on to screening or negotiation (guarantee 1) | Take the plan to the decision |
| The opportunity has been declined and something asks for it to go on | `mgmt.declined.partnership-opportunity-declined` | Nothing goes on; the declined record stands (guarantee 6) | None; a new identification may start again |
| Something about Durion is to be given to a potential partner and has not passed the disclosure gate | `mgmt.not-ready.partner-exchange-not-cleared-at-disclosure-gate` | It does not leave the company (guarantee 4) | Take it through the disclosure gate |
| A decision on a possible screening match is put forward in partnership planning | `mgmt.not-permitted.screening-decided-outside-compliance` | Nothing is recorded as a decision on the match (guarantee 3) | Take the match to the Trade compliance officer |
| Running an agreed partnership is put to partnership planning | `mgmt.not-permitted.partner-relationship-running-out-of-scope` | Nothing is taken on (guarantee 5) | None here; out of scope until decided otherwise |
| Licensing Durion's intellectual property to the partner is put forward | `mgmt.not-permitted.ip-licensing-out-of-scope` | Nothing is taken on or approved (guarantee 5) | None here; out of scope until decided otherwise |
| *Proposed.* A partner arrives from, or is to go to, another domain or team by a route no context map carries | `mgmt.undecided.partner-handover-not-agreed` | Open | Stop and raise the open question (entry, open question 3) |
| *Proposed.* The partner is blocked in screening | `mgmt.undecided.partnership-after-screening-block` | Open: what follows for the plan | Stop and raise the open question (entry, open question 4) |
| *Proposed.* The partner withdraws, or negotiation fails, before signature | `mgmt.withdrawn.partner-withdrew-before-agreement` | Nothing is agreed. Open: what is kept | Open; raise the open question |
| *Proposed.* A partnership plan is asked for and none exists | `mgmt.not-found.partnership-plan-not-found` | Nothing is returned in its place | Check the partner, or start identification |

## Rules enforced

- `mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement`: guarantees 2 and 5; the errors on running a partnership and licensing.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 4, guarantee 4.
- `mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`: guarantee 3.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team` (point 5, licensing out of scope): guarantee 5.

## Related capabilities

Edges inside `mgmt:journey/strategic-partnership-planning` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Strategic partnership planning | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Precondition 1: a partner's fit is assessed against the corporate goals that theme setting produces (graph description, "in support of the corporate goals"; journey stage 1) |
| Strategic partnership planning | precedes | Sanctions and export screening (`mgmt:capability/sanctions-and-export-screening`) | Stage 1 before stage 2 of the journey; no context-map row carries the partner to Compliance, so not `requires` |
| Strategic partnership planning | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Stage 1 before stage 2 of the journey; no context-map row carries a partnership's risk from Strategy |

Not reported: an edge to contract drafting, contract negotiation support or above-limit contract signature (stages 3 and 4); the journey orders them after screening, and nothing in the sources shows what they take from this capability directly.

## Links

- Capability entry: [`../capabilities/strategic-partnership-planning.md`](../capabilities/strategic-partnership-planning.md)
- Specification: [`../specifications/strategic-partnership-planning.feature`](../specifications/strategic-partnership-planning.feature)
- Rules: [`../policies/strategic-partnerships-planned-up-to-agreement.md`](../policies/strategic-partnerships-planned-up-to-agreement.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review: "Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed?"; "Who owns trade compliance ...?"; "How do the executives fit a Management Team that decides by consensus?"
- Cross-domain contracts it relies on: `tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement` (Technical Team; Q-084, mgmt4-052). The hand-overs to Compliance, Enterprise risk and Business Support's Contract support have no context-map row; the external-party row for strategic partners has no cross-domain contract.

## Open questions

1. Settled (Strategy & Governance 1): the decision to pursue or decline is the Management Team's consensus.
2. Settled by Q-084 (mgmt4-052; the code `mgmt.undecided.research-partnership-as-strategic-partnership` is no longer raised here and is to be retired): a research partnership comes here as the Technical Team's request for the Management Team's agreement; the CTO puts it and records the answer (R-11). The cross-domain contract is written by the Technical Team (tech4-019).
3. The routes from Strategy to Compliance, Enterprise risk and Contract support, and from teams and investors into Strategy, have no context-map row (entry, open question 3). Guarantee 1 is open until they do. The route from Technology research & experiments is settled by Q-084.
4. What follows a block in screening, and a partner's withdrawal before signature.
5. Whether the partner's profile holds personal data, and where it is kept.
