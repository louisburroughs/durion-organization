---
id: tech:standards-proposal/graph-node-and-edge-types
status: approved
owner: Technical Team (Architecture & Standards)
contributors: [Technical Team (Knowledge Engineering)]
sources:
  - ontologies/_schemas/README.md
  - ontologies/_schemas/knowledge-graph.schema.json
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-025, mgmt4-059)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-025, X1, tech5-020, tech5-052)
  - ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (section 2.1, mgmt5-025; section 5)
---

# Standards proposal: the knowledge-graph node and edge types

**What is proposed.** Approve the 11 node types and the 11 edge types listed in [`ontologies/_schemas/README.md`](../../../_schemas/README.md) and enforced by `ontologies/_schemas/knowledge-graph.schema.json`, without the `props` conventions, and add one line to the schema's README.

The type lists match the JSON Schema (checked, mgmt-098). The `props` conventions (mode, abstract journeys and deviations, branches) are not part of this proposal; they stay Technical Team proposals, and they have not been checked.

**The added line** (in `ontologies/_schemas/README.md`):

> No node or edge holds personal data in its label, description or `props`. A Concept names a kind of fact, never a fact about a person; an Actor is a role, never a person.

**Why.** The rule is stated today only in `CLAUDE.md` ("Never store personal data here"). Business Support's second security condition (no personal data in any graph node or `props`) needs it in the approved text itself.

**Decision.** Standards (Management Team, Shared Operations) decides, with the CTO agent's agreement. The agent teams agreed option B by consent on 11 December 2026 (mgmt5-025; X1). This file's status becomes `approved` only once Standards' decision is recorded in the Management domain map's "Decisions from review".

**Approved.** Standards' decision is recorded in `ontologies/management/domain-models/domain-map.md`, Decisions from review (11 December 2026; mgmt5-023, mgmt5-024, mgmt5-025, X1), and the template and schema edits are made (tech5-052).

**When approved.** Add the line to `ontologies/_schemas/README.md`; the type lists and the JSON Schema do not change.
