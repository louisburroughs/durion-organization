# id: tech:catalog/specification/model-reuse-compatibility-assessment
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/model-reuse-compatibility-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, relation "assessment of fit for the Product Team's product"; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 9),
#          ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stages 2 and 3),
#          ontologies/technical/domain-models/domain-map.md (Shared semantic model registry; Decisions from review), guidelines rules 5 and 15
# rules: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them (point 1),
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 and 2)
# "Meaning difference" is a proposed name; "compatibility judgement" is the term the adoption support contract uses.
# Not covered, because undecided: the compatibility criteria; who authorizes reuse; where the judgement is kept.
# See Open questions in capabilities/model-reuse-compatibility-assessment.md.
Feature: Model reuse compatibility assessment

  Scenario: The adopting team judges whether a registered model fits its product
    Given a Product Team building the ontology of the product it already runs has drawn its domain map
    And a registered model may fit part of the product's domain
    When an AI agent has compared the model's definitions with the product's terms and flagged the meaning differences
    Then the Domain modeler records the team's compatibility judgement for the model and the product
    And the flagged differences are shown as flags, not as the judgement

  Scenario: A meaning difference does not change the registered model
    Given the compatibility judgement names a meaning difference between the model and the product
    When the Domain modeler wants the model to mean what the product means
    Then the registered model is unchanged by the assessment
    And a change to the model is for the team that built and governs it to decide

  Scenario: A compatible model is not thereby authorized for reuse
    Given the compatibility judgement says the model is compatible with the product
    When the team considers adopting the model
    Then the judgement is not taken as authorization to reuse the model

  Scenario: The method helps and does not decide
    Given the Semantic registry curator helps the Domain modeler apply the compatibility method
    When the team reaches its compatibility judgement
    Then the judgement is the adopting team's
    And nothing in the team's ontology is changed by the assessment
