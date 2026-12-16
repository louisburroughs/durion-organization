# id: tech:catalog/specification/model-adoption-record
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/model-adoption-record
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Shared semantic model registry; Decisions from review
#          "Who governs shared semantic models?" and "How many registers does the Technical Team keep ...?"),
#          ontologies/technical/domain-models/journey-map.md (Reusing a shared semantic model, stages 3 to 5 and outcome;
#          Handling a faulty or withdrawn shared model, stage 2),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          pt:catalog/contract/shared-model-registration (output "An adopted model"; guarantees 1 and 5)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions (points 1 and 2);
#        tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them (point 1);
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 and 2)
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
# decisions: ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-022: a shared decision not
#            to adopt arrives from the Product Team's record-adoption-decline and is recorded by record-shared-non-adoption;
#            the scenarios below already state what is promised)
# Not covered, because undecided: how an adoption reaches the record;
# the versioning convention; how a team leaves the record; retention; readers outside the registry.
# See Open questions in capabilities/model-adoption-record.md.
Feature: Model adoption record

  @proposed
  Scenario: An approved adoption is recorded with the adopting team and the version
    Given a Product Team's Domain modeler has approved the adoption of a registered model in the team's shared model registration
    And the team has recorded its dependency on the model in its own product
    When the adoption is passed on to the shared semantic model registry
    Then the model adoption record shows the team as having adopted the model, in the version the registry entry names
    And the record names the team, never a person

  Scenario: An adoption the team has not approved is not recorded
    Given a proposed adoption of a registered model that the adopting team's Domain modeler has not approved
    When it is put forward for the model adoption record
    Then nothing is recorded
    And the proposal is pointed back to the team's shared model registration

  Scenario: Shared model adoptions and recommended item adoptions are kept in separate records
    Given a team's adoption of a registered model and a team's adoption of a recommended component
    When each is put forward for the model adoption record
    Then the adoption of the registered model is recorded there
    And the adoption of the component is not recorded there and is pointed to the recommendation and adoption register
    And the adoption of the registered model is not entered in the recommendation and adoption register

  Scenario: Recording an adoption governs nothing
    Given a team's approved adoption of a registered model
    When the adoption is recorded
    Then the model is not changed and its governing team still governs it
    And nothing in the adopting team's product ontology has been changed, approved or required by the record

  Scenario: The recorded adopters of a model can be read
    Given the model adoption record shows the teams that have adopted a registered model
    When the recorded adopters of the model are asked for within the registry
    Then each recorded adopter is given with the version it adopted
    And a model no team is recorded as having adopted is shown as having no recorded adopter

  Scenario: A decision not to adopt is recorded only when the team shares it
    Given a Product Team has decided not to adopt a registered model
    When the team chooses to share its decision with its reason
    Then the model adoption record shows the decision and its reason for that team
    And the team is not counted as an adopter of the model

  Scenario: A decision not to adopt that the team keeps to itself is not recorded
    Given a Product Team has decided not to adopt a registered model
    When the team does not choose to share its decision
    Then nothing is recorded
    And nothing is asked of the team
