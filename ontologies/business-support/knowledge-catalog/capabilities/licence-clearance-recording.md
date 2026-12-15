---
id: bss:catalog/capability/licence-clearance-recording
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/licence-clearance-recording]
sources: [ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/open-source-licence-advice, bss:catalog/contract/open-source-licence-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)", "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)", "ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)"]
---

# Licence clearance recording

Keeps the record of licence advice given on third-party and open-source components, so a team can show later how a component was cleared.

## Where it sits

Intellectual property support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The capability is a graph proposal (`basis: proposal`): the domain map describes the subdomain as "Recording IP and preparing assignments and registrations for Management Team approval" and does not name licence records. It sits beside `bss:capability/open-source-licence-advice`, whose contract says that keeping the advice as a record of clearance "sits in `bss:capability/licence-clearance-recording`, in the same subdomain". See Open questions 1.

## Roles

- Accountable: IP recorder (`bss:role/ip-recorder`).
- Contributing: none in the graph.
- Roles that look for a clearance later: in `tech:journey/build-or-buy-decision`, stage 5, the Sourcing analyst (`tech:role/sourcing-analyst`, Technical Team) beside the IP recorder; in `bss:journey/open-source-licence-clearance`, the roles that asked (Product engineer `pt:role/product-engineer`, Component maintainer `tech:role/component-maintainer`, Sourcing analyst). What each may read is open (Open questions 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, **in-house**. "Not legal advice: each piece of licence advice is logged automatically as it is received, with no judgement involved." The record holds the third-party expert service's advice and adds no judgement of its own ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

Licence advice from the third-party expert service on a component has been passed to the team that asked (`bss:capability/open-source-licence-advice`, guarantee 1). In `tech:journey/build-or-buy-decision` this is stage 5, "Recording of the licence basis", after the advice in stage 2 and the purchase or contract in stage 4.

## Ends when

The advice is held as a **licence clearance record** for that component and intended use, and the team that asked can show later how the component was cleared (graph description). The record is then kept for the period the retention schedule sets and disposed of only when no legal hold covers it ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)); no period is recorded.

## Exceptions

Settled by a recorded source:

- **Only the service's advice is recorded.** Where the third-party expert service has given no advice, no clearance record is made and nothing is recorded in its place ([policy](../policies/legal-advice-from-third-party-expert-service.md); `bss:catalog/contract/open-source-licence-advice`, guarantee 2).
- **A record is not an approval.** Recording neither approves nor refuses the use of a component, a purchase or a build-or-buy position (Business Support context map, design principles, "Enable, don't gate"; `bss:catalog/contract/open-source-licence-advice`, guarantee 3).
- **It is neither the record of what a product ships nor the register of recommended components.** Each Product Team records the components its product ships, with tooling from the Technical Team; the Technical Team keeps the register of what it has recommended and who adopted it (Product Team, Technical and Management domain maps, Decisions from review).
- **Two records, each authoritative for its own** (Procurement Advisory 6; Architecture & Standards 7 and 8, Technical Team). This record is made on receipt of the advice and is authoritative on the licence; the Technical Team's component licence record holds its sourcing decision and points to this one. They are linked by component, and neither changes the other.
- **A legal hold stops disposal.** Whoever holds a record carries out the retention schedule and legal holds that Records management & retention sets ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).

Not settled; each is an open question:

- Whether the team's decision on the component is part of the record (`bss:journey/open-source-licence-clearance` outcome: "the team's decision is evidenced").
- The licence terms of a component change after a clearance is recorded.
- How long a clearance record is kept.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft). Its `graph_nodes` do not list this capability.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- "Enable, don't gate" (Business Support context map, design principles). Not a catalog rule.
- Who records the components a product ships, and the Technical Team's register (Product Team, Technical and Management domain maps, Decisions from review). Not a catalog rule in this catalog.

No law on licences or on keeping licence records is stated: no team's RAG holds a source on it (US federal, any US state, or Canada).

## Used by

- `tech:journey/build-or-buy-decision`, stage 5, "Recording of the licence basis" (the specification and contract are written for this journey)
- `bss:journey/open-source-licence-clearance`, stage 3, "Recording of the clearance"
- `bss:journey/ip-recording`, stage 2, "Check of origin and ownership clauses"
- `pt:journey/rag-source-lifecycle`, stage 2, "Licence clearance"

## Specification

[`../specifications/licence-clearance-recording.feature`](../specifications/licence-clearance-recording.feature)

## Contract

[`../contracts/licence-clearance-recording.md`](../contracts/licence-clearance-recording.md) (draft)

## Open questions

1. Does the record sit in Intellectual property support? The domain map's description of the subdomain names recording IP, assignments and registrations, not licence records (same point as `bss:catalog/capability/open-source-licence-advice`, open question 1).
2. *Closed by Procurement Advisory 6 and Architecture & Standards 7 and 8:* two records, each authoritative for its own, linked by component. This record is authoritative on the licence advice; `tech:capability/licence-clearance-record-keeping` holds the sourcing decision and points to it. Still open: the route by which the pointer is carried (no context-map row is recorded for it in this domain's maps).
3. Is the team's decision on the component recorded here, or only the advice? The Business Support journey's outcome says the decision is evidenced; the graph description names only the advice.
4. Who may read a clearance record: the team that asked, any team, the Technical Team for intake into the reusable set? No context-map row carries a clearance record between Intellectual property support and a Product Team or the Technical Team.
5. How long a clearance record is kept: the retention schedule sets no period for any record.
6. What happens to a record when the licence terms of the component change, or when advice is given again on the same component and use.
7. Whether a record can hold personal data (a licensor or author who is one person) is not recorded.
8. Whether licence advice on material that is not software is recorded here (gap in `pt:journey/rag-source-lifecycle`, stage 2).
9. What `bss:journey/ip-recording` stage 2 reads from a clearance record when it checks the origin of a new asset is not designed.
