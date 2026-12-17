# <Team name>: tools

**Status: draft. Nothing in this folder is implemented or deployed.** There is no API, no OpenAPI document, no MCP server and no running tool behind these files. They are a specification-first tool design: what a tool, a bought product or a hand-over to a provider would have to offer so that this team's capabilities can be carried out by the fewest people. A builder, a buyer or a generator can work from them.

The layout is a Technical Team proposal (AI & Agent Engineering, MCP tool generation). It is a method, not an approved standard.

## Why specification-first

[Guide 5](../../../guidelines/product-ontology/05-contracts-and-tools.md) and [step 22 of the how-to](../../../guidelines/product-ontology/08-how-to-build.md#step-22-build-the-tools) generate OpenAPI and `permissions.yaml` from an implementation. This ontology describes an organization, and nothing is built for it yet, so the design comes first and is written from the contracts. When a capability gets an implementation, its generated OpenAPI becomes the source for the tool catalog, and the files here become what that implementation is checked against.

*Proposed* (The Board, 17 December 2026, Technical domain map; takes effect when Standards approves guide 5 rule 8's replacement and EP-OPS-06 version 2): contracts are written first, everywhere. The operations files, the contracts and the data layer are the source: the API description, `permissions.yaml`, the language bindings and the MCP tool catalog are all generated from the same published ontology revision, and never edited by hand. What is generated follows each capability's `realization` (see the template). The designs already accepted stay as they are until their product is rebuilt.

## Layout

| File | Written how | From what | Holds |
| --- | --- | --- | --- |
| `operations/<capability-slug>.yaml` | **By hand**, by the domain agent that owns the capability | The capability's contract, the team's `contracts/errors.md`, and the capability's node in the graph. Template: [`ontologies/_templates/tool-operations.yaml`](../../_templates/tool-operations.yaml) | One capability's operations: purpose, when to use and not to use, kind, inputs and outputs by kind of fact, preconditions and guarantees by contract number, error codes, the permission, who may call it, and the human approval point |
| `permissions.yaml` | **Assembled**: ids and operations are generated; each `description` is written by hand and kept across regenerations | Every `operations/*.yaml` in this folder | Every permission, with a description a person can review (step 22, item 2) |
| `access-capabilities.yaml` | **Assembled**: bundles are drafted by the generator; names and descriptions are written by hand and kept | `permissions.yaml`, and the graph's roles (`owned_by` and contributing `relates_to` edges) | Job-shaped bundles of permissions from which roles are built, each described as work (step 22, item 3) |
| `lexicon.yaml` | **Generated**, never edited by hand | The graph, the glossary, the contracts and `operations/*.yaml` | For each term: the capabilities, rules, operations and documents it leads to, so a runtime component can narrow a question (step 22, item 4) |

Only `operations/` is edited freely. To change a generated value, change its source and regenerate. Hand-written descriptions in `permissions.yaml` and `access-capabilities.yaml` are marked `described: true`; the generator keeps them and writes `TODO` where one is missing, and the validator reports every `TODO`.

## Rules for these files

- Kinds of fact only: no field names, no data types, no values, no example records.
- No personal data, and no vendor, product or provider names.
- *Proposed* (The Board, 17 December 2026, Technical domain map): inputs and outputs point to their data-layer record by id; no technology name appears here (stack names go in the product's binding record, keyed by `operation_id`). The template's new blocks are optional for the designs already written.
- An operation points to its contract's numbered preconditions and guarantees; it does not restate them.
- Where a contract says "Open", the operation says `open: true`. Nothing open is filled with an assumption.
- Ids are stable: change a description, never an id; retire an id, do not reuse it.
- Every file is `status: draft` until the steward agrees it. Modes, roles and capabilities in the graph are candidates, so everything derived from them is a candidate too.

## What is not here yet

- No OpenAPI and no MCP tool catalog: both need an implementation or an agreed interface schema.
- No decision on how each capability is delivered: `realization` is `not_decided` unless a file says otherwise.
- No enforcement: a permission listed here grants nothing. Authorization is enforced when a tool runs (guide 5), by whatever is built or bought.
