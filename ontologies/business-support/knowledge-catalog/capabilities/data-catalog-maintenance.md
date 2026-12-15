---
id: bss:catalog/capability/data-catalog-maintenance
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/data-catalog-maintenance]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Data governance & stewardship; Decisions from review, how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (section 1, Data governance & stewardship to Privacy & data protection, data inventory; section 4, Technical Team, data catalog, stewardship)
  - ontologies/business-support/domain-models/journey-map.md (Producing records for an inquiry, audit or dispute, stage 4)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/capability/records-production
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-078)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-011)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-052)
---

# Data catalog maintenance

Keeps the company-wide catalog of business data assets, their meaning and where they live, without taking over product ontologies (graph description, candidate).

This entry is written for one journey: *Producing records for an inquiry, audit or dispute* (`bss:journey/records-production`, stage 4, "Finding and collection of the records"). There the catalog is used to know where the records called for live. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

No data asset, record or personal data is stored in this ontology repository (`CLAUDE.md`, working agreements). The catalog is a company system outside it.

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team: "Business data ownership, data catalog and quality (product ontologies stay with their teams)" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Privacy & data protection, "destination of the data inventory" (context-map row "Data governance & stewardship | Privacy & data protection | data inventory | Privacy starts from knowing what data exists", inside the domain), and to the Technical Team's Shared semantic model registry, "exchange of data catalog and stewardship" (context-map rows in both teams' maps, two-way).

## Roles

- Accountable: Data steward (`bss:role/data-steward`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), "Marking of catalog entries that hold personal data, for the personal data inventory".
- At this journey's stage 4: the Records manager (`bss:role/records-manager`), who finds and collects the records (Records production), and the Data steward.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-autonomous, with deterministic and AI-led, human-approved secondary modes; the second covers only the Data steward's approval, before effect, of a change that settles a disagreement between two records or changes an asset's owner, classification or meaning (open register-2 bss2-011, decided 10 December 2026; the graph's `mode_secondary` is updated by the Business Support steward). Provider: in-house. Reason: "AI can discover and describe data assets within a set catalog format; a role samples entries afterwards." The catalog format is not recorded (open question 2).

## Starts when

- A business data asset is to be described or its description kept current. What starts that (a new asset, a change, a cycle) is not recorded (open question 3).
- In this journey: a production request is being worked in Records production, and where the records called for live is to be known (stage 4).

## Ends when

- An asset's entry is in the catalog in the set format, and the Data steward samples entries afterwards (graph mode reason).
- In this journey: the Records manager knows where the records called for live, as far as the catalog describes them. Finding, collecting and handing over the records stays in Records production.

## Exceptions

Settled by a recorded source:

- **Product ontologies stay with their teams.** The catalog describes business data assets; it does not take over a product's ontology ([policy](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)).
- **Entries are written without waiting for a person and reviewed afterwards**, by the Data steward sampling them (graph mode reason, candidate).
- **The catalog collects, hands over and grants nothing.** Records are found, collected and handed over only in Records production, with the Records manager's approval of each hand-over; a restricted repository is reached only with access granted in Identity & access management ([Records production](records-production.md); [policy](../policies/access-follows-access-policy.md)). *Proposed* wording: the graph description gives the catalog no other part.
- **The retention schedule and legal holds still reach the data the catalog describes**, carried out by whoever holds it ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)). The catalog places, lifts and disposes of nothing.
- **Each fact has one owning record; the other only refers to it** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 17). The data catalog owns business data assets; the Technical Team's registry owns models and lists data assets by reference. Where two records disagree, the owner's side changes. **The Data steward's approval is read narrowly** (decided 9 December 2026, open register bss-078): the Data steward role approves a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning. Routine additions and refreshes stay AI-autonomous, with a role sampling afterwards; the primary mode stays AI-autonomous. The approval before effect for those kinds of change is the `ai-led-human-approved` secondary mode, one approve operation held by the Data steward role (open register-2 bss2-011, decided 10 December 2026). Licence and decision records need agreement from `bss-legal`, `tech-architecture-standards` and `tech-knowledge-engineering`.
- **Neither the catalog nor the Shared semantic model registry changes the other automatically** (Technical steward survey, Knowledge Engineering 5, decided 7 December 2026): a comparison lists the differences, the retirement of a data asset in the catalog triggers the comparison, and the model's governing team is told. The registry's side of the comparison is `tech-knowledge-engineering`'s.

Not settled; each is an open question:

- Whether the catalog describes data held by other teams (product data, mail and chat, team-kept records), which is where the journey's stage 4 gap lies.
- What the catalog format holds.
- How often entries are sampled, and what follows an entry found wrong.

## Rules it depends on

- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft; written in this run from the domain map).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft): the catalog grants no access to what it describes.

## Used by

- `bss:journey/records-production`, stage 4, "Finding and collection of the records", beside Records production (`bss:capability/records-production`).
- Also, per the graphs and not covered by this entry (stage numbers from the graphs): `bss:journey/personal-data-breach-notification` (1), `bss:journey/non-breach-customer-data-loss` (3), `bss:journey/data-protection-impact-check` (2), `bss:journey/privacy-request-handling` (3), `bss:journey/legal-hold` (2), `bss:journey/legal-hold-lifecycle` (1), `bss:journey/retention-and-disposal-cycle` (3), `bss:journey/business-data-asset-onboarding` (1, 4 and 7), `bss:journey/data-quality-issue` (2), `bss:journey/analytics-method-lifecycle` (3), `pt:journey/analysis-request` (2), `tech:journey/shared-model-registration` (4), `tech:journey/registry-data-catalog-alignment` (1), and others the graphs list.

## Specification

[`../specifications/data-catalog-maintenance.feature`](../specifications/data-catalog-maintenance.feature)

## Contract

[`../contracts/data-catalog-maintenance.md`](../contracts/data-catalog-maintenance.md) (draft)

## Open questions

1. **Whether the catalog reaches data held by other teams.** The journey's stage 4 gap: "Records held by other teams (product data, mail and chat, team records) must be collected from their holders; the request route to them is not described." Whether the catalog at least says where such records live, and whether that crosses the product-ontology line, is not recorded.
2. **The catalog format.** The mode reason speaks of "a set catalog format"; none is recorded. Until it is, no entry can be checked against it.
3. **What starts an entry** and how entries are kept current.
4. **Sampling.** How many entries the Data steward samples, how often, and what follows an entry found wrong after it has been relied on (for example in a records production).
5. **"Business data asset"** is not defined, nor how it relates to "company record" (glossary, undefined) and "retained records".
6. **Closed** (open register-2 tech2-052, decided 10 December 2026): **the exchange with the Shared semantic model registry** (Technical Team), a two-way context-map row. Decided which side owns what (Data Management & Security 17): the catalog owns business data assets, the registry owns models and lists data assets by reference. The catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status; a comparison uses the fields both sides share (identifier, label, meaning, owner, status); no storage format is set by the contracts. The cross-domain contract is the Technical Team's.
7. **How the data inventory reaches Privacy & data protection** beyond the Privacy officer's marking: what the inventory holds and when it passes (context-map row, inside the domain).
8. **Whether an entry may name a person** (for example the person who holds a record). Assumed not; to be reviewed against the privacy requirements, none of which covers catalog entries.
9. **Closed** (open register bss-078, decided 9 December 2026): "the Data steward approves catalog changes" covers only a change that settles a disagreement between two records, or changes an asset's owner, classification or meaning. Routine additions and refreshes stay AI-autonomous with a role sampling afterwards; the mode does not change.
