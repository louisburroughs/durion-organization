# id: tech:catalog/specification/shared-model-fault-notification
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/shared-model-fault-notification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Shared semantic model registry; Decisions from review
#          "Who governs shared semantic models?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "shared model registry; originating team
#          governs"; section 2, open host service),
#          ontologies/product-team/domain-models/journey-map.md (Responding to a change in a shared model, generator or
#          validation tool, stage 1),
#          ontologies/technical/domain-models/journey-map.md (Handling a faulty or withdrawn shared model, stages 1 to 3),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.9),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063)
# rules: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them (point 1);
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 and 2)
# Not covered, because undecided: the names of registry statuses and whether "superseded" is one; notices of a
# change that is neither a fault, a withdrawal nor a new version; adopting teams that can no longer be reached; what the
# warning carries beyond the model, its governing team and faulty or withdrawn. See Open questions in
# capabilities/shared-model-fault-notification.md.
Feature: Shared model notification

  @proposed
  Scenario: Every recorded adopting team is warned of a faulty or withdrawn model
    Given the governing team of a registered model has found it faulty or has withdrawn it, and has raised it
    And the model adoption record shows the teams that have adopted the model
    When the warning is passed on from the shared semantic model registry
    Then every team recorded as having adopted the model receives the warning, naming the model, its governing team and whether it is faulty or withdrawn
    And the warnings sent are recorded with the model in the registry

  Scenario: Only the governing team's raising is passed on
    Given a team that does not govern a registered model reports that the model is faulty
    When it asks for the report to be passed to the model's adopting teams
    Then no warning is sent
    And the team is pointed to the model's governing team

  Scenario: The warning asks no approval and changes nothing in an adopting team's ontology
    Given a Product Team has received a warning that a model it adopted is faulty or withdrawn
    When the warning has been sent
    Then the team has been asked for no approval and given none
    And nothing in the team's product ontology has been changed by the warning
    And what the team does in response is its own decision

  Scenario: The warning changes neither the model nor its governing
    Given the governing team has raised a fault in a registered model
    When the warning is passed on to the adopting teams
    Then the model is not changed by the registry
    And the governing team still governs the model

  @proposed
  Scenario: A model no team is recorded as having adopted
    Given the governing team has raised a fault in a registered model
    And the model adoption record shows no team as having adopted the model
    When the warning is to be passed on
    Then no warning is sent
    And the registry records that no adopting team was recorded, for the governing team to see

  Scenario: Every recorded adopting team is told of a new version
    Given the governing team of a registered model has released a new version of it
    And the model adoption record shows the teams that have adopted the model
    When the notice is passed on from the shared semantic model registry
    Then every team recorded as having adopted the model is told of the new version

  Scenario: The adopting team decides when to act
    Given an adopting team has received a warning that a model it adopted is faulty or withdrawn
    When the team reads the warning
    Then the warning states no duty or deadline to act
    And the team decides when to act and records the risk

  Scenario: Adopters are told of a proposed version before it is published
    Given the governing team of a registered model proposes a new version and has not yet published it
    And the model adoption record shows the teams that have adopted the model
    When the governing team's notice of the proposed version is passed on from the shared semantic model registry
    Then every team recorded as having adopted the model receives the notice
    And what was sent is recorded with the model in the registry
    And any comment an adopting team sends back is advice, and publication of the version does not wait for it
    And nothing is approved by the registry or by the adopting teams
