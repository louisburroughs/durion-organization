# Business Support Team: knowledge catalog

The authoritative, versioned statement of business meaning for this team, in Markdown (and Gherkin for specifications). Domain agents propose changes; human stewards validate them in review. **Update the rules here before changing business behaviour.**

| Path | Contents |
| --- | --- |
| [`glossary.md`](glossary.md) | Terms and their agreed definitions |
| `policies/` | Policies, one file each |
| `invariants/` | Rules that must always hold |
| `state-models/` | Lifecycles of key entities (states, transitions, guards) |
| `specifications/` | Gherkin `.feature` files describing expected behaviour |

Each document starts with the front matter in [`../../_templates/catalog-entry.md`](../../_templates/catalog-entry.md) so its status, steward and version are clear.
