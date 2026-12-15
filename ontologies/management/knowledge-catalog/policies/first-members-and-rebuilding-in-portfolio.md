---
id: mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/venture-establishment, mgmt:capability/product-team-rebuilding, mgmt:subdomain/product-portfolio-management]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Product portfolio management; Human Resources; Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?")
  - ontologies/product-team/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - pt:catalog/policy/team-selects-its-own-members
---

# First members and rebuilding sit in Product portfolio management

Forming the first members of a new Product Team, and rebuilding a Product Team that has lost most of its people, sit in Product portfolio management. In every other case a Product Team selects and hires its own members.

1. **Forming the first members of a new Product Team sits in Product portfolio management.**[^1]
2. **Rebuilding a Product Team that has lost most of its people sits in Product portfolio management.**[^1]
3. **Otherwise the team selects.** Hiring decisions stay with the teams: a Product Team selects and hires its own members within corporate personnel and budget procedures.[^2] See [the team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team).
4. **Employment stays in Human Resources.** The Management Team owns employment, payroll and benefits; taking on the people selected sits in Talent acquisition.[^3] Forming first members or rebuilding a team employs nobody and ends nobody's employment ([only the Management Team ends employment](../invariants/only-management-ends-employment.md), which places the termination decision in Employment & separation).

No source says in one sentence that points 1 and 2 are an exception to point 3. The domain map records both, and the decision row answers "who forms the first members ... or rebuilds" with Product portfolio management; reading the two together as rule and exception is this entry's reading, for the steward to confirm.

## Classification

`application-policy`: a choice about where a responsibility sits, changeable by decision. It is not an invariant.

## Governs

- [Venture establishment](../capabilities/venture-establishment.md)
- [Product Team rebuilding](../capabilities/product-team-rebuilding.md)

## Open questions

- **When the exception ends.** The graph (candidate) says the first members are formed and the team then takes over its own selection and hiring, that a venture is followed "until the team runs itself", and that a team is rebuilt "until the team can select and hire for itself again". The journey maps record as gaps that neither "runs itself" nor "can hire for itself again" is defined. No domain map or decision states the end. *Partly settled* (S&G 12): Product portfolio management selects in the team's place, by named hand-over to Talent acquisition, until the team can reach consensus; TMLUs are agreed before hiring returns to the team (S&G 4).
- What "lost most of its people" means: no number, share or period is recorded.
- Whether the remaining members of a team being rebuilt, or the first members already formed, take part in the choice of further members. The Product Team graph has a candidate capability for the team's cooperation (`pt:capability/team-rebuild-cooperation`); what cooperation gives the team is not recorded.
- Whether the hire approval against published conditions of employment, the offer and the checks apply to people chosen under points 1 and 2 (Management domain map, open question 8, fifth item).
- The Product Team's policy states point 3 with no exception. Needs agreement from `pt-management`.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review: "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? Product portfolio management."; Strategy & Governance, Product portfolio management row: "forming the first members of a new Product Team or rebuilding one". `mgmt:rag/organizational-operating-model` (evidence, working draft): "The Management Team decides whether to authorize a new venture, split the team, recruit successors or transfer the product to another team."
[^2]: `ontologies/management/domain-models/domain-map.md`, Human Resources: "Hiring decisions stay with the teams, and Business Support equips them." `ontologies/product-team/domain-models/domain-map.md`, delegated column: "Select and hire members within corporate personnel and budget procedures".
[^3]: `ontologies/management/domain-models/domain-map.md`, Human Resources introduction and Talent acquisition row ("taking on the people a team has selected").
