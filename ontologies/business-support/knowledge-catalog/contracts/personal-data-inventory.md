---
id: bss:catalog/contract/personal-data-inventory
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/personal-data-inventory
graph_nodes: [bss:capability/personal-data-inventory]
sources:
  - bss:catalog/capability/personal-data-inventory
  - bss:catalog/specification/personal-data-inventory
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/contract/data-catalog-maintenance
  - bss:catalog/contract/breach-notification
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Personal data inventory: capability contract

Promises Privacy & data protection, and through it Breach notification and Security operations & incident response, that the kinds of personal data each product and corporate process holds, whose data it is and the jurisdictions it falls under are recorded from the data catalog without waiting for a person, reviewed periodically by the Privacy officer, and given back when an incident is to be scoped. Written for one journey: *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 1). It states no law and decides nothing.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The data inventory | The catalog entries marked as holding personal data | Data governance & stewardship (context-map row "data inventory", same domain; `bss:capability/data-catalog-maintenance`) | no (kinds of data and where they live) | always, to record an entry |
| *Proposed.* The declaration of the personal data a product holds | Which kinds of personal data a product holds | Product Teams, Product development (graph edge). Open: no context-map row carries it (open question 3) | no | when a product holds personal data |
| *Proposed.* The personal data a corporate process holds | Which kinds of personal data a corporate process holds | Open: no context-map row (open question 4) | no | when a corporate process holds personal data |
| *Proposed.* The jurisdictions involved | The US states and Canadian provinces the people whose data it is fall under | Open: not recorded anywhere (open question 1) | no | always |
| The data an incident touches | The products, processes or data assets within an incident's scope | Security operations & incident response, through the breach notification triggers (context-map row; graph edge "use of the inventory to scope an incident") | no, as far as it names assets and not people. Open where the scope names people | to scope an incident |
| The Privacy officer's review | That entries were reviewed and jurisdiction entries confirmed | Privacy officer | no | periodically (how often is open, open question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The inventory entry | For a product or corporate process: the kinds of personal data held, whose data it is and the jurisdictions it falls under | Held in Privacy & data protection | *Proposed:* no (*Proposed*: kinds, not persons; open question 2) |
| The personal data involved | For an incident's scope: the kinds of personal data touched, whose they are, the jurisdictions, and what has no entry | Privacy officer; Security incident responder; used in Breach notification (same subdomain) | no |
| The entries for review | The entries recorded since the last review, with their jurisdiction entries | Privacy officer | no |

## Preconditions

1. To record an entry: the product, process or asset is in the data catalog and marked as holding personal data (scenario "The inventory is kept from the data catalog", Given; `bss:catalog/contract/data-catalog-maintenance`, guarantee 3).
2. To scope an incident: the incident's scope names the products, processes or data assets it touches, handed on with the breach notification triggers (scenario "The personal data involved in a security incident is scoped from the inventory", Given; context-map row "breach notification triggers").
3. To review: entries have been recorded (scenario "Entries stand without waiting and the Privacy officer reviews them afterwards").

## Guarantees

1. An entry records, for a product or corporate process, the kinds of personal data it holds, whose data it is and the jurisdictions it falls under, built on the data catalog ("The inventory is kept from the data catalog"; graph description and edge).
2. An entry stands without a person's prior approval; the Privacy officer reviews the inventory periodically and confirms its jurisdiction entries ("Entries stand without waiting and the Privacy officer reviews them afterwards"; graph mode reason, candidate).
3. Asked for the personal data an incident involves, the inventory gives the kinds of personal data touched, whose they are and the jurisdictions they fall under ("The personal data involved in a security incident is scoped from the inventory").
4. *Proposed.* Data with no entry is reported as having no entry, never as holding no personal data; a jurisdiction not recorded or not confirmed is shown as such, and no US state or Canadian province is assumed (*Proposed* shape; no scenario covers it).
5. *Proposed.* The inventory names kinds of data and kinds of people, not a person (*Proposed* reading of "whose data it is"; open question 2).
6. The inventory sets no privacy requirement and makes no notification decision; the decision is the Privacy officer's, in Breach notification ("The inventory decides nothing"; `bss:catalog/policy/privacy-requirements-published-once-for-every-team`; `bss:catalog/contract/breach-notification`, guarantee 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An entry is to be recorded and the asset has not been marked in the data catalog as holding personal data | `bss.not-ready.data-inventory-not-received` (*new*) | No entry is recorded on an assumption | Has the asset marked in Data governance & stewardship, then asks again |
| The asset is not in the data catalog at all | `bss.not-found.data-asset-not-in-catalog` | Nothing is recorded | Has the asset described in the catalog |
| *Proposed.* A Product Team's declaration, or a corporate process's personal data, is to reach the inventory and no context-map row carries it | `bss.undecided.personal-data-declaration-route` (*new*) | Nothing is taken in over an assumed link | Stops and raises the open question (open questions 3 and 4) |
| *Proposed.* A jurisdiction entry depends on a US state or Canadian province that is not listed | `bss.undecided.jurisdictions-involved-not-listed` | The jurisdiction is shown as not recorded; none is assumed (guarantee 4) | Stops and raises the open question (open question 1) |
| *Proposed.* The personal data involved is asked for data with no inventory entry | `bss.not-found.no-personal-data-inventory-entry` (*new*) | The data is reported as having no entry, not as holding no personal data (guarantee 4) | Has the data checked through the catalog, or treats it as possibly holding personal data; raise it with the Privacy officer |
| *Proposed.* The review finds an entry wrong that has already been relied on | `bss.undecided.personal-data-inventory-found-wrong-at-review` (*new*) | Open | Stops and raises the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 6 (the inventory sets no requirement).
- *Proposed.* The graph's mode (AI-autonomous, review afterwards, candidate): guarantee 2.
- No external constraint is enforced: no law on keeping an inventory is in the RAG.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Personal data inventory | requires | Data catalog maintenance (`bss:capability/data-catalog-maintenance`) | Precondition 1 holds only because the catalog entry was marked as holding personal data there (that contract, guarantee 3; context-map row "data inventory"; graph edge) |
| Personal data inventory | precedes | Breach notification (`bss:capability/breach-notification`) | Stage 1 before stage 2: Breach notification takes "the personal data involved" from this capability as an input, but none of its preconditions names it, so the edge is order only |

## Links

- Capability entry: [`../capabilities/personal-data-inventory.md`](../capabilities/personal-data-inventory.md)
- Specification: [`../specifications/personal-data-inventory.feature`](../specifications/personal-data-inventory.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. The "data inventory" and "breach notification triggers" rows are inside the Data Management & Security domain. No row carries a Product Team's declaration or a corporate process's data in.

## Open questions

1. Which US states and Canadian provinces can be recorded (entry, open question 1).
2. What "whose data it is" means, and whether an entry may ever name a person (entry, open question 2).
3. How a Product Team's declaration reaches the inventory (entry, open question 3). Needs agreement from `pt-product-development`.
4. How the personal data of a corporate process reaches the inventory (entry, open question 4). Needs agreement from the Management Team's domain agents for the processes concerned.
5. How often the review happens and what follows an entry found wrong after it was relied on (entry, open question 5).
6. What the inventory holds beyond the catalog's marking, and who may read it (entry, open questions 6 and 7).
7. Whether any law requires the inventory or sets what it holds, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, Evidence).
