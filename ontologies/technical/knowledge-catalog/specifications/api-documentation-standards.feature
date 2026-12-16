# id: tech:catalog/specification/api-documentation-standards
# status: accepted
# version: 1.0.0
# steward: tech:role/api-contract-steward
# capability: tech:capability/api-documentation-standards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode reason, owner),
#          ontologies/technical/domain-models/domain-map.md (API documentation & contract tooling; scope decisions
#          "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical
#          standards?"), ontologies/product-team/domain-models/journey-map.md (Implementing a contract or tool catalog
#          change, stage 4), guidelines/product-ontology/05-contracts-and-tools.md (Established sections; the line
#          "each Product Team runs them in its own pipelines")
# rules: tech:catalog/policy/engineering-principles-delivery (EP-OPS-06)
# Not covered, because undecided: which subdomain owns the meaning of the standards and so where an approved
# revision goes next; how a team's gap report or the unapproved standards cross to and from a Product Team;
# which check rejects documentation that misses the standards (EP-OPS-06 requires the pipeline to reject it); revised versions. See Open questions
# in capabilities/api-documentation-standards.md.
Feature: API documentation standards

  @proposed
  Scenario: A revision approved by the API contract steward is ready to be proposed for standards approval
    Given a revision of the API documentation standards has been drafted with AI help
    When the API contract steward approves it
    Then the revision is ready to be proposed for standards approval
    And the API documentation standards in force are unchanged until Standards approves it

  @proposed
  Scenario: A revision that is not approved goes nowhere
    Given a revision of the API documentation standards has been drafted with AI help
    When the API contract steward declines it, or has not approved it
    Then the revision is not proposed for standards approval
    And the API documentation standards in force are unchanged

  Scenario: Standards that Standards has not approved are advice
    Given API documentation standards, or a revision of them, that Standards has not approved
    When a Product Team updates its API documentation after a contract change
    Then the team is told the standards are advice
    And no team is bound by them

  Scenario: The team documents its own API
    Given a Product Team updates its API documentation after a contract change
    When it documents its API to the API documentation standards
    Then the documentation is the team's own, made in its own pipeline
    And the Technical Team documents no team's API and runs nothing in the team's pipeline or in production
