---
id: mgmt:catalog/invariant/only-management-ends-employment
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:subdomain/employment-separation, mgmt:capability/employment-agreements, mgmt:capability/termination-decision, mgmt:capability/termination-execution]
rule_kind: invariant
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# Only the Management Team ends employment

The decision to terminate employment is reserved to the Management Team. It sits in Employment & separation, which also carries it out.[^1] A team may remove a member from the team, but not from the company: **team removal does not terminate employment**.[^2]

Why it matters to hiring: the person a team selects is employed by the corporation under an employment agreement, not by the team. The team decides its membership; it never decides whether the employment continues.

This entry covers a termination decided by the corporation. A resignation is the member's own act: it starts in the member's team and passes to Employment & separation for the employment side.[^3]

## Open questions

- What happens to a person's employment and published role after a team removes them (placement elsewhere, for how long) is not recorded here; the operating model lists transfer procedures under "To define".
- Outside evidence is missing: the US federal and state rules that bear on ending employment (and where Canada differs) are not in the RAG. They would constrain how the decision is carried out, not where it sits.

[^1]: `ontologies/management/domain-models/domain-map.md`, Human Resources, Employment & separation row ("the decision to terminate employment (reserved to the Management Team) and carrying it out"), and Decisions from review, "Who owns employment termination?".
[^2]: `mgmt:rag/organizational-operating-model`, section 08: table "Reserved outside the Product Team" ("Terminate employment"), "Remove a member from the team (not the company)", and "Team removal does not terminate employment"; also "Management retains employment termination authority" (TMLU section). The operating model is evidence and a working draft. `ontologies/product-team/domain-models/domain-map.md` repeats the reserved item.
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Where is a team member's resignation handled?".
