# id: tech:catalog/specification/component-adoption-support
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/component-adoption-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; purpose
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions
#          "Production operations" and "Billing"),
#          ontologies/product-team/domain-models/journey-map.md (Keeping shipped components and dependencies
#          current, stages 3 and 4),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1);
#        tech:catalog/policy/one-standard-billing-service-for-every-product (point 1);
#        pt:catalog/policy/team-records-the-components-its-product-ships;
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (points 1 and 3);
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-08)
# Not covered, because undecided: help for components outside the maintained reusable set; which questions
# AI answers with no person present; whether or by when a team must upgrade; what follows documentation
# found wrong at review. See Open questions in capabilities/component-adoption-support.md.
Feature: Component adoption support

  @proposed
  Scenario: A published release is documented for embedding and upgrade without waiting for a person
    Given the Component maintainer has approved a release of a shared component and it is published
    When the release is documented
    Then documentation for embedding the release and upgrading to it is available to every Product Team
    And the Component maintainer reviews the documentation afterwards

  Scenario: A drafted release is not documented as a release
    Given a release of a shared component has been drafted and not approved
    When documentation of it is asked for
    Then no documentation is given for it as a release
    And every product keeps the release it embeds

  Scenario: Help with an upgrade leaves the choice with the team
    Given a Product Team is choosing an upgrade or replacement of a shared component its product ships
    When the team is helped with its choice
    Then the team has been asked for no approval and given none
    And the team chooses its upgrade or replacement in its own architecture and framework selection
    And the team remains free not to upgrade where no approved standard requires it

  Scenario: Help changes nothing in the product
    Given a Product Team has chosen to upgrade a shared component
    When the team is helped while it upgrades
    Then the team upgrades, tests and deploys in its own product
    And nothing of the Technical Team runs in production
    And the help is not the product's record of what it ships

  Scenario: Help never proposes a second billing service
    Given a Product Team is upgrading the standard billing integration
    When the team is helped with its choice
    Then no billing service other than the standard billing service is proposed in its place
