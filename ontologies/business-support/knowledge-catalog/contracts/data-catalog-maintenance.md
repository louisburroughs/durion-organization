---
id: bss:catalog/contract/data-catalog-maintenance
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/data-catalog-maintenance
graph_nodes: [bss:capability/data-catalog-maintenance]
sources:
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/specification/data-catalog-maintenance
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/records-production
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-078)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-011)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-052)
---

# Data catalog maintenance: capability contract

Promises every Durion team and the subdomains of Data Management & Security a company-wide catalog of business data assets, their meaning and where they live, kept without a person's prior approval and sampled by the Data steward afterwards, that takes over no product ontology. Written for one journey: *Producing records for an inquiry, audit or dispute* (`bss:journey/records-production`, stage 4), where the Records manager uses it to know where the records called for live.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The description of a data asset | What a business data asset is, what it means and where it lives | Open: the holder of the asset; no context-map row carries descriptions into Data governance & stewardship (open question 1) | no | always, to record an entry |
| *Proposed.* The catalog format | The set format entries are written in (graph mode reason) | Data governance & stewardship (same subdomain). Open: not recorded (open question 2) | no | always |
| The marking of personal data | That an entry describes an asset holding personal data | Privacy officer (graph contribution) | no (the marking names a kind of data, not a person) | when the asset holds personal data |
| The question where records live | Which records a production request calls for, as far as the catalog is asked | Records manager, Records production (same domain) | no | in this journey, at stage 4 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The catalog entry | A business data asset's meaning and where it lives | Data governance & stewardship (held there); readable by every team. Open: who may read which entry (open question 6) | no |
| The data inventory | The entries marked as holding personal data | Privacy & data protection (context-map row "data inventory", same domain) | no (kinds of data, not values) |
| Where the records called for live | The places the catalog's entries record for those records, and which records it has no entry for | Records manager | no |
| The sample for review | Entries chosen for the Data steward's review after they were recorded | Data steward | no |

No data asset, record or personal data is written into this ontology repository. This file names kinds of fact only.

## Preconditions

1. To record an entry: a description of the asset exists, *Proposed:* and the catalog format is known (entry, Starts when; scenario "A data asset is described in the catalog and the Data steward samples entries afterwards", Given). The format is not recorded (open question 2).
2. To include an entry in the data inventory: the entry has been marked as holding personal data (scenario "An entry that holds personal data is marked for the personal data inventory").
3. To say where records live: a production request is being worked in Records production (`bss:catalog/contract/records-production`, precondition 1; scenario "The catalog says where records live and hands nothing over", Given).
4. To sample: entries have been recorded (scenario "A data asset is described in the catalog and the Data steward samples entries afterwards").

## Guarantees

1. A routine addition or refresh of an entry is in the catalog without waiting for a person's approval, and the Data steward samples entries afterwards ("A data asset is described in the catalog and the Data steward samples entries afterwards", "A routine addition or refresh stands without approval"; graph mode, candidate). The exception is a change guarantee 8 names.
2. The catalog records what a business data asset means and where it lives, and takes over no product ontology; the product ontology stays with its Product Team ("The catalog does not take over a product ontology"; `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`).
3. An entry marked as holding personal data is part of the data inventory Privacy & data protection starts from ("An entry that holds personal data is marked for the personal data inventory").
4. Asked where the records a production request calls for live, the catalog gives the places its entries record, *Proposed:* and says which records it has no entry for ("The catalog says where records live and hands nothing over"; the second half is *Proposed* shape).
5. *Proposed.* The catalog collects no record, hands no record over and grants no access; a restricted repository is reached only with access granted in Identity & access management ("The catalog says where records live and hands nothing over"; `bss:catalog/policy/access-follows-access-policy`).
6. The catalog places, lifts and disposes of nothing; the retention schedule and legal holds go on reaching the data it describes, carried out by whoever holds it (entry, Exceptions; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
7. Each fact has one owning record and any other record only refers to it: the catalog owns business data assets; the Technical Team's registry owns models and lists data assets by reference to the catalog ("Each fact has one owning record"; Data Management & Security 17).
8. Where the catalog and another record disagree, the owning record's side changes and the other is brought to refer to it. A catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning, stands only once the Data steward has approved it ("Where two records disagree, the owner's side changes", "A change that settles a disagreement or changes an asset's owner, classification or meaning waits for the Data steward"; Data Management & Security 17, read narrowly: open register bss-078, decided 9 December 2026). Routine additions and refreshes are not held for approval (guarantee 1); the graph's AI-autonomous mode stays as primary, and the approval before effect for those kinds of change is the capability's `ai-led-human-approved` secondary mode, shown as one approve operation held by the Data steward role (open register-2 bss2-011, decided 10 December 2026).
9. The catalog does not change the registry automatically, and the registry does not change the catalog; the retirement of a data asset triggers a comparison that lists the differences, and the model's governing team is told ("A data asset's retirement triggers a comparison with the registry"; Knowledge Engineering 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An entry is to be recorded and no catalog format is recorded | `bss.undecided.data-catalog-format` | The description is not checked against a format; nothing is reported as conforming | Stops and raises the open question (open question 2) |
| The catalog is asked to hold or take over a product's ontology | `bss.declined.product-ontology-stays-with-team` | Nothing of the ontology is taken over (guarantee 2) | Leaves the ontology with its Product Team; records only the asset's meaning and where it lives |
| *Proposed.* The catalog has no entry for a record or asset asked about | `bss.not-found.data-asset-not-in-catalog` | Nothing is guessed (guarantee 4) | The Records manager looks for the record by another route; where it is held by another team, see the next row |
| *Proposed.* A record asked about is held by another team or subdomain and it is not decided whether the catalog describes it | `bss.undecided.data-catalog-coverage-of-other-holders` | Nothing is reported as described or as absent | Stops and raises the open question (open question 3) |
| *Proposed.* The catalog is asked to collect or hand over a record, or to grant access to one | `bss.declined.data-catalog-collects-and-grants-nothing` | Nothing is collected, handed over or granted (guarantee 5) | Takes the collection and the hand-over to Records production, and the access to Identity & access management |
| *Proposed.* A record called for is to be collected from another holder | `bss.undecided.records-collection-from-other-holders` (existing) | The record is not collected by assumption | Stops and raises the open question (Records production, open question 3) |
| A catalog change that settles a disagreement with another record, or changes an asset's owner, classification or meaning, is to stand and the Data steward has not approved it | `bss.not-ready.data-catalog-change-not-approved` (new) | The catalog entry stays as it was (guarantee 8) | Takes the change to the Data steward |
| A data asset's description is to be held as owned in a record other than the catalog | `bss.declined.data-asset-owned-by-catalog` (new) | Nothing is recorded as owned there; the other record refers to the catalog (guarantee 7) | Refers to the catalog entry |

## Rules enforced

- `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`: guarantee 2 and its error.
- `bss:catalog/policy/access-follows-access-policy`: guarantee 5.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 6.
- *Proposed:* The graph's mode (AI-autonomous, candidate) and mode reason: guarantee 1. The `ai-led-human-approved` secondary mode (open register-2 bss2-011): guarantee 8.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Data catalog maintenance | parallel_with | Records production (`bss:capability/records-production`) | Both are used at stage 4, "Finding and collection of the records"; the catalog says where records live while Records production finds and collects them. No precondition of Records production rests on the catalog (its contract names none), so no `requires` is reported |

Not reported, because the sources do not show it: any edge with Access provisioning or Restricted repository management (stage 3); the catalog grants nothing and reaches no repository.

## Links

- Capability entry: [`../capabilities/data-catalog-maintenance.md`](../capabilities/data-catalog-maintenance.md)
- Specification: [`../specifications/data-catalog-maintenance.feature`](../specifications/data-catalog-maintenance.feature)
- Rules: [`../policies/data-catalog-leaves-product-ontologies-with-their-teams.md`](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md), [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Data governance & stewardship row ("product ontologies stay with their teams"); Decisions from review, "How far do legal holds and the retention schedule reach?"; Business Support decisions from the steward survey, Data Management & Security 17 (7 December 2026; licence and decision records need agreement from `bss-legal`, `tech-architecture-standards` and `tech-knowledge-engineering`).
- Cross-domain contracts it relies on: none. The row to Privacy & data protection ("data inventory") links two subdomains of one domain. The two-way row with the Technical Team's Shared semantic model registry ("data catalog, stewardship") has no contract yet and is not used in this journey (open question 5).

## Open questions

1. How descriptions of assets reach Data governance & stewardship from their holders: no context-map row carries them (entry, open question 3).
2. The catalog format (entry, open question 2). For the exchange with the Shared semantic model registry it is settled that the contracts set no storage format and name the fields that cross (open register-2 tech2-052, 10 December 2026; see open question 5); the catalog's own storage format stays open.
3. Whether the catalog describes data held by other teams (product data, mail and chat, team-kept records): the gap of `bss:journey/records-production`, stage 4 (entry, open question 1).
4. How many entries are sampled, how often, and what follows an entry found wrong after it was relied on, for example in a records production (entry, open question 4).
5. Closed (open register-2 tech2-052, decided 10 December 2026): what crosses the two-way row with the Shared semantic model registry. Decided which side owns which part (Data Management & Security 17): the catalog owns business data assets, the registry owns models and lists data assets by reference (entry, open question 6). The data catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status; the registry exposes identifier, label, meaning, owning side, data asset reference and status; a comparison uses the fields both share (identifier, label, meaning, owner, status). No storage format is set by the contracts. The Data steward's scope in that exchange is the one in guarantee 8 (open register bss-078). The cross-domain contract is the Technical Team's `data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`.
6. Who may read which entry, and whether an entry may name a person (entry, open question 8).
7. What "business data asset" covers, and how it relates to "company record" and "retained records" (entry, open question 5).
8. Closed (open register bss-078, decided 9 December 2026): the Data steward's approval covers only a change that settles a disagreement between two records or changes an asset's owner, classification or meaning (guarantee 8). The mode stays AI-autonomous. Closed (open register-2 bss2-011, decided 10 December 2026): the tool design shows the approval before effect as the `ai-led-human-approved` secondary mode, with the operation `bss:operation/data-catalog-maintenance/approve-catalog-change` held by the Data steward role, used only for those kinds of change; routine additions and refreshes stay unattended with sampling afterwards.
