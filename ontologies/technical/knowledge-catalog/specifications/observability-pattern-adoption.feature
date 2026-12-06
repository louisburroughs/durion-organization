# id: tech:catalog/specification/observability-pattern-adoption
# status: draft
# steward: TBD
# capability: tech:capability/observability-pattern-adoption
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD &
#          reliability" and "Production operations"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (link "observability patterns"; Product Teams,
#          "observability practices & tooling"; open host service),
#          ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what the capability does in one product's set-up; whether it provides tooling
# or practices only; what is checked before approval; a team's need with no pattern; personal data in
# telemetry; retiring a practice. See Open questions in capabilities/observability-pattern-adoption.md.
Feature: Observability pattern adoption

  Scenario: An observability practice is offered only once the Observability tooling engineer has approved it
    Given a reference architecture has an observability pattern from Reference architectures & patterns
    And an observability practice has been drafted from the pattern
    When the Observability tooling engineer approves the practice
    Then the practice is offered to every Product Team's SRE

  Scenario: A drafted practice that is not approved, or is declined, is offered to no team
    Given an observability practice has been drafted from an observability pattern
    When the Observability tooling engineer has not approved it, or declines it
    Then the practice is offered to no Product Team
    And the practices already offered are unchanged

  Scenario: Observability practices are provided to Product Teams and run by them
    Given an observability practice is offered
    When a Product Team sets up monitoring for its production environment
    Then the team's Site reliability engineer sets up and runs the monitoring in the product
    And the Technical Team installs, operates and monitors nothing in the product
    And the Technical Team sets no reliability target for the product and handles no incident

  Scenario: An offered practice binds no team
    Given an observability practice is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only a standard approved in the Management Team's Standards subdomain would bind the team
