---
id: mgmt:catalog/contract/corporate-performance-measurement
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-performance-measurement
graph_nodes: [mgmt:capability/corporate-performance-measurement]
sources:
  - mgmt:catalog/capability/corporate-performance-measurement
  - mgmt:catalog/specification/corporate-performance-measurement
  - mgmt:catalog/contract/strategic-theme-setting
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Corporate performance measurement: capability contract

Promises those who rely on the corporate performance measures (the people who set the strategy, and Governance for board reporting) that each measure is defined against a corporate goal, has a baseline, is computed the same way each time from its sources, and changes only by the Management Team's consensus decision.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The corporate themes and goals | The goals the measures show progress toward | Strategy (`mgmt:capability/strategic-theme-setting`) | no | always |
| A proposed measure, or a change to one | A draft definition with a proposed baseline; never a measure | Strategy (`mgmt:role/chief-executive-officer`; `mgmt:role/portfolio-steward` for product and portfolio measures) | no | when measures are defined or changed |
| The decision on a measure | That the Management Team has decided the definition and the baseline by consensus (Strategy & Governance 1) | Consensus decisions & escalation (Management Team) | no | before a measure is monitored |
| Financial actuals | Figures from the books | *Proposed:* Accounting & financial reporting. No context-map row carries them (open question 1) | no | when a measure's definition uses them |
| The state of the products and Product Teams | Product and portfolio facts a measure uses | Product portfolio management (same domain) | no | when a measure's definition uses them |
| *Proposed.* Analytics methods and common metric definitions | The methods and definitions used in setting measures | Business analytics methods & training (Business Support Team) | no | Open: which Management subdomain uses them (entry, open question 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The corporate performance measures | Each measure's definition, baseline, current value and progress against the baseline | Strategy; Governance (`mgmt:capability/board-reporting`) | no |

Both are in the Strategy & Governance domain (shared kernel). Other uses in the graphs have no row (open question 2).

## Preconditions

1. For a measure to be defined: the corporate themes and goals have been set ("Measures are defined and baselined for the corporate goals"; made true by `mgmt:capability/strategic-theme-setting`).
2. For a measure to be monitored: the Management Team has decided its definition and its baseline by consensus ("A measure is chosen or changed by a person, not by its computation"; Strategy & Governance 1).
3. *Proposed.* For a value to be computed: the financial actuals and the other sources the definition names are at hand ("A defined measure is monitored by its definition").

## Guarantees

1. Each corporate performance measure shows progress toward a corporate goal and has a baseline ("Measures are defined and baselined for the corporate goals").
2. *Proposed.* A measure's value is computed as its definition says, and its progress is shown against its baseline ("A defined measure is monitored by its definition"; rests on the candidate mode).
3. The measures are supplied to Governance for board reporting ("The measures are supplied for board reporting"; `mgmt:catalog/contract/board-reporting`, precondition 2).
4. A draft definition or a draft change is never monitored as a measure; the measures already defined stay as they are until the Management Team decides by consensus ("A measure is chosen or changed by a person, not by its computation").
5. *Proposed.* No value is shown for a measure whose source is missing: nothing is estimated in its place. No scenario; what is shown instead is open (entry, open question 5).
6. In the strategy cycle the measures are decided before anything is submitted to the board, and the board oversees them without approving them ("Measures are decided before board submission"; Strategy & Governance 1 and 2).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); `mgmt.not-found.themes-and-goals-not-set` is passed on.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Measures are to be defined and no corporate themes and goals are set | `mgmt.not-found.themes-and-goals-not-set` | No measure is defined | Wait for the themes and goals to be set |
| *Proposed.* A measure is asked for that has not been defined | `mgmt.not-found.corporate-measure-not-defined` | Nothing is returned in its place | Propose the measure |
| A draft definition or change is to be monitored and the Management Team has not decided it by consensus | `mgmt.not-ready.corporate-measure-not-decided` | The measures already defined stay as they are (guarantee 4) | Take the draft to the decision |
| A measure is to be monitored and it has no baseline | `mgmt.not-ready.corporate-measure-not-baselined` | No progress is shown for it | Set the baseline |
| *Proposed.* A value is to be computed and a source the definition names is missing or late | `mgmt.not-ready.corporate-measure-source-missing` | No value is shown for the measure for that period (guarantee 5) | Obtain the source, then compute again |
| *Proposed.* Which measures, targets or monitoring frequency apply has to be known | `mgmt.undecided.corporate-measures-not-chosen` | Open | Stop and raise the open question (entry, open question 2) |
| *Proposed.* A corporate measure and a common metric definition differ | `mgmt.undecided.corporate-measure-and-common-metric-definition` | Open | Stop and raise the open question (entry, open question 3) |
| *Proposed.* A value would rest on a period that is not closed | `mgmt.undecided.open-period-figures-in-corporate-measures` | Open | Stop and raise the open question (entry, open question 5) |
| *Proposed.* A corporate goal is changed or withdrawn while a measure rests on it | `mgmt.undecided.goal-changed-while-measured` | The measure stays as defined. Open: what follows | Stop and raise the open question |

## Rules enforced

No catalog policy or invariant exists for this capability.

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: the financial actuals are taken from the books, never kept here (input and precondition 3).
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: the capability sends no measure outside the company; a measure leaves only inside material that has passed the gate.
- Guarantee 2 rests on the mode (proposed); guarantee 4 on a decided scenario.

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-strategy-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate performance measurement | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Precondition 1: a measure shows progress toward a corporate goal, so the goals must be set first (graph description; stage 5 before stage 7) |

Not reported: an edge to Business Support's Goal and measure-setting methods (same stage). The graph names Business Support as "source of analytics methods and common metric definitions", but the placement is open and no precondition rests on the methods. Not reported: an edge to Board reporting inside this journey, where the submission to the board (stage 6) comes before the measures are set (stage 7); in `mgmt:journey/board-reporting-cycle` Board reporting requires this capability (its contract, precondition 2).

## Links

- Capability entry: [`../capabilities/corporate-performance-measurement.md`](../capabilities/corporate-performance-measurement.md)
- Specification: [`../specifications/corporate-performance-measurement.feature`](../specifications/corporate-performance-measurement.feature)
- Rules: none of its own; [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management decisions-steward-survey.md, Strategy & Governance 1 and 2. Management domain map, open question 3 (analytics methods) is open.
- Cross-domain contracts it relies on: none. The hand-over to Board reporting stays inside the Strategy & Governance domain; the Business Support row "Analytics methods and training" is owned on Business Support's side and has no contract yet.

## Open questions

1. No context-map row carries financial actuals from Accounting & financial reporting (Finance & Investor Relations domain) to Strategy. The input rests on the graph edge only; no cross-domain contract could be written. Reported as a hand-over with no row.
2. Journeys use the measures for investor reporting (portfolio progress) and in two Business Support journeys; no row carries the measures to Existing investor relations or to Business Support.
3. *Settled* (Strategy & Governance 1): the Management Team's consensus decides a measure.
4. Guarantee 5 has no scenario.
5. The glossary term "Corporate performance measures" exists (Management glossary); "baseline" is in no glossary.
