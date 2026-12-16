---
id: mgmt:catalog/contract/outbound-disclosure-compliance-check
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/outbound-disclosure-compliance-check
graph_nodes: [mgmt:capability/outbound-disclosure-compliance-check]
sources:
  - mgmt:catalog/capability/outbound-disclosure-compliance-check
  - mgmt:catalog/specification/outbound-disclosure-compliance-check
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/disclosure-policy
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-051)
---

# Outbound disclosure compliance check: capability contract

Promises every subdomain that prepares material for an outside audience one answer from Compliance's half of the disclosure gate: cleared against the published obligations, or returned for change or stopped with the obligation the result rests on, and never before a role holder has approved it. It promises nothing for Governance's half of the gate, gives no advice on how to meet an obligation, and states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The material for an outside audience | What is to leave the company, and for which audience | The subdomain that prepared it. In `mgmt:journey/capital-raise`: New investor relations (the pitch and its materials). Every outward raise document comes, including offering filings from New investor relations and periodic disclosures from Existing investor relations, after outside counsel has prepared them (steward survey Finance & Investor Relations 14). *Proposed:* Open: which other material must come (entry, open question 2) | *Proposed:* Open: depends on the material (entry, open question 7) | always |
| The published obligations that apply | The published version of the obligations register, for the subject and place of the material | Compliance (`mgmt:capability/obligations-register-publication`) | no | always |
| *Proposed.* Where the audience is | Which US states, and Canadian provinces, are involved | Open: not listed anywhere | no | when an obligation depends on the place |
| The approval of the result | That the accountable role holder has approved the result of the check | Compliance officer | no | always, before a result is given out |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared result, for approval | What the check found; a finding, not the outcome | Compliance officer | no |
| The outcome of the check against obligations | Cleared against obligations, or returned for change or stopped with the obligation it rests on. An input to the one decision of the disclosure gate, not a decision of its own | Governance (Disclosure policy), which gives the gate's one decision and tells the one who brought the material (steward survey Strategy & Governance 10) | no |

## Preconditions

1. The material has been brought to the disclosure gate by the subdomain that prepared it (entry, "Starts when"; scenario "Material that meets the published obligations passes Compliance's half of the gate", first Given).
2. The obligations that apply to the material are in the published version of the obligations register (`mgmt:capability/obligations-register-publication`; same scenario, second Given; "The check uses the obligations as published").

## Guarantees

1. Material is shown as cleared against obligations only when it was checked against the published version of the obligations register and found to meet it ("Material that meets the published obligations passes Compliance's half of the gate"; "The check uses the obligations as published").
2. Material that does not meet a published obligation is returned for change or stopped, and the one who brought it is told which obligation the result rests on ("Material that does not meet an obligation is not cleared").
3. No result is given out until the accountable role holder has approved it; a prepared result clears nothing ("A result is not given out until a role holder has approved it").
4. The outcome is an input to the one decision the disclosure gate gives in Disclosure policy (Governance), which tells the one who brought the material: material is never shown as having passed the disclosure gate on this outcome alone ("Compliance's result is one half of the disclosure gate"; policy, point 2; steward survey Strategy & Governance 10; confirmations of 10 December 2026, point 16).
5. The check changes nothing in the material and releases nothing: the material stays with the subdomain that prepared it, which releases it. No scenario; it mirrors guarantee 6 of the disclosure policy contract.
6. The outcome names an obligation and gives no advice on how to meet it: explanation and help sit in Business Support (obligations policy, point 4). No scenario.
7. The outcome rests on legal obligations, so the step that relies on it waits for it. In a product's sale or spin-off (`mgmt:journey/product-sale-or-spin-off`), the check is a step of stage 7, and material for the buyer or the public does not leave before it ("In a product's sale, the check is a step of stage 7 and release waits for it"; steward survey Risk & Compliance 12).
8. Every outward document of a capital raise passes this check before it leaves: offering filings, which New investor relations submits, and periodic disclosures, which Existing investor relations submits, are submitted only after outside counsel has prepared them and this check has cleared them ("Every outward raise document passes the check before it is submitted"; steward survey Finance & Investor Relations 14). A securities regulator's inquiry on them is led in Government inquiry response.

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). Codes marked *new* are proposed in this run's notes and are not there yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The material does not meet a published obligation | `mgmt.declined.material-not-cleared-against-obligations` (*new*) | The material is returned for change or stopped, with the obligation (guarantee 2), and does not pass the gate | Changes the material and brings it again, or does not release it. *Proposed:* Open: when stopped material may be brought again |
| The outcome is asked for, or relied on, and the role holder has not approved the result | `mgmt.not-ready.compliance-check-result-not-approved` (*new*) | Nothing is shown as cleared (guarantee 3) | Takes the prepared result to approval |
| A result is asked for and no check is recorded for the material | `mgmt.not-found.compliance-check-not-found` (*new*) | Nothing is shown as cleared | Brings the material to the gate |
| *Proposed.* No obligation is published for the subject and place of the material | `mgmt.undecided.compliance-check-without-published-obligations` (*new*) | Nothing is cleared, and the absence is not a statement that no obligation exists (see `mgmt.not-found.obligation-not-in-register`) | Stops and raises the open question (entry, open question 3) |
| *Proposed.* An obligation depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question |
| *Proposed.* It cannot be told whether this kind of material must pass the gate | `mgmt.undecided.disclosure-gate-scope` | Nothing is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The material was changed after it was cleared against obligations | `mgmt.undecided.material-changed-after-compliance-clearance` (*new*) | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Material is found to have left the company without passing the gate | `mgmt.undecided.material-left-without-passing-gate` | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 1, guarantees 2 and 4, and the `declined` error (points 2 and 3).
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 2 and guarantee 1 (points 1 and 2); guarantee 6 (point 4).
- Guarantee 3 rests on the accepted entry, Exceptions, not on a catalog rule.
- No external constraint is enforced: no law on what may or must be said to an outside audience is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/capital-raise`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Outbound disclosure compliance check | parallel_with | Disclosure policy (`mgmt:capability/disclosure-policy`) | The two halves of one gate, both in stage 3; no source makes one wait for the other in this journey. (`mgmt:journey/outbound-disclosure-check` lists the policy check at stage 2 and this check at stage 3; that is another journey) |
| Investor pitching (`mgmt:capability/investor-pitching`) | triggers | Outbound disclosure compliance check | Prepared material is put to the gate and the presentation waits for the outcome (journey stage 3; Management context map section 3; graph edge; the investor-pitching contract reports the same `triggers`). Replaces an earlier `requires` |
| Outbound disclosure compliance check | precedes | Due diligence support (`mgmt:capability/due-diligence-support`) | Order only: stage 3 before stage 4. Whether the stage 3 clearance covers what is released in due diligence is not stated, so no `requires` |

*Decided 11 December 2026 (fourth open register, mgmt4-051, option A):* the journey also uses this capability at stage 6 (offering filings), with the edge note "at stage 6 the check covers what is filed and anything changed since the stage 3 check" (guarantee 8; policy `disclosure-gate-for-what-leaves-the-company`, points 2 and 3). `mgmt:capability/disclosure-policy` is not added at stage 6: it is a rule the check applies, not a step (`mgmt-strategy-governance`). No typed edge to the stage 6 capabilities is claimed here.

## Links

- Capability entry: [`../capabilities/outbound-disclosure-compliance-check.md`](../capabilities/outbound-disclosure-compliance-check.md)
- Specification: [`../specifications/outbound-disclosure-compliance-check.feature`](../specifications/outbound-disclosure-compliance-check.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: steward survey Strategy & Governance 10 (one gate, one decision in Disclosure policy, this check an input); steward survey Risk & Compliance 12 (`ontologies/management/domain-models/decisions-steward-survey.md`): the check is a step of a sale's stage 7, and a step that relies on a Compliance result resting on a legal obligation waits for it. Otherwise the gate rests on the context map's design text and the graph's candidate capability.
- Cross-domain contracts it relies on: none written. The row "Compliance to New investor relations, Securities and offering rules" carries rules, not material or a check result; it belongs with the obligations register's outputs and no contract for it exists yet.

## Open questions

1. Only New and Existing investor relations have a context-map row carrying material to the check and the result back (Finance & Investor Relations 14); no row does for any other subdomain, and none links Governance and Compliance for the shared gate (entry, open question 8). The same gap is recorded on Governance's side (disclosure policy contract, open question 1).
2. *Settled (steward survey Strategy & Governance 10; confirmations of 10 December 2026, point 16):* one gate in Disclosure policy gives one decision with Compliance's check as an input and tells the submitter (guarantee 4); `mgmt.undecided.disclosure-gate-two-halves` is no longer raised here. The capability entry's open question 1 is closed with it.
3. Precondition 2 cannot be met today for a capital raise: nothing on securities and offering rules is published in the register (entry, open question 3).
4. Guarantees 5 and 6 have no scenario.
5. The Management glossary's "Disclosure gate" and "Cleared for release" are marked to be confirmed by this domain and by Strategy & Governance. As used here they are consistent with the glossary; "cleared against obligations" (this half only) is narrower than "cleared for release" (both halves) and is a new term in this run's notes.
