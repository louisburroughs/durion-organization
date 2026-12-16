---
id: pt:catalog/contract/catalog-version-history
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/catalog-version-history
graph_nodes: [pt:capability/catalog-version-history]
sources:
  - pt:catalog/capability/catalog-version-history
  - pt:catalog/specification/catalog-version-history
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/who-may-request-a-legal-hold
  - pt:catalog/contract/product-handover
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-39, R-44, pt3-043.2)
---

# Catalog version history: capability contract

Promises the team, and whoever must answer for what the product's rules were, that the version of a term or rule in force at a given time, and who approved it, can be established from the history, and that no earlier version is lost when meaning changes. It promises that the history judges, approves and corrects nothing. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved meaning of a term or rule | A term, policy, invariant, state model or specification whose meaning has been approved | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`) | *Proposed:* no (Open: open question 3) | to record a version |
| Who approved it | The source of authority for the approval: "the team" with the id of the team decision record, where consensus is needed; the role id the team's decision rights name, for an ordinary entry; never a person's name (R-39) | Catalog stewardship & change control (Meaning approval); recorded by the Catalog steward (`pt:role/catalog-steward`) | no (R-39) | to record a version |
| When the version came into force | A point in time: the release that carries the change (Product Evolution 16) | Catalog stewardship & change control; *Proposed:* the release from Release planning and rollback (DevOps). No context-map row carries the release here | no | once the change is released |
| Which term or rule, and which time, is asked about | A question about the history | Catalog steward; Contract and tool curator; Continuity steward | no | to establish a version in force |
| The versions of contracts, API documentation, permissions and the MCP catalog generated from the catalog | A fact about what was generated | Contracts & MCP tool catalog (same domain; Contract and tool curator) | no | to record the tie |
| That a legal hold covers catalog history the team holds, or no longer does | A fact about the records | *Proposed:* Records management & retention, Business Support Team. No context-map row carries it to this subdomain (open question 1) | *Proposed:* Open: whether a hold names a person is not recorded | when a hold is applied or lifted |
| *Proposed.* How long catalog history is kept | The retention schedule's rule for this kind of record | Records management & retention, Business Support Team. No period is recorded and no row carries it (open question 1) | no | to dispose of history |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded version | That a version of a term or rule is in the history, with when it came into force and who approved it | Catalog stewardship & change control (Approved knowledge publishing; Catalog change control) | no (R-39) |
| The version in force at a given time | Which version of a term or rule was in force, and who approved it | Catalog steward; Contract and tool curator; Continuity steward | no (R-39) |
| The tie to the catalog version | Which catalog version a contract, the API documentation, the permissions record or the MCP catalog was generated from | Contracts & MCP tool catalog (Contract and tool curator) | no |
| The whole catalog history, with its holds, for a transfer | Every recorded version, and the legal holds that cover any of it, passing on a transfer (Product Evolution 15) | Continuity steward, Product succession & continuity (Product handover), for the receiving team. *Proposed:* No context-map row carries it yet (listed in the Product Evolution survey knock-on notes) | no approver is a person (R-39); *Proposed:* what the evidence brings is open question 3 |

## Preconditions

1. To record a version: the meaning has been approved; the version is recorded at approval, before publishing (scenario "An approved version is recorded in the history"; capability entry, Exceptions; Product Evolution 16).
2. To record the tie: the catalog version named is in the history (scenario "Contracts and tools are tied to the catalog version they were generated from").
3. To dispose of history: *Proposed:* the retention schedule allows it, and no legal hold covers it (scenario "Catalog history under a legal hold is kept"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`). No period is recorded, so this cannot yet hold (open question 1).

## Guarantees

1. Each approved version recorded is in the history with when it came into force and who approved it (scenario "An approved version is recorded in the history").
2. The version of a term or rule in force at a given time, and who approved it, can be established (scenario "The version in force at a given time is established").
3. An earlier version stays in the history as it was approved when meaning changes or an error is corrected, with when it ceased to be in force; no version is rewritten or removed by a later one (scenario "An earlier version stays in the history when meaning changes").
4. The history shows which catalog version contracts and the MCP catalog were generated from (scenario "Contracts and tools are tied to the catalog version they were generated from").
5. History a legal hold covers is kept, and the team sets no legal hold and no retention period of its own (scenario "Catalog history under a legal hold is kept").
6. It records only approved meaning, and it approves, judges and corrects nothing (capability entry, Exceptions; no scenario).
7. A version is recorded at approval and is in force from the release that carries it, not from approval or publication (scenario "A version is in force from release"; Product Evolution 16).
8. On a transfer, the whole catalog history passes to the receiving team, which holds it from then on, with the legal holds that cover it; no part is left behind and no hold is dropped (scenario "The whole history passes on a transfer, with its holds"; Product Evolution 15).
9. When a source is withdrawn after its evidence was handed over, the withdrawal is recorded as a note on the evidence's provenance ("source withdrawn on <date>"), the Catalog steward is told, and no recorded version is changed by the note (scenario "A source withdrawn after its evidence was handed over is noted in the history"; open register pt-006). The note is not meaning, so guarantee 6 is not widened.
10. The approver is recorded as the source of authority, never as a person: "the team" with the id of the team decision record for an item that needs consensus (the first model, the context map, an agent tool exposure), and the role id the team's decision rights name for an ordinary entry. The Catalog steward records it. So the history holds no personal data about approvers (scenario "The approver is recorded as the source of authority, never as a person"; third open register R-39, pt3-079, 10 December 2026; Product Ontology 1).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be recorded and the meaning has not been approved | `pt.not-ready.meaning-not-approved-for-version` | Nothing is recorded (guarantee 6) | Take the meaning to Meaning approval |
| *Proposed.* A version, or the version in force at a time, is looked for and the history holds none | `pt.not-found.catalog-version-not-found` | Nothing is changed | Check the term or rule and the time asked about; a term never approved has no version |
| A tie is to be recorded, or an entry published, and the catalog version has not been recorded | `pt.not-ready.catalog-version-not-recorded` | No tie is recorded (precondition 2) | Have the version recorded first |
| An earlier version is to be changed or removed | `pt.not-permitted.catalog-history-not-rewritten` | The earlier version stays as it was approved (guarantee 3) | Take a change of meaning to Catalog change control, or an error to Catalog error correction; either adds a version |
| The capability is asked to approve or correct meaning | `pt.not-permitted.history-approves-and-corrects-nothing` | Nothing is approved or corrected here (guarantee 6) | Take it to Meaning approval or Catalog error correction |
| Disposal of history is asked for and a legal hold covers it | `pt.declined.catalog-history-under-legal-hold` | The history is kept (guarantee 5) | Wait for Records management & retention (Business Support Team) to lift the hold |
| *Proposed.* Disposal of history is asked for and no retention period is set for it | `pt.undecided.catalog-history-retention-period` | The history is kept | Stop and raise the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3 and guarantee 5; the errors `pt.declined.catalog-history-under-legal-hold` and `pt.undecided.catalog-history-retention-period`.
- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantee 5 (the team sets no hold of its own).
- Steward survey, Product Evolution 16: precondition 1 and guarantee 7; Product Evolution 15: guarantee 8.
- Guarantees 1, 2 and 3 rest on the specification's decided scenarios, guarantee 6 on the capability entry, and on product ontology guidelines rule 2 (Established) and rule 11 (Proposed, not ratified); no policy or invariant in a catalog states them.

## Related capabilities

Edges to capabilities of `pt:journey/product-transfer` only, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | requires | `pt:capability/catalog-version-history` | Handover requires complete version history (steward survey, Product Evolution 14; `pt:catalog/contract/product-handover`, precondition 3). Earlier shown as `parallel_with` |
| `pt:capability/catalog-version-history` | precedes | `pt:capability/approved-knowledge-publishing` | The version is recorded at approval, before publishing; in force from release (stage 2 of `pt:journey/product-transfer`; open register pt-077, confirmed in `open-register/CONFIRMATIONS.md`, row 15) |
| `pt:capability/product-continuity-planning` | precedes | `pt:capability/catalog-version-history` | Stage 1 before stage 2; order only |

The edge `pt:capability/approved-knowledge-publishing` requires `pt:capability/catalog-version-history` is reported in the [approved knowledge publishing contract](approved-knowledge-publishing.md).

## Links

- Capability entry: [`../capabilities/catalog-version-history.md`](../capabilities/catalog-version-history.md)
- Specification: [`../specifications/catalog-version-history.feature`](../specifications/catalog-version-history.feature)
- Rules: [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`who-may-request-a-legal-hold`](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; steward survey, Product Evolution 15 and 16 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); third open register, R-39, R-44 and pt3-043.2; open register, pt-006. Settled questions: Product Evolution 15 (confirmed as settling it on 10 December 2026, point 16 of The Board's confirmations): the whole history passes on a transfer to the receiving team, which then holds it, with the legal holds that cover it (guarantee 8); the receiving team, like any team, sets no hold or retention period of its own (guarantee 5); `pt.undecided.catalog-history-in-product-transfer` is no longer raised. No context-map row yet runs to Product succession & continuity. Product Evolution 16: a version is recorded at approval and is in force from release (guarantee 7). R-39 and R-44 (10 December 2026): the approver recorded is "the team" with the decision record id where consensus is needed, or the role id for an ordinary entry; never a person's name; the Catalog steward records it (guarantee 10); the history holds no personal data about approvers; `pt.undecided.approver-of-meaning-not-defined` retires with no replacement (pt3-043.2), and the gap on stage 4 of `pt:journey/meaning-approval` can be removed in the graph.
- Cross-domain contracts it relies on: none written. No context-map row links Catalog stewardship & change control with Records management & retention or with Product succession & continuity, so none could be written (reported in the run's notes).

## Open questions

1. No retention period is recorded for catalog history, no context-map row brings the retention schedule or a legal hold to this subdomain, and whether the history of approved meaning is ever disposed of is not recorded.
2. Whether the tie to contract and tool versions is recorded here or in Contracts & MCP tool catalog, and for which generated things.
3. Whether the evidence behind an approved version is part of the history, and what personal data that would bring (`pt:journey/ontology-records-request`, stage 2, with Research privacy safeguards).
4. Guarantee 6 has no scenario.
5. No legal point is stated. What US federal or state law (states not listed) or Canadian law requires of records kept for a dispute or under a legal hold has no source in the RAG.
