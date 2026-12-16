# id: tech:catalog/specification/shared-model-adoption-support
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/shared-model-adoption-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Shared semantic model registry; Decisions from review
#          "Who governs shared semantic models?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "shared model registry; originating team
#          governs"; section 2, open host service),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 9),
#          ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stages 1 to 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate)
# rules: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them;
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies;
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 2)
# Not covered, because undecided: when a person steps in for a difficult adoption; the registry's limits; what is
# offered for a superseded model, and the names of the registry statuses (faulty and withdrawn models stay findable with a warning, Product Ontology 16); help for a team that is not a Product Team; an existing
# product's own overlapping model; rights to reuse. See Open questions in capabilities/shared-model-adoption-support.md.
Feature: Shared model adoption support

  @proposed
  Scenario: A team looking for a model learns which registered models may fit
    Given a Product Team building the ontology of its product looks for an existing model for part of its domain
    When the Semantic registry curator's agent searches the shared semantic model registry
    Then the team learns which registered models, if any, may fit that part of its domain, each with the team that governs it
    And the search is recorded with the part of the domain and the team, for the Semantic registry curator's review

  Scenario: Help asks no approval and the team decides whether to adopt
    Given a Product Team has been shown a registered model that may fit
    When adoption help is offered
    Then the team has been asked for no approval and given none
    And the team remains free not to adopt the model

  @proposed
  Scenario: Help with adoption follows the compatibility judgement and leaves the work to the team
    Given the compatibility of a registered model with a Product Team's product has been judged
    And the team has decided to adopt the model
    When the Semantic registry curator's agent helps the team adopt it
    Then the help is recorded with the model and the team
    And the team adopts the model into its own product ontology
    And nothing in the team's ontology is changed by adoption help

  Scenario: The registry does not change a model it does not govern
    Given a Product Team adopting a registered model finds that part of the model does not suit its product
    When it asks adoption support to change the model
    Then the model is not changed
    And the team is pointed to the team that governs the model

  Scenario: Help is not the record of an adoption
    Given a Product Team has been helped to adopt a registered model
    When the help is recorded
    Then nothing is recorded as an adoption by adoption support
    And nothing is entered in the recommendation and adoption register
