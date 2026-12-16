---
id: mgmt:catalog/contract/delegated-limit-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/delegated-limit-setting
graph_nodes: [mgmt:capability/delegated-limit-setting]
sources:
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/specification/delegated-limit-setting
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/delegated-limits-publication
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-31, P-62, P-63, P-64, mgmt3-062)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/decisions-steward-survey.md (K-18, P-39)
---

# Delegated limit setting: capability contract

Promises every team that a delegated limit in force is one the Management Team decided, and never a draft; promises Business Support that the limit it publishes reaches it as it was set; and promises a team that setting a limit approves nothing the team decides within it. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources. The limits have draft values set by The Board as policy content (open register 3, P-31, with the measures P-62 to P-64; see the entry); none is in force until decided and published, and the upper dollar cap has no figure. The Management Team sets the cap (K-18); its rule is set (The Board, P-03, 11 December 2026): the lower of P-31's 10% of the team's yearly budget and half of P-39's board line (2.5% of the company's annual operating budget), the same figure capping one discount's value and one customer's credits and refunds over 12 months (P-64), reviewed with each yearly budget; the dollar figure follows at the first operating budget.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A ground for setting or revising a limit | That limits are first needed, are due for review, or that a team or Finance shows a limit no longer fits | Governance (journey trigger); a team, as a request. *Proposed:* Open: no context-map row carries a team's request | no | when a limit is set or revised |
| Evidence on the current limits | *Proposed:* Spend against budgets, and what teams were advised on pricing and buying; in aggregate, never about a person. The recorded above-limit price exceptions (their number, mgmt2-058) and purchase exceptions (a count and a reason, mgmt3-062), never changing a limit on their own | Above-limit price decision; Above-limit purchase decision (same subdomain). *Proposed:* Payables; Business Support's Pricing, budgeting & expense advisory (journey stage 1). Open: no context-map row carries either to Governance | no | Open: whether a limit may be drafted without it |
| The board-approved risk appetite | That the board has approved the risk appetite, and what it is | Governance (Risk appetite setting, `mgmt:capability/risk-appetite-setting`, which drafts it from Enterprise risk's input and submits it for the board's approval; open register item mgmt-066) | no | always, before drafting (Strategy & Governance 5) |
| *Proposed.* Capital input | What the capital position allows | Capital planning. Open: no row from Capital planning to Governance | no | Open: whether a limit may be drafted without it |
| A drafted limit | A draft; never the limit | Governance rules steward (`mgmt:role/governance-rules-steward`) | no | always |
| The decision on the drafted limit | That the Management Team has decided it by consensus; the board does not approve it (Strategy & Governance 1) | The Management Team's consensus decision (journey stage 4) | no | before a limit is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The delegated limits in force | The limits for outside buying, delegated contract signature and team pricing (with credits and refunds under pricing), as set, with the one limit-check rule each team's routing applies | Service catalog & service levels, Business Support, the only publication (context-map row; [cross-domain contract](governance-to-service-catalog-service-levels-delegated-limits.md); Strategy & Governance 5) | no |
| The decided limits, for documentation | The text to document as an operating rule | Operating procedure documentation (Governance; journey stage 6) | no |

## Preconditions

1. For a limit to be in force: the Management Team has decided it by consensus ("A decided limit is in force and is passed on for publication as it was set").
2. For a limit to be read: one is in force ("A drafted limit that is not decided is not a limit"). Draft values exist (P-31); none is yet in force as published.
3. For a limit to be drafted: the board has approved the risk appetite ("Drafting waits for the board-approved risk appetite").

## Guarantees

1. A delegated limit in force is the limit as the Management Team decided it ("A decided limit is in force and is passed on for publication as it was set").
2. A decided limit is passed to Service catalog & service levels as it was set (same scenario; context-map row).
3. A draft is never given as the limit, and nothing undecided is passed on for publication ("A drafted limit that is not decided is not a limit").
4. No separate limit is set for service credits and refunds; they fall under the team pricing limit ("No separate limit is set for service credits and refunds").
5. Setting a limit approves no price, purchase or contract: what a team decides within a limit is the team's own decision ("Setting a limit decides nothing a team decides within it").
6. Setting a limit publishes nothing: publication sits in Business Support's service catalog, once (Business Support policy, point 2; Strategy & Governance 5). No scenario.
7. Only three limits are set: outside buying, delegated contract signature and team pricing ("Only three delegated limits exist").
8. No limit is drafted before the board has approved the risk appetite ("Drafting waits for the board-approved risk appetite").
9. Where the published limit differs from Governance's record, Governance's record governs ("Governance's record governs the published limits").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); all were new with this contract except `mgmt.not-ready.delegated-limit-risk-appetite-not-approved` and `mgmt.declined.delegated-limit-not-one-of-three`, new with the decisions of 7 December 2026. `mgmt.undecided.delegated-limit-decision-authority` and `mgmt.undecided.delegated-limit-kind-not-named` are no longer used (Strategy & Governance 1 and 5).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted limit is to be put in force or passed on and the Management Team has not decided it | `mgmt.not-ready.delegated-limit-not-decided` | The limits in force stand; nothing is passed on (guarantee 3) | Takes the draft to the decision |
| A limit is asked for and none is in force | `mgmt.not-found.delegated-limit-not-set` | No draft and no assumed value is given in its place | Stops; no limit is assumed. The values are drafts (P-31) until decided and published (entry, open question 1) |
| A separate limit for service credits and refunds is asked for | `mgmt.declined.no-separate-limit-for-credits-and-refunds` | None is set (guarantee 4) | Uses the team pricing limit |
| A limit is to be drafted and the board has not approved the risk appetite | `mgmt.not-ready.delegated-limit-risk-appetite-not-approved` | Nothing is drafted; the limits in force stand (guarantee 8) | Waits for the board's approval of the risk appetite |
| A limit other than the three is asked for (for example a "spending" limit) | `mgmt.declined.delegated-limit-not-one-of-three` | Nothing is set (guarantee 7) | Uses the three limits |
| *Proposed.* A limit is changed and a commitment made under the earlier limit is still running | `mgmt.undecided.delegated-limit-change-effect` | Open | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: point 1 (precondition 1, guarantee 1), point 2 (guarantees 2 and 6), point 3 (guarantee 4).
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, point 3: the delegated signature limit is one of the limits set here.
- Product Team context map, design principle 4, and operating model, decision rights (not catalog entries): guarantee 5.
- No external constraint is enforced: no law on delegated authority is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/delegated-limit-setting`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Risk appetite setting (`mgmt:capability/risk-appetite-setting`) | precedes (Delegated limit setting `requires` it) | Delegated limit setting | The board-approved risk appetite is a precondition (precondition 3; Strategy & Governance 5); Risk appetite setting in Governance supplies it (open register item mgmt-066) |
| Delegated limit setting | requires | Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | Stage 2 comes before stage 3. Risk assessment and treatment supplies the conditions the risk position requires (Risk & Compliance 3; the graph's edge); the appetite itself comes from Risk appetite setting. Retyped from "Risk assessment and treatment precedes" (contract-tables review, 13 December 2026) |
| Capital allocation (`mgmt:capability/capital-allocation`) | precedes | Delegated limit setting | The same |
| Delegated limit setting | parallel_with | Reserved authority definition (`mgmt:capability/reserved-authority-definition`) | Both are in stage 3, "Drafting of the limits"; no source gives an order |
| Delegated limit setting | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The limit is drafted (stage 3) before the decision (stage 4) |
| Delegated limits publication (`bss:capability/delegated-limits-publication`) | requires | Delegated limit setting | That contract's precondition 1: the Management Team has set the limit to be published |
| Operating procedure documentation (`mgmt:capability/operating-procedure-documentation`) | requires | Delegated limit setting | That contract's precondition 1: the decided text comes from the capability that set the rule (stage 6) |

## Links

- Capability entry: [`../capabilities/delegated-limit-setting.md`](../capabilities/delegated-limit-setting.md)
- Specification: [`../specifications/delegated-limit-setting.feature`](../specifications/delegated-limit-setting.feature)
- Rules: [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md); [Business Support policy](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions: Management domain map, "Responsibilities confirmed in review" (setting limits, Governance); Decisions from review, "Is there a separate delegated limit for service credits and refunds?".
- Cross-domain contracts it relies on: [`governance-to-service-catalog-service-levels-delegated-limits`](governance-to-service-catalog-service-levels-delegated-limits.md) (draft, written with this contract).

## Open questions

1. Settled on 7 December 2026: the Management Team decides by consensus; the board does not approve the limits (Strategy & Governance 1).
2. The limits have draft values only (P-31), so precondition 2 cannot yet be met until one is decided and published.
3. Settled on 7 December 2026: the limits are not sent to Product Teams directly, and no "spending" limit exists (Strategy & Governance 5). The Management context map's row to Product Teams still says otherwise.
4. The evidence inputs other than the risk appetite have no context-map rows.
5. Guarantee 6 has no scenario.
6. What the one limit-check rule says is not recorded; only that each team's routing applies it (Strategy & Governance 5).
