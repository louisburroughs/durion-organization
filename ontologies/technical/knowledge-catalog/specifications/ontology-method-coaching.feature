# id: tech:catalog/specification/ontology-method-coaching
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/ontology-method-coaching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode, mode reason, contributing roles; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 3),
#          ontologies/technical/domain-models/journey-map.md (Coaching a Product Team on its ontology, stages 3 to 5),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering), context-map design rules, guidelines rule 5
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3),
#        tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them (point 1)
# "Coaching request" and "method lesson" are proposed names.
# Not covered, because undecided: how a coaching request is taken in; what of a team's ontology a method lesson
# may hold; the limits of unattended answers. See Open questions in capabilities/ontology-method-coaching.md.
Feature: Ontology method coaching

  Scenario: The team is coached and does the work itself
    Given a Product Team has decided to build the ontology of the product it already runs
    And the Domain modeler has asked for coaching on an approved ontology method
    When the Ontology methodologist coaches the team on that method
    Then the Domain modeler and the Catalog steward apply the method to the product's ontology themselves
    And the team stays accountable for its ontology

  Scenario: Coaching decides nothing in the team's ontology
    Given the Domain modeler asks the Ontology methodologist which of two domain boundaries is right for the product
    When the Ontology methodologist coaches on the question
    Then the methodologist explains what the method asks the team to weigh
    And the choice is made by the team under its own decision rights, not by the Technical Team

  Scenario: Coaching is not a condition of the team's work
    Given a Product Team has not asked for coaching
    When the team builds its ontology with the approved methods
    Then nothing in the team's work waits on, or is approved by, the Technical Team

  Scenario: A pointer to a registered model is not adoption
    Given the Semantic registry curator points the team to a registered model during coaching
    When the team considers the model
    Then whether it fits is judged with the model reuse compatibility method
    And the registered model stays governed by the team that built it

  Scenario: Only approved methods are coached as the method
    Given an AI agent has drafted a method revision that the Ontology methodologist has not approved
    When the team is coached
    Then the team is coached on the last approved method version
    And the drafted revision is not presented as the method
