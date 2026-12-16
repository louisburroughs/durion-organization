# id: tech:catalog/specification/documentation-and-permissions-checks
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/documentation-and-permissions-checks
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason, roles; candidate),
#          ontologies/technical/domain-models/domain-map.md (CI/CD practices & pipeline tooling; Scope decisions
#          "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical
#          standards?"),
#          ontologies/technical/domain-models/context-map.md (rows "standards checks" and "pipeline tooling, CI checks";
#          open host service; design principle 2),
#          ontologies/product-team/domain-models/journey-map.md (Checking the ontology before a release, stage 4),
#          guidelines/product-ontology/05-contracts-and-tools.md (Established sections),
#          tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-006)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/engineering-principles-delivery,
#        tech:catalog/policy/engineering-principles-security
# Not covered, because undecided: what "stale" means;
# whether a check may be made mandatory in Product Team pipelines; whether a sandbox trial must come before a
# release of the checks; whether findings reach Standards or the Technical Team.
# See Open questions in capabilities/documentation-and-permissions-checks.md.
Feature: Documentation and permissions checks

  @proposed
  Scenario: An operation with missing documentation or no permission entry is rejected by the check the team runs
    Given a Product Team runs the documentation and permissions checks in its own pipeline
    And an operation in the team's OpenAPI document lacks documentation the confirmed standards check definition requires, or has no entry in the team's permissions file
    When the checks run on the team's OpenAPI document and permissions file
    Then the check result is a rejection that names each such operation and what is missing
    And the result is the same each time the checks run on the same files
    And nothing in the team's OpenAPI document or permissions file is changed by the checks

  Scenario: Documentation and permissions that meet the definition pass
    Given a Product Team runs the documentation and permissions checks in its own pipeline
    And every operation in the team's OpenAPI document has the documentation the confirmed standards check definition requires and an entry in the permissions file
    When the checks run
    Then the check result is a pass
    And the team has the result before its release decision

  Scenario: After a contract change the team runs the checks before deployment
    Given a Product Team has changed a contract and updated its API documentation
    When the team prepares to deploy the change
    Then the team runs the documentation and permissions checks in its own pipeline after the documentation update
    And the team has the check result before deployment
    And the Technical Team runs nothing in the team's pipeline

  Scenario: A check tests only what a confirmed standards check definition states
    Given a standards check definition has not been confirmed by the Standards proposer, or the standard behind it is not approved
    When a documentation and permissions check is to be built from it
    Then no check is built from it
    And no check tests for more than a confirmed definition states

  @proposed
  Scenario: An AI-drafted change to the check rules stands only once the Pipeline tooling engineer approves it
    Given a change to the rules of the documentation and permissions checks has been drafted with AI help
    When the Pipeline tooling engineer has not approved it
    Then the checks in the release the teams have are unchanged
    And the drafted change is not made available to any Product Team

  Scenario: A release of the checks is versioned and approved by an engineer other than its builder
    Given a release of the documentation and permissions checks has been built
    When it is to be made available to the Product Teams
    Then it carries a Semantic Versioning version number
    And it is approved by a Pipeline tooling engineer other than the one who built it
    And it is offered directly on the row "pipeline tooling, CI checks"

  Scenario: The checks run in the team's own pipeline and the Technical Team decides nothing for the team
    Given the Technical Team has made a release of the documentation and permissions checks available to the Product Teams
    When a Product Team uses it
    Then the checks run in the pipeline the team operates
    And the Technical Team runs nothing in production, corrects no documentation, decides no permission and approves or blocks no release of the team

  Scenario: A rejection is a finding the team weighs, and blocks only where the team or an approved standard makes it blocking
    Given a Product Team's run of the documentation and permissions checks gives a rejection
    When the team makes its release decision
    Then the rejection is a finding the team weighs in that decision
    And it stops the team's pipeline only where the team adopted the check as blocking or an approved standard requires the check
    And where it blocks, the Product Team raises "pt.declined.blocking-check-failed"
    And the Technical Team blocks nothing
