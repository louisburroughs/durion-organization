# id: pt:catalog/specification/shared-model-registration
# status: draft
# steward: TBD
# capability: pt:capability/shared-model-registration
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions; tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description, mode reason and the
#          Catalog steward's contribution); ontologies/technical/domain-models/domain-map.md (Decisions from review: "Who
#          governs shared semantic models?"); guidelines/product-ontology/02-lifecycle.md ("Reuse across products",
#          Established); ontologies/product-team/domain-models/journey-map.md (pt:journey/existing-product-ontology-build,
#          stage 9; pt:journey/shared-model-contribution); ontologies/technical/knowledge-graph/graph.yaml
#          (tech:journey/shared-model-reuse, tech:journey/shared-model-registration)
# Not specified because undecided: whether contributing a model needs an IP step; how reusing teams are consulted before
#          a change; what makes a model registrable; whether generalization changes the model; whether a model may be
#          offered before its meaning is approved in the build journey; the versioning convention.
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
