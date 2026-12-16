# id: tech:catalog/specification/semantic-model-registration
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/semantic-model-registration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Shared semantic model registry; Decisions from review
#          "Who governs shared semantic models?" and "How many registers ...?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "shared model registry; originating team
#          governs"),
#          ontologies/business-support/domain-models/journey-map.md (Bringing a business data asset under governance,
#          stages 1 and 4),
#          ontologies/technical/domain-models/journey-map.md (Registering a shared semantic model, stage 3 and outcome),
#          pt:catalog/contract/shared-model-registration (output "A model offered for registration"),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate)
# decisions: ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17),
#            ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16); open-register/FINAL-SET.md (pt-076); open-register-3/FINAL-SET.md (pt3-045); open-register-4/FINAL-SET.md (tech4-063, pt4-064); open-register-4/BOARD-ANSWERS.md (P-33)
# rules: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them;
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies;
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 2)
# Not covered, because undecided: whether the knowledge a business data asset carries is registered when no model is
# offered; registration criteria; when a person checks an unclear entry; the versioning convention beyond P-33 and the names of
# entry statuses; offers from teams
# that are not Product Teams; rights to reuse. See Open questions in capabilities/semantic-model-registration.md.
Feature: Semantic model registration

  Scenario: A model offered by the team that built it is registered with that team as its governing team
    Given a Product Team's Domain modeler has approved offering a model the team built, as part of declaring a business data asset
    When the model reaches the shared semantic model registry
    Then the registry entry records the model with the offering team as its governing team, and its scope of meaning
    And other teams can find the entry through the shared model registry

  Scenario: Registration moves no governance and changes nothing in the team's ontology
    Given a model has been registered with its governing team
    When the registry entry is recorded
    Then the governing team still decides whether the model changes, is corrected or is withdrawn
    And nothing in the governing team's product ontology has been changed by registration

  Scenario: A model is not registered with a team that did not build it as its governor
    Given a model is put forward for the registry by a team that did not build it
    When registration is attempted
    Then no registry entry names that team as the model's governing team
    And the team is pointed to the team that built the model

  Scenario: A shared model is a separate record from the recommendation and adoption register
    Given a model has been registered in the shared semantic model registry
    When the registration is recorded
    Then nothing is entered in the recommendation and adoption register

  Scenario: Registration is not the data asset's catalog entry
    Given a business data asset under governance has a model registered for it
    When the registry entry is recorded
    Then no entry in Business Support's data catalog has been made or changed by registration
    And the registry lists the data asset only by reference to its data catalog entry

  Scenario: A faulty or withdrawn model stays findable with a warning
    Given a registered model has been found faulty or withdrawn by its governing team
    When another team looks for the model in the registry
    Then the registry entry is still found
    And it carries a warning that the model is faulty or withdrawn

  Scenario: A prefix entry is listed and nothing about it is approved
    Given a Product Team has checked its proposed prefix against the registry and recorded it in its ontology setup
    When the team records the new prefix entry in the registry
    Then the prefix is listed with the team that recorded it, so later prefix checks find it
    And the registry approves, declines or checks nothing about the prefix
