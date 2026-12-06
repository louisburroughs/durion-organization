# id: tech:catalog/specification/reuse-readiness-assessment
# status: draft
# steward: TBD
# capability: tech:capability/reuse-readiness-assessment
# sources: ontologies/technical/domain-models/domain-map.md (Generalization & validation; purpose),
#          ontologies/technical/domain-models/context-map.md (row "validated innovations"),
#          ontologies/technical/domain-models/journey-map.md (Generalizing and validating an innovation, outcome and stage 4;
#          Packaging and releasing a validated innovation, trigger),
#          ontologies/product-team/domain-models/journey-map.md (Sharing a local innovation with the Technical Team, stage 6),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/cross-context-validation (guarantees 1 and 2)
# Not covered, because undecided: the evidence that counts as ready; what happens to an innovation judged not ready;
# telling the origin team the outcome; whether packaging must wait for a judgement; how long a judgement stands.
# See Open questions in capabilities/reuse-readiness-assessment.md.
Feature: Reuse readiness assessment

  Scenario: An innovation judged ready is available for packaging
    Given a generalized innovation has an approved validation result
    And a summary of the validation evidence has been prepared for the Innovation generalizer
    When the Innovation generalizer judges the innovation ready to be packaged for other teams
    Then the readiness judgement is recorded with the evidence it rests on
    And the innovation is available to Packaging & dissemination

  Scenario: A summary of the evidence is not a readiness judgement
    Given a summary of the validation evidence has been prepared with AI help
    When the Innovation generalizer has not recorded a judgement
    Then the innovation is neither ready nor not ready
    And nothing is available to Packaging & dissemination on the summary alone

  Scenario: An innovation with no approved validation result is not judged ready
    Given an innovation has been generalized
    When no validation result for it has been approved
    Then no readiness judgement is recorded
    And the innovation is not available to Packaging & dissemination as ready

  Scenario: A readiness judgement binds no team
    Given the Innovation generalizer has judged an innovation ready
    When a team learns of the judgement
    Then the team is not required to adopt the innovation
    And nothing is approved or changed in any product
