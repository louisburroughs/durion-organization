---
id: mgmt:catalog/contract/disclosure-policy
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/disclosure-policy
graph_nodes: [mgmt:capability/disclosure-policy]
sources:
  - mgmt:catalog/capability/disclosure-policy
  - mgmt:catalog/specification/disclosure-policy
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
---

# Disclosure policy: capability contract

Promises every subdomain that prepares material for an outside audience one disclosure policy in force, decided by people, and one answer from Governance's half of the disclosure gate: cleared under the policy, or held back with the reason. It promises nothing for Compliance's half of the gate, and it states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed disclosure policy, or a change to it | A draft; never the policy | Governance (Governance rules steward) | no | when the policy is set or changed |
| The decision on the policy | That people have decided the policy: by Management Team consensus (Strategy & Governance 1) | Management Team | no | before a policy is in force |
| Compliance's check against obligations | The outcome of Compliance's half, as an input to the one decision (Strategy & Governance 10) | Compliance (`mgmt:capability/outbound-disclosure-compliance-check`) | no | when material is checked |
| The material for an outside audience | What is to leave the company, and for which audience | The subdomain that prepared it: Brand & corporate communications (corporate communications), Existing investor relations (investor reporting), others. Open: which material must come (entry, open question 4) | *Proposed:* Open: depends on the material | when material is checked |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The disclosure policy in force | What information may leave the company and to whom | Existing investor relations (context-map row); every subdomain that prepares material for an outside audience (Open: no row beyond that one) | no |
| The outcome of the check against the policy | One decision, cleared or held back with the reason, taking Compliance's check as an input | The subdomain that brought the material (the submitter), which is told | no |

## Preconditions

1. For a policy to be in force: people have decided it; a draft is not enough ("A draft is not the disclosure policy").
2. For a check: a disclosure policy is in force ("Material cleared under the disclosure policy may leave the company").
3. For a check: the material has been brought to the gate by the subdomain that prepared it.

## Guarantees

1. There is one disclosure policy in force, kept in Governance, and it is what material is checked against ("Material cleared under the disclosure policy may leave the company"; policy, point 1).
2. A draft is never used or published as the disclosure policy ("A draft is not the disclosure policy").
3. Material is shown as having passed Governance's half of the gate only when it was cleared under the policy in force ("Material cleared under the disclosure policy may leave the company"; "Material that has not passed the disclosure gate does not leave the company").
4. Material that exposes an internal plan or the portfolio model directly is held back with the reason ("Internal plans and the portfolio model are not exposed directly").
5. What may be said to investors is what the policy in force allows ("What is said to investors follows the disclosure policy").
6. *Proposed.* The check changes nothing in the material and releases nothing: the material stays with the subdomain that prepared it, which releases it. No scenario.
7. There is one disclosure gate: it gives one decision, in Disclosure policy, with Compliance's check against obligations as an input, and the submitter is told that decision (Strategy & Governance 10).
8. Deal material passes the gate before it leaves the company (Strategy & Governance 10).
9. A briefing or a media answer that a person gives needs no further clearance from this capability (Strategy & Governance 10).

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md); all below are new with this contract unless marked. Strategy & Governance 10 settled how the two halves combine, and Strategy & Governance 1 settled who decides (Management Team consensus, since the policy is not in the board's reserved set), so `mgmt.undecided.disclosure-gate-two-halves` and `mgmt.undecided.disclosure-policy-decision-authority` are no longer used here (the second retired by The Board in the second confirmation cycle, C-07).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The policy is asked for, or material is brought to the gate, and no policy is in force | `mgmt.not-found.disclosure-policy-not-in-force` | Nothing is cleared (guarantee 3) | Stops; what may leave meanwhile is open (entry, open question 1) |
| A draft is to be published as the policy and no person has decided it | `mgmt.not-ready.disclosure-policy-not-decided` | The policy in force stands (guarantee 2) | Takes the draft to the decision |
| The material is not cleared under the policy | `mgmt.declined.material-not-cleared-under-disclosure-policy` | The material is held back with the reason and does not pass the gate | Changes the material and brings it again, or does not release it |
| The material exposes an internal plan or the portfolio model directly | `mgmt.declined.internal-plan-or-portfolio-model-not-for-release` | The material is held back (guarantee 4) | Changes the material |
| *Proposed.* It cannot be told whether this kind of material must pass the gate | `mgmt.undecided.disclosure-gate-scope` | Nothing is assumed | Stops and raises the open question (entry, open question 4). For a board pack the existing `mgmt.undecided.board-pack-disclosure-gate` names the same gap |
| *Proposed.* The policy changes while material cleared under the earlier one has not been released | `mgmt.undecided.disclosure-policy-changed-while-relied-on` | Open | Stops and raises the open question |
| *Proposed.* Material is found to have left the company without passing the gate | `mgmt.undecided.material-left-without-passing-gate` | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: guarantees 1, 3, 4 and 5; the two `declined` errors.
- Guarantee 2 rests on the accepted specification's scenario "A draft is not the disclosure policy", not on a catalog rule.
- No external constraint is enforced: no law on disclosure is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate communications (`mgmt:capability/corporate-communications`) | requires | Disclosure policy | A communication is released only when it has passed the disclosure gate (corporate communications contract, precondition 3; graph edge "the disclosure policy communications must pass") |

## Links

- Capability entry: [`../capabilities/disclosure-policy.md`](../capabilities/disclosure-policy.md)
- Specification: [`../specifications/disclosure-policy.feature`](../specifications/disclosure-policy.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Strategy & Governance 1 and 10 (`decisions-steward-survey.md`, part of the Management domain map's Decisions from review), and the Governance row of the domain map.
- Cross-domain contracts it relies on: [`governance-to-existing-investor-relations-disclosure-policy`](governance-to-existing-investor-relations-disclosure-policy.md).

## Open questions

1. No context-map row carries material to the gate, or the outcome back, for any subdomain; the only row is the policy to Existing investor relations. Governance and Brand & corporate communications share one domain, so none is needed between them. No row links Governance and Compliance for the shared gate (section 1 has none), though the two are in different domains.
2. Whether defining the policy and checking against it are one capability or two (entry, open question 2); the operations follow the journeys and keep both.
3. Guarantee 6 has no scenario.
4. The policy's content and the gate's scope beyond deal material and a person's own briefing (entry, open questions 1 and 4). Who decides the policy and how the halves combine are settled (Strategy & Governance 1 and 10).
