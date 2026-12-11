---
id: bss:catalog/capability/ip-recording
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/ip-recording]
sources: [ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, mgmt:rag/organizational-operating-model, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, pt:catalog/policy/reference-material-rights-not-assumed, mgmt:catalog/capability/ip-ownership-and-assignment-approval, bss:catalog/capability/ip-assignment-preparation, bss:catalog/capability/licence-clearance-recording, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 16)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080)"]
---

# IP recording

Records Durion's intellectual property assets and where they came from (graph description).

## Where it sits

Intellectual property support, in the Legal domain of the Business Support Team: "Recording IP and preparing assignments and registrations for Management Team approval" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) Inside Legal the subdomains share one model, which includes the IP asset (context map, section 2: "Obligation, contract, clause, IP asset").

Ownership of the assets recorded does not sit here: Durion's intellectual property is owned in the Management Team's Product portfolio management ([Management policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), point 1). The graph links this capability to that subdomain for "ownership of Durion's intellectual property".

## Roles

Candidates from the graph; none is agreed.

- Accountable: IP recorder (`bss:role/ip-recorder`), "Responsibility for recording Durion's intellectual property and its origin ...".
- Contributing: none in the graph.
- In `pt:journey/existing-product-ontology-build`, stage 4, the roles named are the Product Team's Catalog steward, Consensus facilitator and TMLU steward; the IP recorder is not named in that stage (Open questions, 4).

## How it is done

Candidate, from the graph: **AI-autonomous** (secondary: deterministic), **in-house**. "Not legal advice: registering assets and their origin from repositories and contracts is routine capture a role reviews afterwards." An entry stands when it is recorded; the IP recorder reviews entries afterwards. The capability gives no legal advice, so the decision that legal advice comes from a third-party expert service does not govern it.

## Starts when

A team creates or acquires software, content, a brand or another asset that may be Durion IP (`bss:journey/ip-recording`, trigger), and Intellectual property support learns of it. How it learns is not decided: "No capability obliges teams to notify Legal of new IP; trigger route not decided" (gap, `bss:journey/ip-recording`, stage 1).

In `pt:journey/existing-product-ontology-build`, stage 4, "Setup of the bundle, its prefix and its stewards": a Product Team sets up the ontology bundle of a product it already runs. The curated catalog is "proprietary business intellectual capital by default, subject to rights, licensing and explicit publication decisions" ([guidelines rule 15 and guide 3](../../../../guidelines/product-ontology/03-knowledge-authority.md), Established; operating model, "Change control and intellectual capital").

## Ends when

The asset and its origin are recorded for the Management Team's product portfolio management (`bss:journey/ip-recording`, outcome), and the IP recorder has reviewed the entry afterwards (mode). Durion's IP record is one record, kept here, in Intellectual property support, for Product portfolio management, which owns the IP and approves assignments (decided 7 December 2026, Legal 16). The record is kept for the period the retention schedule sets and disposed of only when no legal hold covers it ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)); no period is recorded.

## Exceptions

Settled by a recorded source:

- **Recording assigns nothing and decides no ownership.** Intellectual property support "records IP and prepares assignments ... It prepares; it does not approve"; no team assigns IP ([Management policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), points 1, 3 and 4). An asset that has to move into or out of Durion goes to `bss:capability/ip-assignment-preparation`.
- **Third-party material is not recorded as Durion's.** Rights to third-party reference material are not assumed ([Product Team policy](../../../product-team/knowledge-catalog/policies/reference-material-rights-not-assumed.md); guidelines rule 15). Where an asset's origin includes such material, the record says so and does not show that material as Durion's intellectual property.
- **Recording is not registration.** Preparing a registration is `bss:capability/ip-registration-preparation`; `bss:journey/ip-recording` leads to the IP registration journey "if the asset should be registered".
- **A legal hold stops disposal** of a record ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **Recording before outside sharing only** (The Board, third open register, P-65, pt3-069, 10 December 2026; draft. US federal patent law supports the outside-disclosure trigger: public disclosure before filing can bar a US patent, apart from the inventor's own disclosure within one year, and no rule requires recording before internal sharing (`mgmt:rag/research-note-valid-ip-assignments-us-federal`, finding 5). Still marked "needs evidence" outside the US: Canada and other countries were not researched). A new idea need not be recorded as Durion IP before it is shared inside Durion: recording runs alongside sharing. It must be recorded before any outside disclosure (open source, partner, customer, publication). The rule is the Management Team's (Product portfolio management owns Durion's IP); this capability records once the notice comes.

Not settled; each is an open question:

- The asset's origin is not known or not stated.
- The IP recorder's review finds an entry wrong.
- The origin names a person (an author or creator).
- Whether a product's ontology bundle is to be recorded at all, and when (Open questions, 2).

## Rules it depends on

- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Rights to third-party reference material are not assumed](../../../product-team/knowledge-catalog/policies/reference-material-rights-not-assumed.md) (Product Team, draft).
- Product ontology guidelines, rule 15 (Established): the curated catalog is proprietary intellectual capital by default. No catalog policy holds this half of the rule.

No law is stated. Whether an asset a team member creates belongs to Durion, and what makes it protectable, depends on US federal law, the law of the states involved (not listed) and, in Canada, federal law; no team's RAG holds a source on it.

## Used by

- `pt:journey/existing-product-ontology-build`, stage 4, "Setup of the bundle, its prefix and its stewards" (the specification and contract are written for this journey)
- `pt:journey/initial-ontology-establishment`, stage 3, same stage name
- `bss:journey/ip-recording`, stages 2, "Check of origin and ownership clauses", and 3, "Recording of the asset"
- `bss:journey/ip-assignment`, stages 1, "Identification of the IP to assign", and 4, "Update of the IP record"
- `bss:journey/ip-registration`, stages 1, "Proposal of the registration", and 6, "Recording and maintenance of the registration"
- `mgmt:journey/ip-assignment-approval`, stage 1, "Preparation of the assignment"
- `pt:journey/local-innovation-sharing`, stage 4, "Recording of intellectual property"
- `pt:journey/authorized-venture-handover`, stage 4, "Recording and assignment of IP"
- `pt:journey/shared-model-contribution`, stage 3, "Clearance of ownership"

## Specification

[`../specifications/ip-recording.feature`](../specifications/ip-recording.feature)

## Contract

[`../contracts/ip-recording.md`](../contracts/ip-recording.md) (draft)

## Open questions

1. *Closed by Legal 16 and conflict 11:* Product portfolio management owns the IP and approves registrations and assignments; Durion's IP record is one record, kept in Intellectual property support for it, with no second register. The Management capability's mode reason ("the IP register is kept by rule" in Product portfolio management), `mgmt.undecided.ip-record-holder` and the Corporate secretary's "Record of executed IP assignments" now state an old position or need to feed this one record (listed for `mgmt-strategy-governance`).
2. *Partly closed by Product Ontology 15 (7 December 2026, Product Team):* a product's ontology bundle is recorded as Durion IP by notice after the inventory, and updated when its origin changes; the governing team authorizes reuse inside Durion, with Intellectual property support advising. By what route the notice reaches Intellectual property support is still open (gap, `bss:journey/ip-recording`, stage 1).
3. *Closed by Product Ontology 15:* recording follows the inventory. *Stage decided by pt-080 (9 December 2026):* in `pt:journey/existing-product-ontology-build` the `uses` edge to this capability moves from stage 4 to stage 6, "Marking of historical and superseded material", after the inventory at stage 5; no stage is added. The graph change is listed in `apply/bss-legal.md`. The notice is updated by this capability itself when an origin changes.
4. **The IP recorder is not named in stage 4** of the journey, though it is the accountable role.
5. **No context-map row** carries a notice of a new asset from a Product Team to Intellectual property support, the licences of the team's RAG sources, or the record (or a report of it) to Product portfolio management. The only rows are "IP clauses" from Contract support (inside Legal) and "IP assignments for approval".
6. **What an origin holds.** The graph says "where they came from", from "repositories and contracts". Whether it names the team, the material, the contracts, the people who created the asset, is not recorded. A person who created the asset would be personal data; which subdomain holds it is not recorded.
7. **What follows a wrong entry** found at the IP recorder's review, and how often entries are reviewed.
8. **Who may read the record**: the team that gave notice, Product portfolio management, any team.
9. **How long an entry is kept**: the retention schedule sets no period.
10. **The law.** Ownership of work created by employees and contractors, and what makes software, content or a compiled knowledge base protectable, in the US (federal; Delaware and the states involved) and Canada: not in the RAG.
