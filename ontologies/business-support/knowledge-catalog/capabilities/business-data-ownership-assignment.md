---
id: bss:catalog/capability/business-data-ownership-assignment
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/business-data-ownership-assignment]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Data governance & stewardship; Decisions from review, who owns customer data lost or corrupted inside a product without a security breach, and which Business Support subdomain helps)
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, the same two rows)
  - ontologies/business-support/domain-models/context-map.md (section 4, Product Teams, Data governance & stewardship, "Help when customer data is lost or corrupted without a security breach"; Technical Team, "data catalog, stewardship")
  - ontologies/business-support/domain-models/journey-map.md (Recovering from customer data loss without a security breach, stage 3)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/capability/data-loss-recovery-support
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
---

# Business data ownership assignment

Names an accountable owner and a steward for each business data asset across Durion (graph description, candidate).

This entry is written for one journey: *Recovering from customer data loss without a security breach* (`bss:journey/non-breach-customer-data-loss`, stage 3, "Establishment of what was lost, whose it is and the state to restore"). There the ownership recorded for the assets involved helps establish whose the lost data is. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

No data asset, owner's identity or personal data is stored in this ontology repository (`CLAUDE.md`, working agreements). Owners and stewards are recorded in a company system outside it.

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team: "Business data ownership, data catalog and quality (product ontologies stay with their teams)" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph gives the capability no `relates_to` edge to another subdomain. The Technical Team's two-way context-map row "Data governance & stewardship | data catalog, stewardship" is the only row that names stewardship; it is not used in this journey.

## Roles

- Accountable: Data steward (`bss:role/data-steward`), "advising teams on business data ownership, the data catalog and data quality, and ... leading help to a Product Team when customer data is lost or corrupted without a security breach" (graph role description).
- Contributing: none in the graph.
- At this journey's stage 3: the Data steward and the Product Team's Site reliability engineer (`pt:role/site-reliability-engineer`), who works out with the Data steward what was lost and whose it is (journey map).

Whether the "steward" the capability names for an asset is the Data steward role or someone else is not recorded (open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "AI can suggest owners from the catalog, but accepting accountability for a data asset is agreed between people." So an agent may suggest; no owner or steward is named without the people concerned agreeing, and no step runs without a person.

## Starts when

- An asset in the data catalog is to be given an owner and a steward, or its owner and steward are to be confirmed. What starts that (a new asset, a change, a cycle) is not recorded here; the journey *Bringing a business data asset under governance* (`bss:journey/business-data-asset-onboarding`, stage 2) is one route.
- In this journey: a Product Team has reported customer data lost or corrupted inside its product, Data loss recovery support is establishing whose the lost data is, and the ownership recorded for the assets involved is asked for (stage 3).

## Ends when

- An owner and a steward are recorded for the asset, once the people concerned have agreed the owner's accountability (graph description and mode reason).
- In this journey: the recorded owner and steward of the assets involved are given to Data loss recovery support, or it is told that none is recorded. Establishing whose the lost data is, with the team, stays in Data loss recovery support.

## Exceptions

Settled by a recorded source:

- **Accountability is agreed between people.** A suggested owner is not named until the people concerned agree it (graph mode reason, candidate).
- **The loss stays with the Product Team.** Customer data lost or corrupted inside a product without a breach is owned by "the Product Team, with Business Support, reporting the actions taken back to the Management Team" (both domain maps, Decisions from review). Naming an asset's owner here moves neither the loss, the restoration nor the report away from the team.
- **Product ontologies stay with their teams.** Naming an owner describes accountability for a business data asset; it takes over no product ontology ([policy](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)).
- **The asset is in the catalog first.** Owners are suggested "from the catalog" (graph mode reason); an asset not in the catalog has nothing to be assigned to (*Proposed* reading).
- **Customer data inside a product is recorded as the Product Team's** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 16). Management data is fixed in its owning Management subdomain; Data governance & stewardship agrees quality expectations with the owner as advice.

Not settled; each is an open question:
- What an owner and a steward are: a team, a subdomain or a role, and whether the steward is the Data steward role.
- What follows when no owner is recorded for the lost data, beyond establishing it with the team.

## Rules it depends on

- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft).
- The decisions from review on non-breach data loss are recorded in the Business Support and Product Team domain maps and not yet as a catalog policy.

## Used by

- `bss:journey/non-breach-customer-data-loss`, stage 3, "Establishment of what was lost, whose it is and the state to restore", beside Data loss recovery support (`bss:capability/data-loss-recovery-support`) and Data catalog maintenance (`bss:capability/data-catalog-maintenance`).
- Also, per the graphs and not covered by this entry: `bss:journey/business-data-asset-onboarding` (2), `bss:journey/data-quality-issue` (2), `bss:journey/access-review-cycle` (2), `tech:journey/registry-data-catalog-alignment` (2).

## Specification

[`../specifications/business-data-ownership-assignment.feature`](../specifications/business-data-ownership-assignment.feature)

## Contract

[`../contracts/business-data-ownership-assignment.md`](../contracts/business-data-ownership-assignment.md) (draft)

## Evidence

Nothing in the RAG covers who must be accountable for customer data a business holds for its customers, in the US (federal or the states involved, not listed) or in Canada. This entry states no law.

## Open questions

1. **Customer data as a business data asset.** Decided (Data Management & Security 16): customer data inside a product is recorded as the Product Team's. The question as first put: whether customer data inside a product is a business data asset given an owner here, or whether "whose it is" in this journey means the business customer, the Product Team, or an owner assigned here (also `bss:catalog/capability/data-loss-recovery-support`, open question 3). Where the line falls is the policy's own open question 1.
2. **What an owner and a steward are**: a team, a subdomain or a role; whether the asset's steward is the Data steward role; and whether a name of a person is ever recorded (assumed not; to be reviewed with Privacy & data protection).
3. **What starts an assignment** and how assignments are kept current when teams or responsibilities change.
4. **When agreement fails.** Who settles it when nobody accepts accountability for an asset is not recorded.
5. **How ownership reaches other teams.** Decided (open register bss-060): the Data governance & stewardship link goes to Payroll & benefits and Accounting & financial reporting (Management Team) and to DevOps (each Product Team). Whether that link carries recorded ownership is not recorded; in this journey ownership goes only to Data loss recovery support.
6. **"Business data asset"** is not defined further (glossary).
