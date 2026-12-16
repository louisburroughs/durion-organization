# id: tech:catalog/specification/ontology-check-integration
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/ontology-check-integration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (purpose; Delivery Practices & Tooling; scope decisions),
#          ontologies/technical/domain-models/context-map.md ("ontology checks"; "pipeline tooling, CI checks";
#          domain coupling), ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and
#          validation tooling, stage 4), graph mode and mode reason (candidate),
#          tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2 and 3),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: the line with Pipeline ontology checks; what makes agent automation ready
# to package; how teams running a faulty step are given a corrected version.
# See Open questions in capabilities/ontology-check-integration.md.
Feature: Ontology check integration

  @proposed
  Scenario: A release of the pipeline ontology checks is packaged as pipeline steps for approval
    Given Ontology quality & validation tooling has made a release of the pipeline ontology checks available
    When the release is packaged as pipeline steps
    Then the packaged pipeline steps are put to the Pipeline tooling engineer for approval
    And the packaged pipeline steps stand for nothing until they are approved

  @proposed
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

  Scenario: Approved steps reach the Product Teams' DevOps on the pipeline tooling row
    Given packaged pipeline steps have been approved
    When they are offered to Product Teams
    Then they are offered to the Product Teams' DevOps on the row "pipeline tooling, CI checks"
    And the ontology quality tools themselves reach Catalog stewardship & change control on the row "ontology validation tooling"

  Scenario: The team sets whether a failed step blocks its own pipeline
    Given a Product Team has adopted the packaged steps into its own pipeline
    When a packaged step fails
    Then the failure is a finding the team weighs
    And whether it blocks the pipeline is as the team has set it
    And the failure is a non-conformance only where an approved standard requires the check
