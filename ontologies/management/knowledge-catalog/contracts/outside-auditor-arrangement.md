---
id: mgmt:catalog/contract/outside-auditor-arrangement
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/outside-auditor-arrangement
graph_nodes: [mgmt:capability/outside-auditor-arrangement]
sources:
  - mgmt:catalog/capability/outside-auditor-arrangement
  - mgmt:catalog/specification/outside-auditor-arrangement
  - mgmt:catalog/policy/outside-audit-arranged-in-governance
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/contract/financial-statement-preparation
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - mgmt:catalog/contract/corporate-purchasing
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
---

# Outside auditor arrangement: capability contract

Promises the board, and the subdomains whose books and controls are audited, that whoever is named as the outside auditor is a party outside Durion that a role holder has engaged to audit Durion's books and controls and to report to the board, and that what the auditor reports reaches Governance for the board. It audits nothing and supplies nothing to be audited. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The call for an audit | That an audit is due, or that the board or investors call for one (trigger of `mgmt:journey/outside-audit-cycle`) | Governance; Board of directors & advisors (external party, through an anti-corruption layer). For investors: Open, no link is recorded (entry, open question 10) | no | always |
| The auditor selected | Which party outside Durion the accountable role holder has selected | Corporate secretary (graph, accountable role; mode reason: "a Durion role holder selects and engages the auditor") | Open: a contact at the firm may be a person (entry, Personal data) | always, before the engagement |
| The order placed for the engagement | That the engagement of the firm chosen in Governance has been ordered through Procurement (Strategy & Governance 8) | Procurement (Corporate purchasing). Open: no context-map row carries it | no | always, before the engagement is handed over |
| The board's appointment of the auditor | That the board has appointed the auditor selected in Governance (Strategy & Governance 1: appointing the outside auditor is in the board's reserved set) | The board, through Board reporting (Governance) | no | always, before the engagement is handed over |
| The auditor's taking of the engagement | That the auditor takes the engagement | External auditors (external party, through an anti-corruption layer; context map: "The audit engagement Governance arranges") | no | always, for an auditor to stand as arranged |
| The auditor's report | Audit findings and management letters (context map, External auditors and Governance) | External auditors (external party, through an anti-corruption layer) | Open: whether a finding may name a person (entry, Personal data); held in Governance | when the auditor has reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The audit engagement | What the auditor is engaged to audit and that it reports to the board | External auditors (external party, through an anti-corruption layer) | no |
| *Proposed.* That an outside auditor is arranged | That Governance has arranged the audit engagement | Accounting & financial reporting (financial statement preparation contract, precondition 2); Compliance (control testing contract, precondition 4). Open: no context-map row carries it to either (open question 3) | no |
| The auditor's findings, for the board | Audit findings and management letters, recorded as coming from the outside auditor | Governance (Board reporting, same subdomain; its input "The outside auditor's findings") | Open, as for the input |
| The selected auditor, for ordering | Which firm Governance has chosen, for Procurement to order (Strategy & Governance 8) | *Proposed:* Procurement (Corporate purchasing). Open: no context-map row carries it | no |
| The auditor's findings, for follow-up | The findings, passed on by Governance (Strategy & Governance 8) | Compliance. Open: no context-map row carries them (open question 4) | Open, as for the input |

## Preconditions

1. An audit is due, or the board or investors call for one (trigger of `mgmt:journey/outside-audit-cycle`; "An outside auditor is arranged for an audit that is due", first Given).
2. For an engagement to be handed to an auditor: an auditor outside Durion has been chosen in Governance, the board has appointed it, and the engagement has been ordered through Procurement ("An outside auditor is arranged for an audit that is due"; "The board appoints the auditor chosen in Governance"; Strategy & Governance 1 and 8).
3. For the auditor's report to be recorded: an outside auditor has been arranged ("What the outside auditor reports reaches Governance for the board", first Given).

## Guarantees

1. An auditor that stands as arranged is a party outside Durion, engaged to audit Durion's books and controls and to report to the board ("An outside auditor is arranged for an audit that is due"; `mgmt:catalog/policy/outside-audit-arranged-in-governance`, points 1, 2 and 4).
2. No auditor stands as arranged until the accountable role holder has engaged it; material prepared with AI help engages nobody ("No auditor stands as arranged until a role holder has engaged it").
3. Where no outside auditor has been arranged, nothing is named as the outside auditor ("An audit is not supported by anyone as the auditor before an auditor is arranged").
4. What the outside auditor reports is available to board reporting for the board, recorded as coming from the outside auditor ("What the outside auditor reports reaches Governance for the board"; policy, point 2).
5. The arrangement audits nothing and supplies nothing to be audited: books and statements come from Accounting & financial reporting, control testing results from Compliance (graph edges of this capability; entry; no scenario).
6. The auditor is chosen in Governance, appointed by the board and ordered through Procurement; nothing is handed to an auditor the board has not appointed ("The board appoints the auditor chosen in Governance"; Strategy & Governance 1 and 8).
7. Governance passes the auditor's findings to Compliance ("Governance passes the auditor's findings to Compliance"; Strategy & Governance 8).

## Error behaviour

Codes marked *new* were proposed in an earlier run's notes. `mgmt.undecided.outside-auditor-appointment-by-the-board`, `mgmt.undecided.outside-provider-choice-owner` (for this contract) and `mgmt.undecided.audit-shortfall-link-not-agreed` are no longer used here (Strategy & Governance 1 and 8).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The arranged auditor is asked for, or the auditor's report is to be recorded, and no outside auditor has been arranged | `mgmt.not-ready.outside-auditor-not-arranged` | Nothing is named as the outside auditor (guarantee 3) | Takes it to Governance, which arranges the auditor |
| An engagement is to be handed over and the accountable role holder has selected no auditor | `mgmt.not-ready.outside-auditor-not-selected` (*new*) | Nothing is handed to any auditor (guarantee 2) | Has the Corporate secretary select an auditor |
| An engagement is to be handed over and the board has not appointed the auditor | `mgmt.not-ready.board-decision-not-given` | Nothing is handed to any auditor (guarantee 6) | Takes the selection to the board through Board reporting |
| *Proposed.* It is needed what makes an auditor independent, or what a selection is measured against | `mgmt.undecided.outside-auditor-independence-and-selection-criteria` (*new*) | Open; nothing is assumed about independence | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed what the audit covers or when it is due | `mgmt.undecided.outside-audit-scope-and-timing` (*new*) | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The engagement may need a signature, and who signs is not recorded | `mgmt.undecided.purchase-contract-and-signature` | Open: which listed signatory signs; the engagement is signed through Above-limit contract signature (Strategy & Governance 5) | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The auditor selected does not take the engagement | `mgmt.provider-unavailable.outside-auditor-does-not-take-engagement` (*new*) | No auditor stands as arranged | Open (entry, open question 9) |
| *Proposed.* The auditor's report is late or is not delivered | `mgmt.provider-unavailable.outside-auditor-report-not-delivered` (*new*) | Nothing is passed on as the auditor's findings | Open (entry, open question 9) |

## Rules enforced

- `mgmt:catalog/policy/outside-audit-arranged-in-governance`: points 1, 2 and 4 in guarantee 1; point 2 in guarantee 4; point 4 in the external-party rows of Inputs and Outputs.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: the engagement is ordered through Procurement (guarantee 6; Strategy & Governance 8 answers the policy's open question on the outside auditor).
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`: the engagement is signed through Above-limit contract signature (Strategy & Governance 5); which signatory is open.
- External parties connect through an anti-corruption layer (Management context map, section 3; no catalog rule): the external-party rows.

## Related capabilities

Edges to other capabilities of `mgmt:journey/outside-audit-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financial statement preparation (`mgmt:capability/financial-statement-preparation`) | requires | Outside auditor arrangement | Its precondition 2 ("Governance has arranged an outside auditor") holds only because this capability produced the arranged auditor (financial statement preparation contract). The edge starts at the other capability |
| Control testing (`mgmt:capability/control-testing`) | requires | Outside auditor arrangement | Its precondition 4 ("For the outside auditor's testing: Governance has arranged the outside auditor") holds only because of this capability (control testing contract). The edge starts at the other capability |
| Outside auditor arrangement | requires | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | Precondition 2: the engagement is ordered through Procurement (Strategy & Governance 8) |
| Outside auditor arrangement | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 2: the board appoints the auditor (Strategy & Governance 1), and the outside auditor reports to the board (Strategy & Governance 8; the graph's edge). The earlier "precedes" row for the findings was removed: the graph holds only `requires`, which already gives the order (contract-tables review, 13 December 2026) |
| Outside auditor arrangement | precedes | Control remediation follow-up (`mgmt:capability/control-remediation-follow-up`) | Governance passes the findings to Compliance (guarantee 7; Strategy & Governance 8) |

The audit firm is chosen in Governance, not in Vendor sourcing and selection (Strategy & Governance 8), so no edge to that capability. No edge is reported to Period close or Corporate records keeping: nothing beyond the stage order links them to this capability.

## Links

- Capability entry: [`../capabilities/outside-auditor-arrangement.md`](../capabilities/outside-auditor-arrangement.md)
- Specification: [`../specifications/outside-auditor-arrangement.feature`](../specifications/outside-auditor-arrangement.feature)
- Rules: [`../policies/outside-audit-arranged-in-governance.md`](../policies/outside-audit-arranged-in-governance.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md)
- Decisions: Management domain map, Decisions from review: "Is there an independent audit of Durion's books and controls?"; "Are the board member, the outside auditor and the registered agent roles?"; "Can someone outside Durion hold a role, given that external parties connect through an anti-corruption layer?"
- Cross-domain contracts it relies on: none. The external auditors are an external party, not a domain. No context-map row links Governance with Accounting & financial reporting, Compliance or Procurement for the audit.

## Open questions

1. Settled on 7 December 2026 (Strategy & Governance 1): the board appoints the auditor.
2. Settled on 7 December 2026 (Strategy & Governance 8): the firm is chosen in Governance and ordered through Procurement. No context-map row carries the selection to Procurement yet.
3. No context-map row carries "an outside auditor is arranged" to Accounting & financial reporting or to Compliance, though their contracts depend on it (entry, open question 5).
4. Settled on 7 December 2026 (Strategy & Governance 8): Governance passes the findings to Compliance. No context-map row carries them yet.
5. Independence and selection criteria, the audit's scope and timing, the signature of the engagement, and what follows when the auditor does not take the engagement or reports late (entry, open questions 3, 4, 7 and 9).
6. Whether the link with the external auditors should have a contract of its own: the template allows an external party as one end of a cross-domain contract, and the standing brief covers hand-overs to another domain only (the same question as board reporting contract, open question 2).
7. No guarantee here rests on a legal rule: what Delaware law, US federal law, the states involved, the corporate documents or investor agreements require of the audit, and where Canada differs, has no source in the RAG (entry, open question 12).
