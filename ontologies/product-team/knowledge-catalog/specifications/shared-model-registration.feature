# id: pt:catalog/specification/shared-model-registration
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/shared-model-registration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions; tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description, mode reason and the
#          Catalog steward's contribution); ontologies/technical/domain-models/domain-map.md (Decisions from review: "Who
#          governs shared semantic models?"); guidelines/product-ontology/02-lifecycle.md ("Reuse across products",
#          Established); ontologies/product-team/domain-models/journey-map.md (pt:journey/existing-product-ontology-build,
#          stage 9; pt:journey/shared-model-contribution); ontologies/technical/knowledge-graph/graph.yaml
#          (tech:journey/shared-model-reuse, tech:journey/shared-model-registration);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2 and 15);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
# Decided 7 December 2026: contributions to the registry wait for approved meaning (Product Ontology 2); the governing
#          team authorizes reuse inside Durion, with Intellectual property support advising (Product Ontology 15); a
#          decision not to adopt reaches the registry only if the team chooses to share it, with its reason
#          (Knowledge Engineering 6).
# Decided 10 December 2026 (third open register, pt3-043.9): adopters are notified through the registry before a new
#          version; their comments are advice.
# Not specified because undecided: what makes a model registrable; whether generalization changes the model; the
#          versioning convention.
Feature: Shared model registration
  Registering and governing the models this team originates in the shared semantic model registry, and reusing models
  registered by others.

  Scenario: A registered model is adopted only once it is judged compatible
    Given a registered model has been found for part of the product's domain
    And its domain and meanings have been judged compatible with the product's
    When the Domain modeler approves the adoption
    Then the model is adopted into the product's model
    And the adoption is passed on for the product's record of the shared assets it depends on

  Scenario: A registered model judged not compatible is not adopted
    Given a registered model has been found for part of the product's domain
    And its domain or meanings have been judged not compatible with the product's
    When its adoption is proposed
    Then the model is not adopted

  Scenario: The team offers a model it built, as its governing team
    Given the team built a model that could serve other products
    And the model is consistent with the team's approved catalog
    When the Domain modeler approves offering it
    Then the model is offered to the Shared semantic model registry with this team named as its governing team
    And the Technical Team keeps the registry but does not govern the model

  Scenario: Nothing is offered or adopted without the Domain modeler's approval
    Given AI has prepared an offer of a model or the adoption of a registered model
    And the Domain modeler has not approved it
    Then no model is offered and none is adopted

  Scenario: A change to a model the team governs is the team's decision
    Given a model this team built is in the Shared semantic model registry
    When a change to the model is put forward
    Then whether the model changes is decided by this team as its governing team
    And the Technical Team, which keeps the registry, does not decide it

  Scenario: A model is not offered before its meaning is approved
    Given the team is building its ontology
    And the meaning of a model it built has not been approved
    When offering the model to the Shared semantic model registry is proposed
    Then the model is not offered

  Scenario: Reuse of a model inside Durion is authorized by its governing team
    Given a model this team governs is in the Shared semantic model registry
    When another Durion product asks to reuse it
    Then the reuse is authorized or refused by this team as the governing team
    And advice comes from Business Support's Intellectual property support
    And no intellectual property is assigned by the authorization

  Scenario: A decision not to adopt is shared only by the team's choice
    Given the team has decided not to adopt a registered model
    When the team has not chosen to share that decision
    Then nothing about it is sent to the Shared semantic model registry
    And when the team chooses to share it, it goes to the registry with its reason

  # Basis: third open register, pt3-043.9 (FINAL-SET.md, 10 December 2026); steward survey, Product Ontology 16
  Scenario: Adopters are notified before a new version, and their comments are advice
    Given a model this team governs has been recorded as adopted by other teams
    When the team is to publish a new version of it
    Then every team that recorded the model as adopted is notified through the registry first
    And their comments are advice
    And the new version does not wait for their approval
