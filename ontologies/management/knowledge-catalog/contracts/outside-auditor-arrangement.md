---
id: mgmt:catalog/contract/outside-auditor-arrangement
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/outside-auditor-arrangement
graph_nodes: [mgmt:capability/outside-auditor-arrangement]
sources:
  - mgmt:catalog/capability/outside-auditor-arrangement
  - mgmt:catalog/specification/outside-auditor-arrangement
  - mgmt:catalog/policy/outside-audit-arranged-in-governance
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/financial-statement-preparation
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - mgmt:catalog/contract/corporate-purchasing
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Outside auditor arrangement: capability contract

Promises the board, and the subdomains whose books and controls are audited, that whoever is named as the outside auditor is a party outside Durion that a role holder has engaged to audit Durion's books and controls and to report to the board, and that what the auditor reports reaches Governance for the board. It audits nothing and supplies nothing to be audited. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The call for an audit | That an audit is due, or that the board or investors call for one (trigger of `mgmt:journey/outside-audit-cycle`) | Governance; Board of directors & advisors (external party, through an anti-corruption layer). For investors: Open, no link is recorded (entry, open question 10) | no | always |
| The auditor selected | Which party outside Durion the accountable role holder has selected | Corporate secretary (graph, accountable role; mode reason: "a Durion role holder selects and engages the auditor") | Open: a contact at the firm may be a person (entry, Personal data) | always, before the engagement |
| The chosen supplier, where the firm is chosen in Procurement | Which supplier stands as chosen for the need (Management glossary, "Chosen supplier") | Procurement (graph edge: "support for the engagement of the audit firm as a corporate vendor"). Open: no context-map row carries it, and whether the firm is chosen there is not decided (open question 2) | no | Open |
| The board's appointment of the auditor | Open: whether the board itself appoints the auditor is not decided (journey, stage 1 gap) | Board of directors & advisors (external party) | no | Open |
| The auditor's taking of the engagement | That the auditor takes the engagement | External auditors (external party, through an anti-corruption layer; context map: "The audit engagement Governance arranges") | no | always, for an auditor to stand as arranged |
| The auditor's report | Audit findings and management letters (context map, External auditors and Governance) | External auditors (external party, through an anti-corruption layer) | Open: whether a finding may name a person (entry, Personal data); held in Governance | when the auditor has reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The audit engagement | What the auditor is engaged to audit and that it reports to the board | External auditors (external party, through an anti-corruption layer) | no |
| That an outside auditor is arranged | That Governance has arranged the audit engagement | Accounting & financial reporting (financial statement preparation contract, precondition 2); Compliance (control testing contract, precondition 4). Open: no context-map row carries it to either (open question 3) | no |
| The auditor's findings, for the board | Audit findings and management letters, recorded as coming from the outside auditor | Governance (Board reporting, same subdomain; its input "The outside auditor's findings") | Open, as for the input |
| The shortfalls the audit found, for follow-up | Open: the journey's outcome has them with Compliance; no context-map row carries them and it is not recorded which capability passes them on (open question 4) | Compliance | Open |

## Preconditions

1. An audit is due, or the board or investors call for one (trigger of `mgmt:journey/outside-audit-cycle`; "An outside auditor is arranged for an audit that is due", first Given).
2. For an engagement to be handed to an auditor: the accountable role holder has selected an auditor outside Durion ("An outside auditor is arranged for an audit that is due", second Given; graph mode reason).
3. For the auditor's report to be recorded: an outside auditor has been arranged ("What the outside auditor reports reaches Governance for the board", first Given).

## Guarantees

1. An auditor that stands as arranged is a party outside Durion, engaged to audit Durion's books and controls and to report to the board ("An outside auditor is arranged for an audit that is due"; `mgmt:catalog/policy/outside-audit-arranged-in-governance`, points 1, 2 and 4).
2. No auditor stands as arranged until the accountable role holder has engaged it; material prepared with AI help engages nobody ("No auditor stands as arranged until a role holder has engaged it"). Rests on the capability's candidate mode.
3. Where no outside auditor has been arranged, nothing is named as the outside auditor ("An audit is not supported by anyone as the auditor before an auditor is arranged").
4. What the outside auditor reports is available to board reporting for the board, recorded as coming from the outside auditor ("What the outside auditor reports reaches Governance for the board"; policy, point 2).
5. The arrangement audits nothing and supplies nothing to be audited: books and statements come from Accounting & financial reporting, control testing results from Compliance (graph edges of this capability; entry; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The arranged auditor is asked for, or the auditor's report is to be recorded, and no outside auditor has been arranged | `mgmt.not-ready.outside-auditor-not-arranged` | Nothing is named as the outside auditor (guarantee 3) | Takes it to Governance, which arranges the auditor |
| An engagement is to be handed over and the accountable role holder has selected no auditor | `mgmt.not-ready.outside-auditor-not-selected` (*new*) | Nothing is handed to any auditor (guarantee 2) | Has the Corporate secretary select an auditor |
| It is needed whether the board itself appoints the auditor | `mgmt.undecided.outside-auditor-appointment-by-the-board` (*new*) | Open; guarantee 2 still holds | Stops and raises the open question (entry, open question 1) |
| It is needed whether the audit firm is chosen in Procurement or in Governance | `mgmt.undecided.outside-provider-choice-owner` | Open | Stops and raises the open question (entry, open question 2) |
| It is needed what makes an auditor independent, or what a selection is measured against | `mgmt.undecided.outside-auditor-independence-and-selection-criteria` (*new*) | Open; nothing is assumed about independence | Stops and raises the open question (entry, open question 3) |
| It is needed what the audit covers or when it is due | `mgmt.undecided.outside-audit-scope-and-timing` (*new*) | Open | Stops and raises the open question (entry, open question 4) |
| The engagement may need a signature, and who signs is not recorded | `mgmt.undecided.purchase-contract-and-signature` | Open; the delegated signature limits are not defined | Stops and raises the open question (entry, open question 7) |
| The auditor selected does not take the engagement | `mgmt.provider-unavailable.outside-auditor-does-not-take-engagement` (*new*) | No auditor stands as arranged | Open (entry, open question 9) |
| The auditor's report is late or is not delivered | `mgmt.provider-unavailable.outside-auditor-report-not-delivered` (*new*) | Nothing is passed on as the auditor's findings | Open (entry, open question 9) |
| The shortfalls an audit found are to reach Compliance and no agreed link carries them | `mgmt.undecided.audit-shortfall-link-not-agreed` | Open; the findings still reach board reporting (guarantee 4) | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/outside-audit-arranged-in-governance`: points 1, 2 and 4 in guarantee 1; point 2 in guarantee 4; point 4 in the external-party rows of Inputs and Outputs.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: its open question on the outside auditor shows as the error `mgmt.undecided.outside-provider-choice-owner`.
- External parties connect through an anti-corruption layer (Management context map, section 3; no catalog rule): the external-party rows.

## Related capabilities

Edges to other capabilities of `mgmt:journey/outside-audit-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financial statement preparation (`mgmt:capability/financial-statement-preparation`) | requires | Outside auditor arrangement | Its precondition 2 ("Governance has arranged an outside auditor") holds only because this capability produced the arranged auditor (financial statement preparation contract). The edge starts at the other capability |
| Control testing (`mgmt:capability/control-testing`) | requires | Outside auditor arrangement | Its precondition 4 ("For the outside auditor's testing: Governance has arranged the outside auditor") holds only because of this capability (control testing contract). The edge starts at the other capability |
| Outside auditor arrangement | precedes | Board reporting (`mgmt:capability/board-reporting`) | Order of the journey (stage 1, then stage 3). The board reporting contract takes the outside auditor's findings as an input "when the auditor has reported", not as a numbered precondition, so no `requires` is reported |

Vendor sourcing and selection and Corporate purchasing are in the same stage. No source shows whether the audit firm is chosen and ordered there, or in what order (open question 2), so no edge is reported. No edge is reported to Period close, Corporate records keeping or Control remediation follow-up: nothing beyond the stage order links them to this capability, and the link that would carry shortfalls to Compliance is not agreed.

## Links

- Capability entry: [`../capabilities/outside-auditor-arrangement.md`](../capabilities/outside-auditor-arrangement.md)
- Specification: [`../specifications/outside-auditor-arrangement.feature`](../specifications/outside-auditor-arrangement.feature)
- Rules: [`../policies/outside-audit-arranged-in-governance.md`](../policies/outside-audit-arranged-in-governance.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Is there an independent audit of Durion's books and controls?"; "Are the board member, the outside auditor and the registered agent roles?"; "Can someone outside Durion hold a role, given that external parties connect through an anti-corruption layer?"
- Cross-domain contracts it relies on: none. The external auditors are an external party, not a domain. No context-map row links Governance with Accounting & financial reporting, Compliance or Procurement for the audit.

## Open questions

1. Whether the board itself appoints the auditor (entry, open question 1). Guarantee 2 rests on the candidate mode only.
2. Whether the audit firm is chosen and ordered through Procurement, and by which link the need or the chosen supplier crosses (entry, open question 2). Needs agreement from `mgmt-shared-operations`.
3. No context-map row carries "an outside auditor is arranged" to Accounting & financial reporting or to Compliance, though their contracts depend on it (entry, open question 5).
4. No context-map row carries the shortfalls an audit finds to Compliance (entry, open question 6). Needs agreement from `mgmt-risk-compliance`.
5. Independence and selection criteria, the audit's scope and timing, the signature of the engagement, and what follows when the auditor does not take the engagement or reports late (entry, open questions 3, 4, 7 and 9).
6. Whether the link with the external auditors should have a contract of its own: the template allows an external party as one end of a cross-domain contract, and the standing brief covers hand-overs to another domain only (the same question as board reporting contract, open question 2).
7. No guarantee here rests on a legal rule: what Delaware law, US federal law, the states involved, the corporate documents or investor agreements require of the audit, and where Canada differs, has no source in the RAG (entry, open question 12).
