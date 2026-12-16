# id: tech:catalog/specification/dependency-watch-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/dependency-watch-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Scope decisions "DevOps, CI/CD & reliability" and
#          "Production operations"; Decisions from review, "Who records the third-party and open-source components
#          products ship?"),
#          ontologies/technical/domain-models/context-map.md (open host service "Tooling the teams run themselves";
#          row "pipeline tooling, CI checks"),
#          ontologies/business-support/domain-models/journey-map.md (Remediating a known vulnerability, stage 1)
# rules: pt:catalog/policy/team-records-the-components-its-product-ships,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/engineering-principles-delivery
# Not covered, because undecided: which advisory, licence and support data are read and what counts as a finding;
# by when a team must act on a finding (EP-OPS-13 and EP-OPS-14 set how it acts); which findings are
# security-relevant; what a team is told when the data cannot be read; how soon a team is told.
# See Open questions in capabilities/dependency-watch-tooling.md.
Feature: Dependency watch tooling

  @proposed
  Scenario: A shipped component with a known vulnerability, licence change or end of support is reported to the team that ships it
    Given a Product Team runs the dependency watch tooling in its own pipeline
    And the team's shipped component inventory for its product has been generated at a build
    When the advisory, licence and support data the tooling reads show a vulnerability, a licence change or an end of support for a component and version the inventory lists
    Then, for a licence change or an end of support, the team is told which component and version is affected and what kind of finding it is
    And a security-relevant finding goes once to Business Support's Vulnerability tracking, which sends the owning team one notice
    And the tooling sends no second security notice of its own
    And the match is made by rule, with no judgement on each case

  Scenario: A drafted upgrade changes nothing in the product without the Product Team's approval
    Given the tooling has drafted an upgrade for an affected component
    When the Product engineer has not approved it as a live product change
    Then nothing in the product is changed by the drafted upgrade
    And the decision on the upgrade stays with the Product Team

  Scenario: The tooling runs in the team's own pipeline and the Technical Team runs nothing in production
    Given the Technical Team has made the dependency watch tooling available to the Product Teams
    When a Product Team uses it
    Then the tooling runs in the pipeline the team operates
    And nothing is run in production and nothing is patched or upgraded in any product by the Technical Team
    And nothing is required of the team by the tooling

  Scenario: The watch works from the team's own inventory and not from the register of recommendations
    Given a component the Technical Team has recommended is recorded in the register of recommendations and adoptions
    When it is to be found whether a product ships that component
    Then the answer comes from the Product Team's own shipped component inventory
    And the register is not used in its place
