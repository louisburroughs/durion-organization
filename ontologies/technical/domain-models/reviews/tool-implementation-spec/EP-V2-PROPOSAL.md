---
id: tech:domain-model/review/tool-implementation-spec-ep-v2-proposal
status: proposed
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Proposal to Standards: version 2 of EP-OPS-06 and EP-SEC-06

**What this asks.** Two approved engineering principles say that a product's API description (EP-OPS-06) and its permissions file (EP-SEC-06) come from the code. The Board decided on 17 December 2026 that contracts are written first, everywhere: both are generated from the product's published ontology revision. This proposal asks Standards (the Management Team's Standards subdomain, `mgmt-shared-operations`) to approve a version 2 of each principle in which **only the source moves**. Everything else in them stays: complete, never written by hand, checked for drift, and refused by the pipeline when incomplete.

**Status.** A proposal of the Technical agents, confirmed for proposal by The Board (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", 17 December 2026, point 1). Version 1 of both principles binds as written until Standards approves version 2. The accepted policy files are not edited here.

**Why a new version.** Each principle set publishes a change to one rule as a new version of the set ([engineering-principles-delivery](../../../knowledge-catalog/policies/engineering-principles-delivery.md), "Publication"). So the delivery set and the security set each become version 2.

A **published ontology revision** is a numbered, validated release of a product's ontology, from which its runtime artifacts are generated ([guide 5](../../../../../guidelines/product-ontology/05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)).

## EP-OPS-06, version 2

Version 1: [engineering-principles-delivery](../../../knowledge-catalog/policies/engineering-principles-delivery.md), "EP-OPS-06 An API description is a complete contract, generated from the code".

### EP-OPS-06 An API description is a complete contract, generated from the published ontology revision

**Principle.** Every operation a product publishes has a short title, a stable unique name, the permission it needs, every input described with its format and limits and an example, and every answer it can give. Its description is enough on its own for a person or an AI agent to call it correctly: what it does, when to use it and when not, what must already be true, what inputs it needs, what else it changes, and how to recover from each refusal. The description is generated from the product's published ontology revision, never written by hand, and the pipeline rejects one that is incomplete.

**Why.** A thin description makes agents pick the wrong operation and leaves people reading code. A hand-written description describes a contract the product does not have and is lost at the next generation. An operation with no stated permission cannot be safely offered as an agent tool.

**Technical Team.** Maintain the documentation standard with a template and examples, the generator, and the pipeline check. Put an operation into a tool catalog only if the permission it states is defined in the published permissions catalog. Build the tool catalog only from the generated description and that permissions catalog, never from hand-written text. Score description quality where the catalog is published.

**Product Teams.** Document each operation in the ontology's operation record to the standard, publish the generated description in the same revision as the change that alters the contract, and fix check failures before merging. Describe asynchronous messages in a versioned contract of their own.

**Transition.** A product that is still code-first keeps generating its description from its code, to the same standard, until its move to contract-first is approved; until then its generated description is evidence for its ontology. This falls under the set's existing transition rule (a dated plan in the team's own backlog).

**Applies to.** Unchanged from version 1.

**What changed.** The title; "generated from the code" becomes "generated from the product's published ontology revision"; "a contract the code does not have" becomes "a contract the product does not have"; "Document each operation in the code" becomes "in the ontology's operation record"; "with the change" becomes "in the same revision as the change"; a transition paragraph is added. Nothing else.

## EP-SEC-06, version 2

Version 1: [engineering-principles-security](../../../knowledge-catalog/policies/engineering-principles-security.md), "EP-SEC-06 Declare permissions once, beside the code, and check for drift".

### EP-SEC-06 Declare permissions once, in the ontology, and check for drift

**Principle.** Each part of a product declares the permission of every operation once, in its operation records, and its one machine-readable permissions file is generated from the published ontology revision, never written by hand. The pipeline fails when that file, the checks the code enforces and the published API description disagree, or when an operation has no declared permission.
**Why.** Permissions written in several styles drift from the checks that use them, so audits, documentation and generated tools become unreliable.
**Technical Team.** Maintain the file format, the generator, the parity check and the drift report as shared tooling.
**Product Teams.** Keep each operation's permission current in the same change as its contract, publish the regenerated file in the same revision, and review it like code for any security-sensitive change.
**Transition.** A product that is still code-first keeps its permissions file next to its code until its move to contract-first is approved, under the set's existing transition rule.
**Applies to.** Unchanged from version 1.

**What changed.** The title; the file is generated from the published ontology revision instead of kept next to the code; "never written by hand" and "an operation with no declared permission" are said outright; the Technical Team maintains the generator too; a transition paragraph is added. One machine-readable permissions file, never hand-written, checked for drift, with every operation's permission declared: Data Management & Security's condition of consent (round 2, condition C-g), met.

## Who agreed

- **The Technical agents** (Knowledge Engineering, AI & Agent Engineering, Architecture & Standards, Experimentation & Innovation, Delivery Practices & Tooling), in rounds 1 and 2 ([`round-2/`](round-2/)).
- **Business Support's Data Management & Security** (`bss-data-management-security`) for EP-SEC-06, on condition that only the source moves ([round 2](round-2/bss-data-management-security.md), "In short" and C-g). EP-SEC-06 applies Business Support's security policy, which prevails over the principles.
- **The Board** confirmed that version 2 of both is proposed in the same pull request as the guide 5 changes (17 December 2026, point 1).

Standards approves or declines. Nothing here binds until then.

## Points for Standards to confirm

1. **"Each part of a product" or "per product".** Version 1 of EP-SEC-06 says each part of a product has its own file; Data Management & Security's condition speaks of one file per product. This draft keeps version 1's "each part", so that only the source moves. Standards chooses.
2. **The transition paragraphs.** The Board's answer says "generated from the published ontology revision, not the code". The team's agreed wording kept the code as the source while a product is still code-first. This draft puts that in a transition paragraph under each set's existing transition rule. Standards may drop it if the set's rule is enough.

## Knock-on effects if approved

Not changed by this proposal; each waits for Standards' decision:

- `ontologies/technical/knowledge-catalog/policies/engineering-principles-delivery.md` and `engineering-principles-security.md`: version 2.0.0, with the rules above.
- The labels of the `Rule` nodes `tech:policy/ep-ops-06` and `tech:policy/ep-sec-06` in the Technical graph.
- The Technical domain map's API documentation & contract tooling row ("generating each product's API description from its code"), then `python3 scripts/generate_agents.py`.
- The descriptions of `tech:capability/openapi-specification-generation` and `tech:journey/openapi-generation-onboarding` (both accepted), their catalog entry and contract.
- README rule 8 and guide 8 step 22 item 1, whose *Proposed* replacements already stand beside the *Established* text.
