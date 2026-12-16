---
id: mgmt:catalog/contract/investor-pitching
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/investor-pitching
graph_nodes: [mgmt:capability/investor-pitching]
sources:
  - mgmt:catalog/capability/investor-pitching
  - mgmt:catalog/specification/investor-pitching
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/capital-allocation
  - mgmt:catalog/contract/disclosure-policy
  - mgmt:catalog/contract/due-diligence-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Investor pitching: capability contract

Promises the corporation that the case for investment put to prospective investors is sized to the funding need in the capital plan, is presented by a person, and uses only material that has passed the disclosure gate. It agrees no term and commits the company to nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The funding need | The funding need in the capital plan (context map: "Funding needs") | Capital planning (same domain); Treasurer | no | always |
| That a raise has been decided | The decision to raise. *Proposed:* Open: where it sits (entry, open question 1) | *Proposed:* Open | no | always |
| That the material is cleared for release | That it is approved under the disclosure policy and has passed the disclosure gate | Governance and Compliance (context map, section 3). *Proposed:* Open: no row carries the disclosure policy to New investor relations | no | always, before anything is presented |
| The prospective investor | Which prospective investor the case is presented to | Prospective investors (external party, through an anti-corruption layer); held in New investor relations | yes: the identity of the prospective investor and of the people acting for it | when the case is presented |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The pitch material, prepared | The case for investment, sized to the funding need | Investor relations officer; then the disclosure gate (Governance and Compliance) | no |
| The case presented | The case for investment, in material cleared for release | Prospective investors (external party, through an anti-corruption layer) | no |
| The first contact, in the investor record | *Proposed:* shape only; what the record holds is not stated (entry, open question 5) | New investor relations | yes (the investor's identity) |

## Preconditions

1. The capital plan shows a funding need (context map, Capital planning to New investor relations; journey, stage 1; "The case for investment is sized to the funding need in the capital plan", first Given).
2. A raise has been decided (journey, stage 2; same scenario, second Given). Open: where the decision sits.
3. For presenting: the material has passed the disclosure gate ("The case is presented with material cleared for release", second Given; disclosure gate policy, points 2 and 3).

## Guarantees

1. The amount the case asks for is the funding need in the capital plan ("The case for investment is sized to the funding need in the capital plan").
2. Only material that has passed the disclosure gate is presented; internal plans and the portfolio model are never exposed directly ("The case is presented with material cleared for release"; "Material that has not passed the disclosure gate is not presented").
3. *Proposed.* A person presents the case and answers; preparing material presents nothing ("A person presents the case and answers the prospective investor"; rests on the capability's candidate mode).
4. Presenting the case agrees no term and commits the company to nothing ("Presenting the case agrees no term").
5. A prospective investor the case is presented to is in the investor record from first contact ("The case is presented with material cleared for release"; context map, "One investor record from first contact to reporting"). What the record holds is *Proposed* shape.

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The case is to be prepared and the capital plan shows no sized funding need | `mgmt.not-ready.funding-need-not-sized` | No case is prepared on an assumed amount (guarantee 1) | Takes it to Capital planning |
| The case is to be prepared or presented and no raise has been decided | `mgmt.not-ready.raise-not-decided` | Nothing is presented | Waits for the decision to raise |
| *Proposed.* It must be settled where the decision to raise sits | `mgmt.undecided.decision-to-raise-authority` | Nothing is assumed about who decides | Stops and raises the open question (entry, open question 1) |
| The case is to be presented and its material has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is presented (guarantee 2) | Takes the material through the disclosure gate |
| *Proposed.* The material is not cleared under the disclosure policy | `mgmt.declined.material-not-cleared-under-disclosure-policy` | The material is not presented | Changes the material and puts it to the gate again |
| *Proposed.* What the disclosure policy allows a prospective investor to see, or whether an undertaking of confidence comes first, is not recorded | `mgmt.undecided.disclosure-clearance-for-due-diligence` | Nothing is presented on an assumption | Stops and raises the open question (entry, open questions 2 and 6) |
| *Proposed.* It must be settled which prospective investors may be approached, or how | `mgmt.undecided.prospective-investor-approach-rules` | Nobody is approached on an assumed rule | Stops and raises the open question with Compliance (entry, open question 3) |
| *Proposed.* A prospective investor asks for something the cleared material does not hold | `mgmt.undecided.answers-beyond-cleared-pitch-material` | Nothing beyond the cleared material is given | Stops and raises the open question (entry, open question 4); a due diligence request is answered in due diligence support |
| *Proposed.* The prospective investor withdraws | `mgmt.withdrawn.prospective-investor-withdrew` | Nothing further is presented to that investor. Open: what is kept in the investor record | Open |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 3 and guarantee 2.
- Management context map, Capital planning to New investor relations, "Raises are sized to the plan" (no catalog entry): precondition 1 and guarantee 1.
- *Proposed.* The capability's candidate mode (graph): guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Raising capital from new investors* (`mgmt:journey/capital-raise`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investor pitching | requires | Capital allocation (`mgmt:capability/capital-allocation`) | Precondition 1 (the capital plan shows a funding need) holds only because the capital plan produced it; stage 1, "Sizing of the funding need" |
| Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | precedes | Investor pitching | Order only: stage 1 before stage 3. No source says the funding need is read from the cash forecast |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | Investor pitching | Order only: stage 2 before stage 3. Precondition 2 is the decision to raise, but where it sits is a recorded gap, so no `requires` |
| Board reporting (`mgmt:capability/board-reporting`) | precedes | Investor pitching | Order only: stage 2 before stage 3, for the same reason |
| Investor pitching | requires | Disclosure policy (`mgmt:capability/disclosure-policy`) | Precondition 3: material is cleared under the disclosure policy, which must be in force; stage 3 |
| Investor pitching | triggers | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Prepared material is put to the disclosure gate; the presentation then waits for the outcome, so the pair is reported as `triggers`, not a two-way `requires`; stage 3 |
| Investor pitching | precedes | Due diligence support (`mgmt:capability/due-diligence-support`) | Order only: stage 3 before stage 4 |

## Links

- Capability entry: [`../capabilities/investor-pitching.md`](../capabilities/investor-pitching.md)
- Specification: [`../specifications/investor-pitching.feature`](../specifications/investor-pitching.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"
- Cross-domain contracts it relies on: none written. Prospective investors are an external party. The row "Compliance to New investor relations, Securities and offering rules" is for Compliance to write. No row carries the disclosure policy to New investor relations.

## Open questions

1. Precondition 2 has no source that says who makes it true (entry, open question 1).
2. Precondition 3 has no link that carries the disclosure policy to New investor relations (entry, open question 2).
3. The codes `mgmt.not-ready.communication-not-cleared-at-disclosure-gate`, `mgmt.declined.material-not-cleared-under-disclosure-policy` and `mgmt.undecided.disclosure-clearance-for-due-diligence` are reused with the meaning they have in `errors.md`; the last one's name speaks of due diligence and its wording there needs widening to pitch material.
4. Which prospective investors may be approached and how (entry, open question 3).
5. The investor record row is *Proposed* shape (entry, open question 5).
