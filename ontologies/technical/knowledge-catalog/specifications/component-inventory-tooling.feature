# id: tech:catalog/specification/component-inventory-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/component-inventory-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Scope decisions "DevOps, CI/CD & reliability" and
#          "Production operations"; Decisions from review, "Who records the third-party and open-source components
#          products ship?"),
#          ontologies/technical/domain-models/context-map.md (open host service "Tooling the teams run themselves";
#          row "pipeline tooling, CI checks"),
#          ontologies/product-team/domain-models/journey-map.md (Keeping shipped components and dependencies current, stage 1),
#          pt:catalog/contract/shipped-component-inventory (error behaviour)
# rules: pt:catalog/policy/team-records-the-components-its-product-ships,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: which build manifests are read and what an entry holds; what the team is told when a
# build's manifests cannot be read; whether a team must use this tooling. See Open questions in capabilities/component-inventory-tooling.md.
Feature: Component inventory tooling

  @proposed
  Scenario: A build lists the components and versions the release ships
    Given a Product Team runs the component inventory tooling in its own pipeline
    When the team builds a release of its product
    Then the third-party and open-source components and versions the release ships are listed from the build by code
    And no judgement is made on each release
    And the list becomes the team's shipped component inventory for that release

  Scenario: The shipped component inventory stays the Product Team's own record
    Given the Technical Team has made the component inventory tooling available to the Product Teams
    When a team's shipped component inventory is generated with it
    Then the inventory is kept by the Product Team as its own record
    And the Technical Team keeps no record of what the product ships

  Scenario: The tooling runs in the team's own pipeline and the Technical Team runs nothing in production
    Given a Product Team uses the component inventory tooling
    When the product is built and deployed
    Then the tooling runs in the pipeline the team operates
    And nothing is run in production by the Technical Team

  Scenario: The register of recommendations does not stand in for the inventory
    Given a component the Technical Team has recommended is recorded in the register of recommendations and adoptions
    When it is to be known whether a product ships that component
    Then the answer comes from the team's shipped component inventory generated with the tooling
    And the register is not used in its place

  Scenario: Without the tooling no new inventory is generated
    Given the component inventory tooling is not available to a Product Team
    When the team builds its product
    Then no new shipped component inventory is generated
    And the last inventory the team recorded stands
