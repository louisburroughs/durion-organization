---
id: pt:catalog/capability/permissions-catalog-maintenance
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/permissions-catalog-maintenance]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - guidelines/product-ontology/08-how-to-build.md
  - pt:catalog/capability/contract-definition
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
---

# Permissions catalog maintenance

The team can maintain the product's permissions catalog, the record of the permissions the product's capabilities require, and the access capabilities that group them (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team ("Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph records no relation to another subdomain. The record reaches Product engineering, which enforces it, possibly through the row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog"; whether permissions travel on that row is open in its cross-domain contract (open question 3 there).

## Roles

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Product engineer (`pt:role/product-engineer`; "Enforcement of the recorded permissions in code").
- In Business Support's journey on scoping an AI agent's access, stage 2, the Access administrator and the Security risk architect (Business Support Team) are named with this capability; in the Technical Team's journey *Putting the MCP catalog refresh into a product's pipeline*, stage 3, the Delivery engineer (`pt:role/delivery-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can derive required permissions from the contracts; permissions control access, so a role holder approves every change."

## Starts when

Approved contracts exist or have changed and the operations that carry them need their permissions recorded. In `pt:journey/existing-product-ontology-build`, stage 19, "Alignment of existing API documentation and permissions", after the contracts are written from the business side (stage 18).

## Ends when

`permissions.yaml` lists, for every operation, the permissions it requires, each with a description a person can review, in step with the approved contracts, and every change has been approved by the Contract and tool curator (guide 5 and guide 8, step 22; graph mode reason). It is then an input to generating the MCP tool catalog (guide 5, "Together, `OpenAPI.yaml` and `permissions.yaml` are the inputs for generating the tool catalog", *Established*).

## Exceptions

Settled by the graph or an *Established* guideline:

- Every API operation carries a `permissions.yaml` entry (guidelines rule 8, *Established*); an operation without one is a gap to close, not an operation that needs no permission.
- Any change to an operation's behavior, contract, schema, permissions or suitability for a task is reflected in its permission mapping (guide 5, "Keep the MCP catalog in sync", *Established*).
- No change to the record stands until the Contract and tool curator approves it (graph mode reason).
- The record grants nobody access: authorization is enforced when an operation runs, and filtering the tool list is not access control (guidelines rule 9 and guide 5, *Established*). Enforcement in code is Product engineering's part (graph contributing role).

Decided 7 December 2026 (steward survey):

- Permissions come first: they are recorded before Agent tool exposure selects tools for the product's agent. Access capabilities (job-shaped bundles of permissions) sit here; the lexicon sits in MCP catalog generation (Product Ontology 7).
- A missing or stale entry is reported as a finding to the team's release decision; it blocks only where an approved standard, or a check the team adopted into its own pipeline, makes it blocking (Product Ontology 10, as amended).

Not settled (open questions):

- Whether the record travels to Product engineering on the row "contracts, MCP catalog".
- How the record relates to Business Support's access policy and to the security policy for agent identities (gap in Business Support's journey, stage 2).

## Rules it depends on

- [The catalog is updated before behavior changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft): permissions follow the approved contracts, which follow the catalog.
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft): grants of access rest on an access policy set in Security policy & risk; this record grants none. How the two meet for a product's own operations is open.
- Product ontology guidelines, rules 8 and 9 (*Established*) and rule 14 (*Proposed*). No catalog entry states them.
- Approved engineering principles (Technical Team): EP-SEC-05 and EP-SEC-06 (`engineering-principles-security.md`), EP-OPS-06 (`engineering-principles-delivery.md`), EP-AI-03 and EP-AI-12 (`engineering-principles-ai.md`).

## Used by

- `pt:journey/existing-product-ontology-build`, stage 19 (written for this journey).
- Also, per the journey maps: the Product Team's *Implementing a contract or tool catalog change* (stage 1), *Changing product behavior through the catalog first* (stage 5), *Exposing a capability as an AI agent tool* (stage 3), *Keeping contracts, API documentation and the MCP catalog in step* (stage 4) and *Establishing a new product's ontology* (stage 16); a Business Support journey on scoping an agent's access against the permissions catalog (stage 2); the Technical Team's *Putting the MCP catalog refresh into a product's pipeline* (stage 3). Not examined here.

## Specification

[`../specifications/permissions-catalog-maintenance.feature`](../specifications/permissions-catalog-maintenance.feature)

## Contract

[`../contracts/permissions-catalog-maintenance.md`](../contracts/permissions-catalog-maintenance.md) (draft)

## Open questions

1. *Decided (Product Ontology 7):* access capabilities sit here; the lexicon sits in MCP catalog generation. This capability gains an output (access capabilities) and needs an operation for it, not yet designed.
2. Whether `permissions.yaml` travels to Product engineering on the row "contracts, MCP catalog" (`pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`, open question 3), or is Product engineering's own output from implementation metadata (guide 5). *Decided* (third open register, pt3-043.7, 10 December 2026): it travels on that row (row 74); `pt.undecided.permissions-record-route-to-product-engineering` retires with no replacement.
3. Business Support's journey uses this record to scope an AI agent's access, but no context-map row links Contracts & MCP tool catalog with Identity & access management.
4. Whether the permissions are derived from the contracts (graph mode reason) or from the implementation (guide 5 generates OpenAPI "from the same implementation metadata"); for an existing product, which wins when they differ.
5. Whether a permission that touches personal data needs a review by Data Management & Security (Business Support Team) before it is approved; no rule says so.
6. Which Technical Team row carries the permissions file tooling (`tech:capability/permissions-file-tooling`); the rows into this subdomain name only "MCP generators".
