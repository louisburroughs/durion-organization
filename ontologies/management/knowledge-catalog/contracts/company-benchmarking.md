---
id: mgmt:catalog/contract/company-benchmarking
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/company-benchmarking
graph_nodes: [mgmt:capability/company-benchmarking]
sources:
  - mgmt:catalog/capability/company-benchmarking
  - mgmt:catalog/specification/company-benchmarking
  - mgmt:catalog/contract/investment-case-management
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-088)
---

# Company benchmarking: capability contract

Promises strategy work in Strategy, and Product portfolio management for what concerns the products, that what they receive as a comparison of the corporation with other companies has been approved by the Management Team's consensus, and that the comparison decides nothing. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources. The contract states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ground for a comparison | That a portfolio review is due, the strategy has changed, or the strategy is due for renewal or called into question | Strategy; Product portfolio management (same domain; shared kernel) | no | always (one of them) |
| *Proposed.* The corporation's own figures | The corporation's financial figures for comparison, in Finance's own terms. Open: no context-map row carries them | Accounting & financial reporting (graph) | no | Open: whether a comparison can be made without them |
| *Proposed.* Outside information about other companies | Performance and practices of other companies. Open: the source (entry, open question 2) | Open; the context map has "Industry analysts & associations | Strategy | Market intelligence" | no | always |
| *Proposed.* Analytics methods and common metric definitions | How measures are defined so that they compare | Business analytics methods & training, Business Support (context-map row "Analytics methods and training"; placement in Strategy is open) | no | Open |
| *Proposed.* The comparison of technology practices | A view about the corporation, never about a person | Chief technology officer (`mgmt:role/chief-technology-officer`) | no | Open |
| The approval, or the return | The Management Team's consensus decision on the compiled comparison | The Management Team's consensus (Consensus decisions & escalation), recorded by the chief executive officer (`mgmt:role/chief-executive-officer`): approving the comparison is not on Governance's CEO/CTO list, so consensus decides (Strategy & Governance 1; open register mgmt-088; Confirmation 16 of the second open register) | no | always, before anything relies on it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The compiled comparison | A draft for approval; never an approved comparison | Chief executive officer (`mgmt:role/chief-executive-officer`), for the Management Team's consensus | no |
| The approved comparison | The corporation's performance and practices set against other companies' | Strategy; Product portfolio management, for what concerns the products and Product Teams (graph; same domain) | no |
| The return of a comparison | That the compiled comparison was not approved, with the reasons | Strategy | no |

## Preconditions

1. A ground for a comparison exists (entry, Starts when; triggers of two candidate journeys).
2. For a comparison to be approved or returned: one has been compiled and put forward ("An approved comparison is available to strategy").
3. For a comparison to be given to strategy work or to Product portfolio management: the Management Team has approved it by consensus ("A comparison that is not approved is not relied on").

## Guarantees

1. A comparison given to strategy work has been approved by the Management Team's consensus ("An approved comparison is available to strategy").
2. A compiled draft is never given or passed on as the approved comparison ("A comparison that is not approved is not relied on").
3. An approved comparison that concerns the products and Product Teams is available to Product portfolio management ("Comparisons about the products reach Product portfolio management").
4. *Proposed.* The comparison decides nothing: it sets no theme or goal and changes no investment case or funding envelope ("The comparison decides nothing").
5. The comparison is about companies and names no person. No scenario; from the Management context map, section 2 (aggregates only toward Strategy & Governance) and the entry.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.undecided.strategy-decision-rights-not-defined` is no longer raised: who approves is settled (Strategy & Governance 1; open register mgmt-088; retired under Confirmation 16 of the second open register, 10 December 2026).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The comparison is asked for and none has been compiled | `mgmt.not-found.benchmark-comparison-not-made` | Nothing is returned as a comparison | Asks for one to be compiled |
| The approved comparison is asked for and it is not approved | `mgmt.not-ready.benchmark-comparison-not-approved` | No draft is passed on in its place (guarantee 2) | Takes the compiled comparison to the Management Team's consensus |
| The Management Team does not approve by consensus the compiled comparison | `mgmt.declined.benchmark-comparison-returned` | Nothing is available as approved; the reasons are recorded | *Proposed:* Has the comparison compiled again |
| *Proposed.* Which companies or which measures to compare is asked | `mgmt.undecided.benchmark-comparators-and-measures-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The corporation's own figures or the outside information are to be drawn and no agreed source carries them to Strategy | `mgmt.undecided.benchmark-source-not-agreed` | Nothing is drawn on an invented link | Stops and raises the open question (entry, open questions 2 and 3) |
## Rules enforced

No catalog policy or invariant exists for this capability. It upholds statements of the maps that have no catalog entry:

- Management domain map, Decisions from review (benchmarking sits with Strategy): where the comparison is made.
- Management context map, section 1, Governance to Strategy: the input "The approval, or the return".
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: applies only if a comparison leaves the company (entry, open question 7); nothing in this contract sends it out.
- No external constraint is enforced: the RAG holds no outside source on comparing with other companies.

## Related capabilities

Edges inside `mgmt:journey/portfolio-review-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Company benchmarking | parallel_with | Investment case management (`mgmt:capability/investment-case-management`) | Both are used in stage 3, "Update of investment cases". The graph makes Product portfolio management a destination of comparisons, but no source makes an approved comparison a condition of an investment case, so no `requires` is reported |

No edge to the capabilities of stage 2 (risk signals) or stage 4 (funding envelopes): the sources show order of stages only, and the comparison takes no risk signal and sets no envelope.

## Links

- Capability entry: [`../capabilities/company-benchmarking.md`](../capabilities/company-benchmarking.md)
- Specification: [`../specifications/company-benchmarking.feature`](../specifications/company-benchmarking.feature)
- Rules: none of its own; [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md) if a comparison leaves the company
- Decisions: Management domain map, Decisions from review, "Who owns lobbying, community relations and benchmarking?".
- Cross-domain contracts it relies on: none. The row "Analytics methods and training" (Business Support to Strategy) is owned by Business Support and has no contract yet; no row carries financial figures from Accounting & financial reporting to Strategy.

## Open questions

1. What is compared, with whom and from which sources (entry, open questions 1 and 2). Until then nothing can be compiled.
2. *Settled* (Strategy & Governance 1; open register mgmt-088; Confirmation 16 of the second open register): the Management Team approves by consensus, and the chief executive officer role records it (entry, open question 5).
3. Two inputs have no context-map row or an undecided placement (entry, open questions 3 and 4).
4. Whether an investment case requires a current comparison (entry, open question 6); it would turn the `parallel_with` edge into a `requires`.
5. Guarantee 5 has no scenario.
