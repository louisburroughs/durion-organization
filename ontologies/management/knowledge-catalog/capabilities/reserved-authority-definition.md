---
id: mgmt:catalog/capability/reserved-authority-definition
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/reserved-authority-definition]
sources:
  - ontologies/management/domain-models/domain-map.md (Scope; Governance; open question 6)
  - ontologies/management/domain-models/context-map.md (Governance to Strategy, decision rights and approvals)
  - ontologies/product-team/domain-models/context-map.md (design rule 4, Reserved decisions are explicit)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
---

# Reserved authority definition

Defines which decisions are reserved to the Management Team and which are delegated to teams, including who may change the business model, beside the named authority of the CEO and the CTO that the executive decision list records.

It states where a decision sits; it takes none of those decisions. The numeric limits for outside buying, delegated contract signature and team pricing are set by another candidate capability in the same subdomain (`mgmt:journey/delegated-limit-setting`), and the list of decisions that belong to the CEO or the CTO is kept beside it, not in it.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Governance holds "delegated and reserved authority and the operating rules" (Management domain map, Governance row).

The graph relates the capability to Strategy ("destination of decision rights over strategy and the business model"; context-map row "Decision rights, approvals") and to Consensus decisions & escalation in the Product, Business Support and Technical Teams ("consensus decisions within what is delegated").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`) and Chief technology officer (`mgmt:role/chief-technology-officer`), both "Agreement of the reserved and delegated decision rights".

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Dividing authority between Management and teams is a constitutional choice for people; AI checks consistency and drafts wording."

## Starts when

One of these (each from a candidate journey):

- The definition is to be set, or a change need arises (`mgmt:journey/operating-rule-revision`, stage 2; also `mgmt:journey/business-model-revision`, stage 2; `mgmt:journey/delegated-limit-setting`, stage 3; `mgmt:journey/executive-decision-list-change`, stage 2).
- A team needs to know whether a matter before it is its own to decide (`pt:journey/consensus-decision`, stage 1).

## Ends when

The definition, or the change, is agreed and in force and known to the teams; or a team has its answer on whether a matter is reserved or delegated. Documenting and publishing the definition is [Operating procedure documentation](operating-procedure-documentation.md).

## Exceptions

Settled by a source:

- **Reserved decisions are explicit.** "The Management Team decides on ventures, succession, failure, terminations, IP and contracts above delegated limits. Everything else is the team's to decide by consensus." (Product Team context map, design rule 4.) The operating model's table "Delegated to the Product Team / Reserved outside the Product Team" is longer and is a working draft; see Open questions, 2.
- **Reserved authority is not line management.** "The Management Team holds reserved authority; it is not a line-management layer" (Management domain map, Scope). The definition is a published constraint, never a routine approval of a team's decisions.
- **Board and officer approvals stay.** "Corporate board and officer approvals continue to apply" (operating model, Management Team).

Not settled; each is an open question:

- Who may change the business model.
- A matter that neither the explicit list nor the operating model's table names, raised by a team other than a Product Team.
- Who agrees the definition, and whether the board or the proposed constitution fixes it.

## Rules it depends on

Each reserved decision already written as a rule; the definition is where they are held together. None is restated here.

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (invariant, draft).
- [Venture authorization is reserved to the Management Team](../policies/venture-authorization-reserved-to-the-management-team.md) (draft).
- [The succession, transfer and retirement of a product are reserved to the Management Team](../policies/product-succession-and-retirement-reserved-to-the-management-team.md) (draft).
- [Team failure determination is reserved to the Management Team](../policies/team-failure-determination-reserved-to-the-management-team.md) (draft).
- [IP assignment is reserved to the Management Team](../policies/ip-assignment-reserved-to-the-management-team.md) (draft).
- [Contracts above delegated limits are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) and [Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md) (drafts).
- No external constraint is linked. What Delaware law (US, for the entity) and the corporate documents reserve to the board or the shareholders is not in the RAG.

## Used by

- `mgmt:journey/operating-rule-revision`, stage 2, "Drafting of the revised rule".
- `mgmt:journey/business-model-revision`, stage 2; `mgmt:journey/delegated-limit-setting`, stage 3; `mgmt:journey/executive-decision-list-change`, stage 2.
- `pt:journey/consensus-decision`, stage 1.

## Specification

[`../specifications/reserved-authority-definition.feature`](../specifications/reserved-authority-definition.feature)

## Contract

[`../contracts/reserved-authority-definition.md`](../contracts/reserved-authority-definition.md) (draft)

## Open questions

1. **Who agrees the definition** or a change to it: the Management Team's consensus (journey stage 4), the CEO and the CTO (graph, contributing roles), the board ("Which rules need board approval is not decided"), or the proposed constitution, which "formalizes authority" (operating model) and is not written.
2. **Which list is the definition.** The Product Team context map's design rule names six reserved decisions; the operating model's table adds replacing the product mandate, abandoning a product, materially changing corporate obligations, deciding matters outside the team and corporate signature authority; later decisions add more (for example declared emergencies as "a reserved authority"). No single consolidated list is recorded.
3. **Who may change the business model** (graph description). Not recorded.
4. **Teams other than Product Teams.** "Everything else is the team's to decide by consensus" is written for a Product Team. Whether the same residual rule holds for the Business Support and Technical Teams is not recorded.
5. **How the definition reaches the teams.** No context-map row carries it to a team's Consensus decisions & escalation; the Governance rows to the teams carry limits, the code of conduct and the conflict-of-interest rule.
6. **The executive decision list** (Management domain map, open question 6, tabled) stands beside the definition; how a change to one is kept consistent with the other is not recorded.
7. **Law** (Delaware, US, for the entity; then Canada): what is reserved to the board or shareholders by law or the corporate documents is not in the RAG.
