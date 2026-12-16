# id: mgmt:catalog/specification/product-cover-arrangement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/product-cover-arrangement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from review,
#          who keeps a product running when its Product Team cannot, and which subdomain arranges cover),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, what is reserved in an emergency),
#          ontologies/management/domain-models/context-map.md (Product Teams and Product portfolio management, cover),
#          ontologies/management/domain-models/journey-map.md (Determining and responding to a failing Product Team;
#          Arranging cover for a product its team cannot run),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/product-cover-arranged-case-by-case-in-portfolio,
#        mgmt:catalog/invariant/only-management-ends-employment,
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
# Decided in Strategy & Governance 11 (decisions-steward-survey.md): cover is chosen by consensus in Team failure
# determination, only for a team that cannot run its product; a Technical Team member covers only by joining the team.
# Not covered, because undecided: what "cannot run" means and who reports it; where named people are found; the terms of cover; what
# shows that a team can take the product back; nobody available or a person declining; how break-glass
# access is asked for; how cover joins a declared emergency. See Open questions in
# capabilities/product-cover-arrangement.md.
# The third scenario rests on the capability's candidate mode (AI-assisted), which is not agreed.
Feature: Product cover arrangement

  Scenario: A product whose team cannot run it is kept running by cover arranged case by case
    Given a Product Team cannot run its product
    When the Portfolio steward arranges cover from whoever is available
    Then the product is run by the people arranged as cover
    And the Product Team is told the cover arranged for its product
    And no standing operator is called on

  Scenario: Cover never makes the Technical Team the product's operator
    Given cover is being arranged for a product whose team cannot run it
    When the people who will keep the product running are arranged
    Then the Technical Team does not run the product in production

  @proposed
  Scenario: People are asked and terms agreed by a person
    Given people who are available and able to keep the product running have been found with AI help
    When cover is arranged
    Then each person is asked to step in by the holder of a role
    And the terms of cover are agreed by the holder of a role
    And no AI agent arranges cover on its own

  Scenario: Cover is only for a team that cannot run its product
    Given a Product Team is determined to be failing
    And the team can still run its product
    When the response is chosen
    Then cover is not imposed on the team

  Scenario: A Technical Team member covers only by joining the team
    Given a Technical Team member is available to keep the product running
    When cover is arranged
    Then the member covers only by joining the product's team
    And the Technical Team does not run the product

  Scenario: Cover lasts until a team takes the product back
    Given a product is run by arranged cover
    When the product's team, a rebuilt team or a successor team takes the product back
    Then the cover ends
    And the return of the product to a team is recorded in Product portfolio management

  Scenario: Arranging cover decides nothing about the product's future or anyone's employment
    Given cover is arranged for a product
    When the product is run under cover
    Then no succession, transfer or retirement of the product is decided by the arrangement
    And no member of the product's team stops being an employee because of it
