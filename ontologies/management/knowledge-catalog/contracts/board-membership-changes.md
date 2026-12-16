---
id: mgmt:catalog/contract/board-membership-changes
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/board-membership-changes
graph_nodes: [mgmt:capability/board-membership-changes]
sources:
  - mgmt:catalog/capability/board-membership-changes
  - mgmt:catalog/specification/board-membership-changes
  - mgmt:catalog/policy/board-membership-changes-sit-in-governance
  - mgmt:catalog/contract/corporate-records-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations other 19; Strategy & Governance 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Board membership changes: capability contract

Promises the board, the investors and Existing investor relations that a nomination or proposal is carried to the register of directors once it is decided and the prepared papers are approved, that nothing changes before then, and that carrying the change never chooses who sits. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The investors' board nomination | Who the investors nominate | Existing investor relations (context-map row); held in Governance | yes | when investors nominate |
| *Proposed.* A proposal to add or remove a board member | Which change is proposed | Open: who may propose one is not recorded | yes | when the change is not an investors' nomination |
| *Proposed.* The outcome of the check against the conflict-of-interest rule | Open: what the check tests and what a finding does (entry, open question 3) | Governance rules steward (`mgmt:role/governance-rules-steward`) | yes | Open |
| The decision on the change | That the change is decided, and by what act: the stockholders' election or the investor agreement, which Governance records (Finance & Investor Relations other 19); changes to its own membership are in the board's reserved set (Strategy & Governance 1) | The stockholders' election (through Shareholder vote administration) or the investor agreement (through Existing investor relations) | yes | before anything is recorded |
| *Proposed.* The approval of the prepared resolution and register update | A role holder's decision | Corporate secretary (`mgmt:role/corporate-secretary`) | no | before the change is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed change | That a change to the board's membership is proposed, and for whom | Governance (Corporate secretary; Board member) | yes |
| *Proposed.* The prepared resolution and register update | Drafts; never a corporate record | Corporate secretary, for approval | yes |
| *Proposed.* The approved change, for the register of directors | The change to be recorded | Corporate records keeping (Governance) | yes |
| *Proposed.* That the board's membership has changed | A fact about the board | Existing investor relations and Brand & corporate communications, for notice (journey stage 5). Open: no context-map row carries it | yes |

## Preconditions

1. A nomination has come from Existing investor relations, or a change has been proposed ("An investors' board nomination is taken up as a proposed change").
2. For anything to be recorded: a decision on the change is recorded, by the stockholders' election or the investor agreement ("A change that is not decided leaves the register of directors unchanged"; Finance & Investor Relations other 19; Confirmation 16 of the second open register).
3. *Proposed.* For the change to be recorded: the Corporate secretary has approved the prepared resolution and register update ("A decided change reaches the register of directors on the Corporate secretary's approval"; rests on the candidate mode).

## Guarantees

1. An investors' nomination passed on by Existing investor relations is taken up as a proposed change ("An investors' board nomination is taken up as a proposed change"; policy, point 2).
2. The register of directors is unchanged until the change is decided and the prepared papers are approved ("A change that is not decided leaves the register of directors unchanged").
3. A decided and *Proposed:* approved change is passed to Corporate records keeping, and the board's membership is current ("A decided change reaches the register of directors on the Corporate secretary's approval"; policy, point 1).
4. Carrying the change never chooses who sits and never puts one nominee in another's place ("Preparing a change does not choose who sits on the board").
5. Facts about a nominee or member are held in Governance with the corporate records and nowhere else (entry, Personal data). No scenario.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.register-change-not-decided` exists; the others are new with this contract. `mgmt.undecided.board-change-approval-not-defined` is no longer raised: a change follows the stockholders' election or the investor agreement and Governance records it (Finance & Investor Relations other 19); it is retired under Confirmation 16 of the second open register (10 December 2026).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is put forward for the register and no decision on it is recorded | `mgmt.not-ready.register-change-not-decided` | The register is unchanged (guarantee 2) | Brings the decision |
| *Proposed.* The prepared resolution and register update are to be recorded and the accountable role holder has not approved them | `mgmt.not-ready.board-change-papers-not-approved` | The register is unchanged | Takes the papers to approval |
| *Proposed.* The accountable role holder declines the prepared papers | `mgmt.declined.board-change-papers-not-approved` | The papers do not stand; the register is unchanged | Prepares them again, or the proposal ends |
| *Proposed.* A change is asked about and no nomination or proposal was received | `mgmt.not-found.board-change-not-found` | Nothing is returned as a change | Checks with Existing investor relations whether a nomination was passed on |
| *Proposed.* The board's size, the investors' nomination rights or the grounds for removal are needed and not recorded | `mgmt.undecided.board-composition-rules-not-recorded` | Nothing is recorded on an assumed rule | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A nominee is to be checked against the conflict-of-interest rule and what the check tests, or what a finding does, is not recorded | `mgmt.undecided.nominee-conflict-of-interest-check` | No finding is recorded about the nominee | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/policy/board-membership-changes-sit-in-governance`: guarantees 1 and 3; the Inputs row for nominations.
- Guarantee 2's approval and precondition 3 rest on the graph's mode (candidate), not on a catalog rule.
- No external constraint is enforced: no law on electing or removing a director is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/board-membership-change`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Board membership changes | triggers | Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | Corporate records keeping starts when a fact the registers hold has changed, the board's membership among them (its entry, Starts when; `mgmt:journey/board-membership-change`, stage 4) |

No edge to Investor reporting (`mgmt:capability/investor-reporting`), which shares stage 8: no source gives an order or a dependency. No edge from Term sheet negotiation: that a raise brings board seats is the journey's "Leads to" text only.

## Links

- Capability entry: [`../capabilities/board-membership-changes.md`](../capabilities/board-membership-changes.md)
- Specification: [`../specifications/board-membership-changes.feature`](../specifications/board-membership-changes.feature)
- Rules: [`../policies/board-membership-changes-sit-in-governance.md`](../policies/board-membership-changes-sit-in-governance.md)
- Decisions: Management domain map, Decisions from review: "Where do changes to the board's membership (adding and removing board members) sit?"; "Who sets the C-level roles?"; "Are the board member, the outside auditor and the registered agent roles?"
- Cross-domain contracts it relies on: none written. The row "The investors' board nominations" (Existing investor relations to Governance) is owned on the Existing investor relations side; needs agreement from `mgmt-finance-investor-relations`.

## Open questions

1. *Settled* (Finance & Investor Relations other 19; Strategy & Governance 1; Confirmation 16 of the second open register): board membership follows the stockholders' election or the investor agreement, and Governance records it (entry, open question 1). Which act applies to which seat depends on the investor agreements and Delaware (US) law, neither in the RAG; who may propose a change other than an investors' nomination stays open.
2. The conflict-of-interest check of a nominee (entry, open question 3): the input is listed and left Open.
3. No context-map row carries the fact of the change from Governance to Existing investor relations for notice to investors; Brand & corporate communications is in the same domain and may share a model.
4. Guarantee 5 has no scenario; guarantee 2's approval and precondition 3 rest on a candidate mode.
5. Whether the proposal and the recording are one capability with Corporate records keeping's register change, or two as the graph has them: Corporate records keeping already drafts and approves register changes (its contract). The Corporate secretary is accountable for both.
