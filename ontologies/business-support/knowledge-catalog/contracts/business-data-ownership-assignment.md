---
id: bss:catalog/contract/business-data-ownership-assignment
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/business-data-ownership-assignment
graph_nodes: [bss:capability/business-data-ownership-assignment]
sources:
  - bss:catalog/capability/business-data-ownership-assignment
  - bss:catalog/specification/business-data-ownership-assignment
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - bss:catalog/contract/data-catalog-maintenance
  - bss:catalog/contract/data-loss-recovery-support
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-060)
---

# Business data ownership assignment: capability contract

Promises Durion's teams and the subdomains of Data Management & Security that each catalogued business data asset can have a named owner and steward, recorded only once the people concerned have agreed the owner's accountability, and that the recorded ownership is given, or its absence said, when it is asked for. Written for one journey: *Recovering from customer data loss without a security breach* (`bss:journey/non-breach-customer-data-loss`, stage 3), where Data loss recovery support asks for the ownership of the assets involved in a loss.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The catalog entry of the asset | That the asset exists in the data catalog, what it means and where it lives | Data governance & stewardship, Data catalog maintenance (same subdomain) | no | always |
| The suggested owner and steward | An owner and steward suggested from the catalog (graph mode reason) | *Proposed:* Data governance & stewardship (AI suggestion in a session the Data steward drives) | *Proposed:* Open: no, as long as an owner is a team, subdomain or role (open question 2) | to record an assignment |
| *Proposed.* The agreement of the people concerned | That the owner's accountability for the asset is accepted | Open: who agrees is not recorded (open question 2) | Open | to record an assignment |
| The request for ownership of assets involved in a loss | Which assets are involved in a reported non-breach loss | Data governance & stewardship, Data loss recovery support (same subdomain), Data steward | no | in this journey, at stage 3 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded ownership | The owner and steward named for an asset | Data governance & stewardship (held there). Open: who may read it (open question 5) | Open (open question 2) |
| The ownership of the assets involved | The recorded owner and steward of each asset involved in a loss, or that none is recorded | Data loss recovery support, Data steward (same subdomain) | Open (open question 2) |

No data asset, owner's identity or personal data is written into this ontology repository. This file names kinds of fact only.

## Preconditions

1. To suggest or record an owner and steward: the asset is described in the data catalog (scenario "An owner and a steward are named for a business data asset once the people concerned agree", Given; graph mode reason "suggest owners from the catalog").
2. To record an owner and steward: the people concerned have agreed the owner's accountability (same scenario, When; scenario "A suggestion that is not agreed names nobody").
3. To give the ownership of assets involved in a loss: the Product Team has reported the loss and Data loss recovery support is establishing whose the lost data is (scenario "The recorded ownership of lost data is given and the loss stays with the Product Team", Given; `bss:catalog/contract/data-loss-recovery-support`, precondition 1).

## Guarantees

1. *Proposed.* An agent may suggest an owner and steward; nothing is recorded without a person, and no step runs unattended (graph mode AI-assisted and mode reason, candidate).
2. An owner and steward are recorded only once the people concerned have agreed the owner's accountability; *Proposed:* a suggestion that is not agreed names nobody and is not relied on ("An owner and a steward are named ..."; "A suggestion that is not agreed names nobody").
3. Asked for the ownership of assets involved in a loss, the recorded owner and steward of each are given; where none is recorded, or the asset is not in the catalog, that is said and no owner is named on an assumption ("The recorded ownership of lost data is given ..."; "No ownership is guessed when none is recorded").
4. Giving or recording ownership moves neither the loss, the restoration nor the report of actions taken away from the Product Team ("The recorded ownership of lost data is given and the loss stays with the Product Team"; Business Support and Product Team domain maps, Decisions from review).
5. Naming an owner takes over no product ontology; it stays with its Product Team ("Naming an owner takes over no product ontology"; `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`).
6. Customer data inside a product is recorded as owned by the Product Team whose product holds it ("Customer data inside a product is recorded as the Product Team's"; Data Management & Security 16).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An owner is to be suggested or recorded for, or the ownership asked of, an asset not in the data catalog | `bss.not-found.data-asset-not-in-catalog` (existing) | Nothing is assigned or guessed (guarantee 3) | Has the asset described in Data catalog maintenance; in a loss, establishes whose the data is with the team in Data loss recovery support |
| The ownership of an asset is asked for and no owner is recorded | `bss.not-found.data-asset-owner-not-recorded` (*new*) | No owner is named on an assumption (guarantee 3) | In a loss, establishes whose the data is with the team in Data loss recovery support |
| *Proposed.* An owner is to be recorded and the people concerned have not agreed it | `bss.declined.data-ownership-not-agreed` (*new*) | No owner is recorded; the suggestion is not relied on (guarantee 2) | Suggest another owner, or raise open question 4 where nobody accepts |
| The assignment is asked to take over or hold a product's ontology | `bss.declined.product-ontology-stays-with-team` (existing) | Nothing of the ontology is taken over (guarantee 5) | Leaves the ontology with its Product Team |
| The capability is asked to take over the loss, the restoration or the report from the Product Team | `bss.declined.data-loss-restoration-stays-with-team` (existing) | Nothing is taken over (guarantee 4) | The team's SRE keeps the loss and restores the data |
| Customer data inside a product is to be recorded as owned by anyone other than the Product Team whose product holds it | `bss.declined.customer-data-owned-by-product-team` (*new*) | Nothing else is recorded (guarantee 6) | Records the Product Team as the owner |
| *Proposed.* An owner or steward is to be recorded and what an owner or a steward is (team, subdomain or role) is not decided | `bss.undecided.data-owner-and-steward-kind` (*new*) | Nothing is recorded in an assumed form | Stops and raises the open question (open question 2) |

## Rules enforced

- `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`: guarantee 5 and its error.
- Business Support and Product Team domain maps, Decisions from review ("Who owns customer data that is lost or corrupted inside a product without a security breach?"): guarantee 4. Not yet a catalog policy.
- *Proposed.* The graph's mode (AI-assisted, candidate) and mode reason: guarantees 1 and 2.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Business data ownership assignment | requires | Data catalog maintenance (`bss:capability/data-catalog-maintenance`) | Precondition 1 holds only because the catalog has described the asset; owners are suggested "from the catalog" (graph mode reason) |
| Business data ownership assignment | parallel_with | Data loss recovery support (`bss:capability/data-loss-recovery-support`) | Both at stage 3; Data loss recovery support takes the recorded owners as a conditional input ("when the assets are catalogued"), not as a precondition, so no `requires` is reported |

Not reported, because the sources do not show it: any edge with the Product Team's Customer data loss handling or Incident response (stage 1), or with Personal data inventory (stage 4).

## Links

- Capability entry: [`../capabilities/business-data-ownership-assignment.md`](../capabilities/business-data-ownership-assignment.md)
- Specification: [`../specifications/business-data-ownership-assignment.feature`](../specifications/business-data-ownership-assignment.feature)
- Rules: [`../policies/data-catalog-leaves-product-ontologies-with-their-teams.md`](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)
- Decisions: Business Support domain map, Data governance & stewardship row ("Business data ownership"); Decisions from review, the two rows on customer data lost or corrupted without a security breach; Business Support decisions from the steward survey, Data Management & Security 16 (7 December 2026).
- Cross-domain contracts it relies on: none. In this journey the ownership goes only to Data loss recovery support, in the same subdomain. The row "Data governance & stewardship | Help when customer data is lost or corrupted without a security breach | Out to the team" carries Data loss recovery support's help, not this capability's output; it still has no cross-domain contract.

## Open questions

1. Decided (Data Management & Security 16): customer data inside a product is recorded as the Product Team's (entry, open question 1).
2. What an owner and a steward are, whether the steward is the Data steward role, who agrees an owner's accountability, and whether a person is ever named (entry, open question 2).
3. What starts an assignment and how it is kept current (entry, open question 3).
4. Who settles it when nobody accepts accountability for an asset (entry, open question 4).
5. Who may read recorded ownership. Decided (open register bss-060): the Data governance & stewardship link goes to Payroll & benefits and Accounting & financial reporting (Management Team) and to DevOps (each Product Team); whether it carries recorded ownership is open (entry, open question 5).
