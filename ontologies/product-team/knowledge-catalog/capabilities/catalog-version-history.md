---
id: pt:catalog/capability/catalog-version-history
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/catalog-version-history]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Ontology, Catalog stewardship & change control; Decisions from review, legal holds and the retention schedule)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md (rules 2 and 5, Established; rule 11, Proposed)
  - guidelines/product-ontology/03-knowledge-authority.md
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/who-may-request-a-legal-hold
  - pt:catalog/capability/product-handover
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
---

# Catalog version history

Keeping the history of approved meaning so that the team can establish which version of a term or rule was in force at a given time and who approved it.

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Contracts & MCP tool catalog** (Product Team, same domain): "the tie between contract and MCP catalog versions and the catalog version they were generated from". Inside one domain the subdomains may share a model; the context-map row between them is "rules to enforce".
- **Records management & retention** (Business Support Team): "the retention and legal-hold rules the team carries out for the catalog history it holds". No context-map row carries those rules to Catalog stewardship & change control (Open questions, 3).

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Contract and tool curator (`pt:role/contract-and-tool-curator`; "Tie between contract and MCP catalog versions and the catalog version"); Continuity steward (`pt:role/continuity-steward`; "Completeness of the history for handover").
- **In the journeys, from other roles:** Domain modeler (`pt:role/domain-modeler`) and Practitioner researcher (`pt:role/practitioner-researcher`); Records manager and Legal hold requester (Business Support Team) in `pt:journey/ontology-records-request`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Version control records what was in force, when and who approved it, without any judgement."

## Starts when

One of, each from a journey:

- Meaning has been approved, or the catalog has been updated (`pt:journey/meaning-approval`, stage 5, "Recording of the version"; `pt:journey/catalog-first-behavior-change`, stage 3).
- A contract, the API documentation, the permissions record or the MCP catalog has been generated and is to be tied to the catalog version it came from (`pt:journey/contract-and-tool-release-cycle`, stage 6).
- It must be established which version was in force at a time: an error has been found (`pt:journey/catalog-error-correction`, stage 3), or a customer dispute, a legal hold or a records request asks (`pt:journey/ontology-records-request`, stages 2 and 3).
- The ontology is being prepared for, or passed in, a handover (`pt:journey/ontology-handover-readiness`, stage 2; `pt:journey/product-transfer`, stage 2).

## Ends when

The version of a term or rule that was in force at a given time, and who approved it, can be established from the history (graph description). In a product transfer: the whole history has passed to the receiving team, with the legal holds that cover it (steward survey, Product Evolution 15).

## Exceptions

Settled by a recorded decision or by the sources:

- **The meaning is not approved.** It is not a version of approved meaning. The history is "of approved meaning" (graph description); evidence and proposals are not policy (guidelines rule 2, Established).
- **The capability is asked to approve, judge or correct meaning.** It does none: it records "without any judgement" (graph, mode reason). Approval is Meaning approval; correction is Catalog error correction, which tells what relies on an entry "what was wrong and since when", so the wrong version stays in the history.
- **A legal hold covers the catalog history.** The team carries the hold out for the history it holds: the retention schedule and legal holds reach "the records each team keeps itself", "Records management & retention sets the rules and whoever holds the record carries them out" (Product Team domain map, Decisions from review; [policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), Business Support, draft).
- **The team is asked to set a legal hold or a retention period of its own.** It sets neither; both are set in Records management & retention (the same decision).
- **The record is to be produced for a dispute or a request.** Production is Records production (Business Support Team; `pt:journey/ontology-records-request`, stage 4), not this capability.

Decided 7 December 2026 (steward survey):

- **When a version is in force.** Its version is recorded at approval, before publishing, in every journey, and it is in force from release (Product Evolution 16).
- **A product transfer.** The whole catalog history passes with its holds to the receiving team, which holds it from then on and, like any team, sets no hold or period of its own (Product Evolution 15; confirmed as settling this question on 10 December 2026).
- **A source withdrawn after its evidence was handed over.** The withdrawal is recorded here as a note on the evidence's provenance ("source withdrawn on <date>") and the Catalog steward is told. The note is not a version of meaning and changes no version. Evidence already handed over is never changed by the withdrawal; any accepted catalog entry that cites that evidence goes to Rule correctness review and changes only through the normal approval and version route (open register, pt-006).

Not settled; each is an open question:

- How long the history is kept; no retention period is recorded (3).
- Who is recorded as having approved, and whether that names a person (4).

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support, draft, application policy): the team holds the catalog history and carries the rules out; it sets no period and no hold.
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support, draft): a hold is requested of Records management & retention by Business Support's Legal domain, Disputes & claims or Compliance; the Product Team is not among the requesters.

It also rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rule 2 and rule 5 (Established); rule 11, "Use stable identifiers, typed relationships and recorded provenance, status, owner and approval history" (**Proposed**, not ratified).
- Product Team domain map, Decisions from review: "How far do legal holds and the retention schedule reach?"

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-transfer`, Transferring a product to successors or another team | 2, Transfer of the ontology and product knowledge |
| `pt:journey/meaning-approval` | 5, Recording of the version |
| `pt:journey/catalog-first-behavior-change` | 3, Update of the catalog |
| `pt:journey/catalog-error-correction` | 3, Establishment of when the error was in force |
| `pt:journey/rule-correctness-review` | 4, Recording of the outcome |
| `pt:journey/contract-and-tool-release-cycle` | 6, Tie to the catalog version |
| `pt:journey/ontology-records-request`, Answering a records request about the ontology's history | 2, Preservation of the history; 3, Establishment of the version in force |
| `pt:journey/ontology-handover-readiness`, Preparing the ontology for handover to successors | 2, Completion of decision records |
| `pt:journey/existing-product-ontology-build` | 6, Marking of historical and superseded material; 16, Approval of first meaning |
| `pt:journey/initial-ontology-establishment` | 14, Approval of first meaning |

The journey map also shows it at the receipt of a correction notice in a Customer Experience journey. Only the first journey has been taken through phases 5 to 8; what the others ask of the capability has not been examined beyond what this entry cites (Open questions, 7).

## Specification

[`../specifications/catalog-version-history.feature`](../specifications/catalog-version-history.feature)

## Contract

[`../contracts/catalog-version-history.md`](../contracts/catalog-version-history.md) (draft)

## Open questions

1. **What the history owes a handover.** The graph has the Continuity steward contribute "Completeness of the history for handover", and `pt:journey/product-transfer` uses the capability at stage 2. *Decided* (Product Evolution 15; confirmed on 10 December 2026): the whole history passes, with its holds, to the receiving team, which holds it afterwards. The ontology itself passes by Product handover (`pt:catalog/contract/product-handover`).
2. **What "in force" means.** *Decided* (Product Evolution 16): a version is recorded at approval and is in force from release, not from approval or publication.
3. **Retention.** No retention period is written anywhere in the repository (the Business Support policy's open question 1), and no context-map row carries the retention schedule or a legal hold to Catalog stewardship & change control. Whether the history of approved meaning is ever disposed of is not recorded.
4. **Who approved.** *Decided* (third open register, R-39 and R-44, 10 December 2026): the Catalog steward brings the meaning to approval and records it; the approval is the team's, by consensus or under the decision rights it set (Product Ontology 1). The history records "the team" with the team decision record id where consensus is needed, or the role id for an ordinary entry; never a person's name, so it holds no personal data about approvers (contract guarantee 10). The gap on stage 4 of `pt:journey/meaning-approval` can be removed in the graph.
5. **The tie to contract and tool versions.** The graph gives the tie to this capability and the Contract and tool curator as contributor; whether the tie is recorded here or in Contracts & MCP tool catalog, and for which of contracts, API documentation, permissions and the MCP catalog, is not recorded.
6. **Research material behind a version.** `pt:journey/ontology-records-request`, stage 2, preserves the history with Research privacy safeguards. Whether the evidence behind an approved version is part of the history, and what personal data that would bring, is not recorded.
7. **The other journeys.** Not examined, including the marking of historical and superseded material in an existing product's knowledge and the recording of a rule correctness review's outcome.
8. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
9. **Law.** No legal point is stated in this entry. What US federal or state law (states not listed) or Canadian law requires of records kept for a dispute or under a legal hold has no source in the RAG (the run's notes, evidence needed).
