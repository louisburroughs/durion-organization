# id: pt:catalog/specification/user-experience-design
# status: accepted
# version: 1.0.0
# steward: pt:role/product-designer
# capability: pt:capability/user-experience-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Product design & UX; Decisions from review,
#          "Who covers design and user experience?"), ontologies/product-team/domain-models/context-map.md
#          (Product design & UX | Product engineering | designs), ontologies/product-team/knowledge-graph/graph.yaml
#          (candidate mode and roles), guidelines/product-ontology/README.md (rule 3, Established),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: how discovery findings reach design; whether a design must use the
# product's own design system.
# See Open questions in capabilities/user-experience-design.md.
Feature: User experience design

  Scenario: A recorded design goes to Product engineering to be built
    Given planned work changes what the product's users see or do
    And the Product designer has drafted the user flows, interactions and interface for it
    When the Product designer records the design as the one to build
    Then the design is available to Product engineering to build

  @proposed
  Scenario: A drafted design is not built until the Product designer records it
    Given a design has been drafted with the help of AI
    And the Product designer has not recorded it
    When Product engineering looks for the design to build
    Then the draft is not available as a design to build

  Scenario: The team designs its own product
    Given the Technical Team supplies design methods and reusable design systems
    When the team designs a change to its product
    Then the design is the team's own
    And the Technical Team's methods and systems are used where they help, without the Technical Team's approval

  Scenario: A design that needs behaviour the approved catalog does not describe goes to catalog change first
    Given a design needs the product to behave in a way the approved catalog and contracts do not describe
    When the Product designer would record the design
    Then the design is not recorded as one to build
    And the behaviour is taken to catalog change first

  @proposed
  Scenario: The Product engineer's feasibility input is kept with the draft
    Given the Product designer has drafted a design
    When the Product engineer gives feasibility input on it before it is built
    Then the input is kept with the draft for the Product designer to weigh
    And the choice of design remains the Product designer's

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: A design that changes a user workflow goes to usability testing before build
    Given the Product designer has recorded a design that changes a user workflow
    When it is to go to Product engineering to be built
    Then it is usability-tested first
    And a design that changes no user workflow is tested only if the team chooses

  # Product Team decisions-steward-survey.md, Product Development 14.
  Scenario: A design revised during build is followed by the build
    Given a recorded design is being built
    When the Product designer records a revised version of it
    Then the build follows the revised version
