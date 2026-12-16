# id: tech:catalog/specification/openapi-specification-generation
# status: accepted
# version: 1.0.0
# steward: tech:role/api-contract-steward
# capability: tech:capability/openapi-specification-generation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; purpose; scope decisions),
#          ontologies/technical/domain-models/context-map.md ("OpenAPI.yaml, permissions.yaml"; "API documentation
#          standards"; external party "Specification bodies OpenAPI · MCP · OKF"), ontologies/technical/domain-models/journey-map.md
#          (Setting up OpenAPI generation for a product, stages 2 and 3), ontologies/product-team/domain-models/journey-map.md
#          (Building the ontology of an existing product, stage 19), guidelines/product-ontology/05-contracts-and-tools.md
#          (Established parts), graph mode and mode reason (candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what generation does when an operation's documentation is incomplete; generation
# for other technologies; the OpenAPI specification version.
# See Open questions in capabilities/openapi-specification-generation.md. The route to a Product Team is settled:
# only the row "pipeline tooling, CI checks and release practice" to DevOps (open register 2, Q-126, extending
# tech2-032; contract guarantee 6; scenario added by the third open register, tech3-012).
Feature: OpenAPI specification generation

  Scenario: The generation tooling is released only after it is tested in a tools-development sandbox
    Given the API contract steward has revised the OpenAPI generation tooling
    And it has been developed and tested in a tools-development sandbox
    When the OpenAPI generation tooling is released
    Then the release says what it generates from and what the OpenAPI document holds
    And the release is available to MCP tool generation as the description of its input

  Scenario: A Product Team generates its OpenAPI document in its own pipeline
    Given a Product Team has taken the OpenAPI generation tooling into its own pipeline
    And the product's API source carries its documentation annotations
    When the team runs the generation
    Then the team has the product's OpenAPI document generated from its API source
    And the Technical Team runs no pipeline and nothing in production

  Scenario: Generation adds nothing the API source does not declare
    Given a Product Team runs the OpenAPI generation tooling on its API source
    When the OpenAPI document is generated
    Then it describes only what the API source and its annotations declare
    And the human-readable and machine-readable descriptions come from the same implementation metadata
    And nothing in the team's API source or contracts is changed by the generation

  @proposed
  Scenario: The same API source gives the same OpenAPI document
    Given a release of the OpenAPI generation tooling
    And an API source that has not changed
    When the generation is run on it again
    Then the OpenAPI document is the same

  Scenario: The Technical Team does not run generation for a team or approve its documentation
    Given a Product Team asks the Technical Team to run the generation for it, or to approve its API documentation
    When the request is considered
    Then the Technical Team runs nothing in the team's pipeline and approves or blocks nothing
    And the team remains accountable for its own API documentation

  Scenario: A release reaches a Product Team only through its DevOps on the pipeline tooling row
    Given the API contract steward has released the OpenAPI generation tooling
    When the release is made available to Product Teams
    Then it reaches each Product Team's DevOps only on the row "pipeline tooling, CI checks and release practice" from CI/CD practices & pipeline tooling
    And no release goes from API documentation & contract tooling straight to a Product Team
    And the OpenAPI document the team generates stays with the team

  # Added by the fourth open register, tech4-056 (R-45): contract guarantee 7.
  Scenario: Adopters named in the register are warned of a faulty release of the generation tooling
    Given a released version of the OpenAPI generation tooling is found to be faulty
    And the one register of recommendations and adoptions names the teams that adopted it
    When the API contract steward issues the fault warning
    Then each adopting team's DevOps receives a warning saying what is affected and what the team can do
    And the team's DevOps decides whether to roll back or keep the version
    And the Technical Team repairs nothing in any team's pipeline and requires no team to move

  # Added by the fifth open register, tech5-064 and X20: contract guarantee 8.
  Scenario: A security-relevant fault is referred once to Vulnerability tracking
    Given a fault is confirmed in a released version of the OpenAPI generation tooling
    And the fault exposes or could expose data or secrets, or matches a published vulnerability
    When the API contract steward issues the fault warning
    Then the finding is referred once to Business Support's Vulnerability tracking, with no personal data
    And the warning to the adopting teams' DevOps is not held back for the referral
    And Security operations & incident response decides whether it is a security incident and tells the teams concerned
