---
id: mgmt:catalog/contract/internal-capability-assessment
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/internal-capability-assessment
graph_nodes: [mgmt:capability/internal-capability-assessment]
sources:
  - mgmt:catalog/capability/internal-capability-assessment
  - mgmt:catalog/specification/internal-capability-assessment
  - mgmt:catalog/contract/strategic-theme-setting
  - mgmt:catalog/contract/corporate-restructuring-and-transactions
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Internal capability assessment: capability contract

Promises strategy work in Strategy (the setting of themes and goals, and the assessment of a company-level opportunity) that what it receives as the assessment of the corporation's own operations, finances, risks and competencies has been approved by the Management Team by consensus, names no person and decides nothing. The capability is a candidate (`basis: proposal`); the contract states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for an assessment | That the strategy is due for renewal or called into question; or that a company-level opportunity is to be assessed against strategy | Strategy | no | always (one of them) |
| *Proposed.* The financial position | The corporation's financial position, in Finance's own terms. Open: no context-map row carries it | Accounting & financial reporting | no | Open: whether an assessment can be made without it |
| *Proposed.* The enterprise risk picture | The corporation's risks as Enterprise risk holds them. Open: no context-map row carries it to Strategy | Enterprise risk | no | Open: as above |
| *Proposed.* The state of the products and Product Teams | How the product portfolio stands | Product portfolio management (same domain; shared kernel) | no | Open: as above |
| *Proposed.* The assessment of technical competencies | A view of what the corporation can do technically, about the corporation and never about a person | Chief technology officer (candidate role) | no | Open |
| The approval, or the return | The accountable role holder's decision on the compiled assessment | The Management Team's consensus (Consensus decisions & escalation), recorded by the chief executive officer (candidate role): approving the assessment is not on Governance's CEO/CTO list, so consensus decides (Strategy & Governance 1; open register mgmt-088; Confirmation 16 of the second open register) | no | always, before strategy relies on it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The compiled assessment | A draft for approval; never an approved assessment | Chief executive officer (candidate role) | no |
| The approved assessment | The corporation's own operations, finances, risks and competencies, assessed, as an input to strategy | Strategy (the setting of themes and goals; the assessment of a company-level opportunity) | no |
| The return of an assessment | That the compiled assessment was not approved, with the reasons | Strategy | no |

## Preconditions

1. A ground for an assessment exists (entry, Starts when; rests on the triggers of two candidate journeys).
2. For an assessment to be approved or returned: one has been compiled and put forward (specification, "An approved assessment is available as an input to strategy").
3. For an assessment to be given as an input to strategy: the Management Team has approved it by consensus (specification, "An assessment that is not approved is not relied on").

## Guarantees

1. An assessment given as an input to strategy has been approved by the Management Team by consensus ("An approved assessment is available as an input to strategy").
2. A compiled draft is never given or passed on as the approved assessment ("An assessment that is not approved is not relied on").
3. The assessment decides nothing: it sets no themes or goals and decides no restructuring or transaction ("The assessment decides nothing").
4. The assessment names no person; what it holds about people is in aggregate only ("The assessment names no person"; Management context map, section 2).
5. The assessment keeps none of its sources: the financial position stays in Accounting & financial reporting, the risk picture in Enterprise risk and the state of the products in Product portfolio management (entry, Where it sits; graph edges; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The assessment is asked for and none has been compiled | `mgmt.not-found.capability-assessment-not-made` | Nothing is returned as an assessment | Asks for one to be compiled |
| The approved assessment is asked for, or strategy is to rely on it, and it is not approved | `mgmt.not-ready.capability-assessment-not-approved` | No draft is passed on in its place (guarantee 2) | Takes the compiled assessment to the Management Team for its consensus decision |
| The Management Team does not approve the compiled assessment by consensus | `mgmt.declined.capability-assessment-returned` | Nothing is available as approved; the reasons are recorded | Has the assessment compiled again |
| The assessment would name a person or carry a fact about an individual | `mgmt.not-permitted.personal-data-in-capability-assessment` | Nothing about an individual is in the assessment (guarantee 4) | Uses aggregates only |
| *Proposed.* A source is not available when the assessment is compiled or approved | `mgmt.undecided.capability-assessment-source-missing` | Nothing is assumed in the source's place. Open: whether an assessment may be approved without it | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The financial position or the enterprise risk picture is to be drawn and no agreed message carries it to Strategy | `mgmt.undecided.capability-assessment-source-not-agreed` | Nothing is drawn on an invented link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* What the assessment must cover is asked | `mgmt.undecided.capability-assessment-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open questions 1 and 2) |

`mgmt.undecided.strategy-decision-rights-not-defined` is no longer raised: who approves is settled (Strategy & Governance 1; open register mgmt-088; retired under Confirmation 16 of the second open register, 10 December 2026).

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds statements of the maps that have no catalog entry:

- Management context map, section 2 (Strategy & Governance to Human Resources: no personal data flows back; HR sends aggregates only): guarantee 4.
- Management context map, section 1, Governance to Strategy ("Strategy is set within the authority governance grants"): the input "The approval, or the return".
- `mgmt:catalog/policy/product-level-and-company-level-moves`: the assessment for a company-level move is made in Strategy.
- No external constraint is enforced: the RAG holds no outside source that bears on the assessment.

## Related capabilities

Edges inside `mgmt:journey/company-restructuring-or-transaction`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Internal capability assessment | parallel_with | Corporate restructuring and transactions (`mgmt:capability/corporate-restructuring-and-transactions`) | Both are used in stage 1, "Assessment of the opportunity against strategy" (candidate journey). No source shows that the plan of a move requires an approved assessment, so no `requires` is reported |

No edge to the capabilities of stage 2 (capital position and funding): the sources show order of stages only, and the assessment's own financial input comes from Accounting & financial reporting, not from Capital planning.

## Links

- Capability entry: [`../capabilities/internal-capability-assessment.md`](../capabilities/internal-capability-assessment.md)
- Specification: [`../specifications/internal-capability-assessment.feature`](../specifications/internal-capability-assessment.feature)
- Rules: none of its own; [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md)
- Decisions: Management domain map, Decisions from review: "Are strategy and governance one subdomain?"; "Who owns restructuring, mergers, acquisitions and exit?"; "How do the executives fit a Management Team that decides by consensus?"
- Cross-domain contracts it relies on: none. No context-map row carries the financial position or the enterprise risk picture to Strategy, so none could be written. Product portfolio management is in the same domain and may share a model.

## Open questions

1. Two inputs cross a domain boundary with no context-map row (Accounting & financial reporting to Strategy; Enterprise risk to Strategy). Reported, not invented.
2. *Settled* (Strategy & Governance 1; open register mgmt-088; Confirmation 16 of the second open register): the approval is the Management Team's consensus, recorded by the chief executive officer role (entry, open question 7).
3. Whether an assessment may be approved with a source missing, and what "operations" and "competencies" draw on (entry, open questions 2 and 4).
4. Who may read an assessment made for a transaction in negotiation (entry, open question 6).
5. Whether Strategic theme setting requires an approved assessment: its contract lists no such input, and the strategy cycle is another journey.
