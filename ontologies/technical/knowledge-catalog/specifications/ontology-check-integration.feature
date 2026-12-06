# id: tech:catalog/specification/ontology-check-integration
# status: draft
# steward: TBD
# capability: tech:capability/ontology-check-integration
# sources: ontologies/technical/domain-models/domain-map.md (purpose; Delivery Practices & Tooling; scope decisions),
#          ontologies/technical/domain-models/context-map.md ("ontology checks"; "pipeline tooling, CI checks";
#          domain coupling), ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and
#          validation tooling, stage 4), graph mode and mode reason (candidate),
#          tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: which row carries the packaged steps to a Product Team; whether a failed step
# stops a team's pipeline or release; the line with Pipeline ontology checks; what makes agent automation ready
# to package; how teams running a faulty step are warned.
# See Open questions in capabilities/ontology-check-integration.md.
Feature: Ontology check integration

  Scenario: A release of the pipeline ontology checks is packaged as pipeline steps for approval
    Given Ontology quality & validation tooling has made a release of the pipeline ontology checks available
    When the release is packaged as pipeline steps
    Then the packaged pipeline steps are put to the Pipeline tooling engineer for approval
    And the packaged pipeline steps stand for nothing until they are approved

  Scenario: Packaged steps stand only once the Pipeline tooling engineer approves them
    Given packaged pipeline steps await approval
    When the Pipeline tooling engineer declines them
    Then they stand for nothing
    And steps already approved are unchanged

  Scenario: Checks that have not been released are not packaged
    Given no release of the pipeline ontology checks has been made available
    When pipeline steps are asked for
    Then nothing is packaged

  Scenario: Packaging leaves what each check tests unchanged
    Given a release of the pipeline ontology checks says what each check tests
    When the release is packaged as pipeline steps
    Then each packaged step tests what its check tests
    And a change to what a check tests is left to Ontology quality & validation tooling

  Scenario: The Technical Team offers the steps and runs none of them
    Given packaged pipeline steps have been approved
    When they are ready to be offered to Product Teams
    Then the Technical Team runs no team's pipeline and nothing in production
    And no Product Team is required to adopt them
    And nothing in a team's ontology is changed by them
    And the Technical Team approves or blocks nothing in a team's release
