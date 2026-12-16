# id: tech:catalog/specification/permissions-file-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/api-contract-steward
# capability: tech:capability/permissions-file-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; MCP tool generation;
#          purpose; scope decisions), ontologies/technical/domain-models/context-map.md ("OpenAPI.yaml, permissions.yaml"),
#          ontologies/technical/domain-models/journey-map.md (Setting up OpenAPI generation for a product; Setting up the
#          MCP catalog refresh in a team's pipeline), ontologies/product-team/domain-models/journey-map.md (Building the
#          ontology of an existing product, stage 19; Exposing a capability as an AI agent tool, stage 3),
#          guidelines/product-ontology/05-contracts-and-tools.md (Established parts), graph description, mode and
#          mode reason (candidate), graph mode of pt:capability/permissions-catalog-maintenance (candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/engineering-principles-security
# Not covered, because undecided: the format of permissions.yaml the MCP generators expect; what a proposed entry
# holds; which capability's check rejects an out-of-step file (EP-SEC-06 requires the pipeline to fail on one).
# See Open questions in capabilities/permissions-file-tooling.md. The route to a Product Team is settled: only the
# row "pipeline tooling, CI checks and release practice" to DevOps (open register 2, Q-126, extending tech2-032;
# contract guarantee 6; scenario added by the third open register, tech3-012).
Feature: Permissions file tooling

  Scenario: The permissions file tooling is released only after it is tested in a tools-development sandbox
    Given the API contract steward has revised the permissions file tooling
    And it has been developed and tested in a tools-development sandbox
    When the permissions file tooling is released
    Then the release says what it checks
    And the release is available to MCP tool generation as the description of its input

  Scenario: A Product Team finds where its permissions file and its OpenAPI document are out of step
    Given a Product Team has its OpenAPI document and its permissions file
    When the team checks the permissions file in its own pipeline
    Then the team has the permissions file findings: each operation with no permission entry and each entry for no operation
    And nothing in the permissions file or the OpenAPI document is changed by the check
    And the Technical Team runs no pipeline and nothing in production

  Scenario: Entries proposed for new operations wait for the team's own approval
    Given the OpenAPI document holds an operation with no entry in the permissions file
    When the tooling proposes an entry for that operation
    Then the proposed entry is given to the Contract and tool curator
    And no permission is recorded until the team approves it in its own permissions catalog maintenance

  Scenario: The tooling decides no permission
    Given a Product Team asks the Technical Team which permission an operation should require, or to approve its permissions file
    When the request is considered
    Then the Technical Team decides no permission and approves or blocks nothing
    And the team remains accountable for its own permissions file

  @proposed
  Scenario: The same files give the same findings
    Given a release of the permissions file tooling
    And a permissions file and an OpenAPI document that have not changed
    When the check is run on them again
    Then the permissions file findings are the same

  Scenario: A release reaches a Product Team only through its DevOps on the pipeline tooling row
    Given the API contract steward has released the permissions file tooling
    When the release is made available to Product Teams
    Then it reaches each Product Team's DevOps only on the row "pipeline tooling, CI checks and release practice" from CI/CD practices & pipeline tooling
    And no release goes from API documentation & contract tooling straight to a Product Team
    And the permissions file findings stay with the team
