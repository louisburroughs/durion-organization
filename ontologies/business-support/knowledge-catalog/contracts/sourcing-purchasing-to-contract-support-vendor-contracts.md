---
id: bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/sourcing-purchasing
  to: bss:subdomain/contract-support
  carries: "vendor contracts"
  maps:
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/sourcing-purchasing
  - bss:subdomain/contract-support
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/purchase-requirements-definition
  - bss:catalog/contract/purchase-requirements-definition
  - bss:catalog/contract/contract-drafting
  - bss:catalog/policy/procurement-advice-is-advisory
---

# Sourcing & purchasing advice to Contract support, vendor contracts: cross-domain contract

What Contract support may expect from Sourcing & purchasing advice when a vendor contract is drafted for a team's purchase. It covers one direction of a two-way row, and only what Purchase requirements definition establishes; most of it is Open: the row is recorded, its content is not.

## Context-map link realized

Business Support context map, section 1 (`ontologies/business-support/domain-models/context-map.md`): `| Sourcing & purchasing advice | Contract support (both ways) | vendor contracts | Vendor contracts are drafted with Legal |`. Both ends are in the Business Support Team, so only this map shows the link.

At domain level the same map gives the pattern: "Legal ↔ Procurement Advisory | Partnership | Vendor contracts are drafted together."

The graph ties the row to a capability on this side: `bss:capability/purchase-requirements-definition` relates to `bss:subdomain/contract-support` as "drafting of the vendor contract that follows". On the other side, the Contract drafting contract names an input "The vendor contract facts: what sourcing advice established about the vendor and the purchase" from Sourcing & purchasing advice over this row.

The row runs both ways. This contract covers what Sourcing & purchasing advice exposes. What Contract support exposes back over the same row is not written here (Open question 1).

## Owner

**Sourcing & purchasing advice** (Procurement Advisory, Business Support Team) owns the meaning of what it exposes here; **Contract support** (Legal) is its customer for it. The pattern is a partnership, so neither side governs the whole row (Open question 1). The need, the requirements as the team settled them, the vendor and the deal are the team's, not either subdomain's (policy `procurement-advice-is-advisory`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The vendor contract facts, as far as the purchase requirements establish them | What the purchase must provide, as drafted for the team, and any published vendor security requirements the request carried | *Proposed:* Open: no, unless a need or a vendor can be one person (Open question 4) | *Proposed:* Open: no source says at what point they pass, or whether they pass directly or only through the team with its contract request (Open question 2) |
| *Proposed.* What sourcing advice established about the vendor | Open: neither the Sourcing options advice nor the Quote comparison contract names an output to Contract support | Open | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That a vendor contract is being drafted for the team's purchase | That the team has asked Contract support for the contract | no | *Proposed:* Open: whether anything passes before the team has asked, and whether the team must agree (Open question 2) |

## Permitted interactions

Kind of interface: an **agreed message** between two Business Support domains in partnership. It is not a gate on the team's purchase or on its contract request.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Sourcing & purchasing advice | *Proposed:* Make known what the purchase requirements establish, for the drafting of the vendor contract | Decide the deal, the vendor or the commercial terms for the team; treat the requirements it drafted as binding on the team (capability contract, guarantee 4) |
| Contract support | *Proposed:* Use those facts in the drafting | Take them in place of the deal facts the team gives; the deal stays the team's (Contract drafting contract, guarantee 6) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Advice (as opposed to approval) | bss | Governs both sides |
| *Proposed.* Vendor contract facts | bss | In the glossary; what passes, when and whether through the team is open |
| *Proposed.* Purchase requirements | bss | In the glossary (proposed name) |
| *Proposed.* Vendor | bss | Named in the context map as part of Procurement Advisory's shared model ("Vendor, sourcing option"); the glossary lists it with no definition. Legal's shared model names "contract" and "clause", not "vendor" (Open question 3) |

## Error behaviour

The code is new and listed in this run's notes for [`errors.md`](errors.md).

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* What passes for a vendor contract, when, and on whose say, is asked for | `bss.undecided.vendor-contract-facts-handover` | Open; meanwhile the team gives the facts with its own contract request |

## Links

- Capability contracts on each side: [`purchase-requirements-definition.md`](purchase-requirements-definition.md) (Procurement Advisory); [`contract-drafting.md`](contract-drafting.md) (Legal).
- Specifications: [`../specifications/purchase-requirements-definition.feature`](../specifications/purchase-requirements-definition.feature). No scenario covers this hand-over.
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, scope decision "Procurement"; Decisions from review, "Who buys, and who advises?"

## Open questions

For the steward:

1. The row is two-way and a partnership. This contract covers one direction; whether the row has one contract governed jointly or one per direction, and what Contract support exposes back, is not recorded. The Contract drafting contract left the row unwritten for that reason. Needs agreement from `bss-legal`. Would change which side governs this contract, not a journey stage.
2. Whether the facts pass directly between the two subdomains or only through the team, at what point, and whether the team must agree. Would decide whether Contract drafting `requires` Purchase requirements definition. Needs agreement from `bss-legal` and `pt-finance`.

Parked (Business Support domain map):

3. "Vendor" has no glossary definition, and the two domains' shared models differ.
4. Whether what is exposed can identify a person (a vendor who is one person).
5. Whether the row also carries drafting for the Management Team's Procurement; that has its own row ("Contract drafting for vendors every product depends on") from Contract support.
