# Business Support Team: knowledge catalog

The authoritative, versioned statement of business meaning for this team, in Markdown (and Gherkin for specifications). Domain agents propose changes; human stewards validate them in review. **Update the rules here before changing business behaviour.**

| Path | Contents |
| --- | --- |
| [`index.md`](index.md) | Generated index: read it first, then one folder's `index.md`. Never edit an index; change the entries and run `python3 scripts/generate_catalog_index.py` |
| [`log.md`](log.md) | Structural changes to this catalog, newest first |
| [`glossary.md`](glossary.md) | Terms and their agreed definitions |
| `capabilities/` | Capability entries, one file each: what the business can do, where it sits, the roles, how it is done, the rules it depends on and its specification |
| `policies/` | Policies, one file each |
| `invariants/` | Rules that must always hold |
| `state-models/` | Lifecycles of key entities (states, transitions, guards) |
| `specifications/` | Gherkin `.feature` files describing expected behaviour, one per capability |
| `contracts/` | Contracts (*Proposed* layout): a capability contract per capability, a cross-domain contract per context-map link this team owns, and [`errors.md`](contracts/errors.md), the team's error vocabulary |

Each document starts with the front matter in [`../../_templates/catalog-entry.md`](../../_templates/catalog-entry.md) so its status, steward and version are clear.

Everything here is `status: draft` until the steward approves it. The first slice taken through phase 5 of the [how-to](../../../guidelines/product-ontology/08-how-to-build.md) is the journey *Hiring a team member* (`pt:journey/member-hiring`); the entries for the capabilities it uses are drafts written by the domain agents. The same journey is the first slice taken through phase 6: its contracts are in `contracts/`, written by the domain agents to the proposed [contract template](../../_templates/contract.md), and its rules, specifications, contracts and glossary terms are nodes in the knowledge graph.
