# id: tech:catalog/specification/technical-service-offering
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-disseminator
# capability: tech:capability/technical-service-offering
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (purpose; Packaging & dissemination; scope decision
#          "Production operations"),
#          ontologies/technical/domain-models/context-map.md (rows "service catalog" and "service agreements: research,
#          tools, methods"),
#          ontologies/management/domain-models/context-map.md (Technical Team row with Shared services management),
#          ontologies/management/domain-models/journey-map.md (Agreeing and renewing a shared-service agreement, stage 2),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: what a description holds; where the proposed service levels of a Technical Team
# service are drafted; what follows a decline.
# See Open questions in capabilities/technical-service-offering.md.
Feature: Technical service offering

  Scenario: An approved description passes to the service catalog and the service agreement
    Given a Technical Team service is newly offered, falls due for renewal or has changed
    And the Technology researcher, the Portability method steward and the Sandbox steward have described their part of what is on offer
    When the Innovation disseminator approves the drafted offering description
    Then the technical service offering description passes to Service catalog & service levels
    And it passes to Shared services management, for the check against service standards and the agreement of terms

  @proposed
  Scenario: A drafted description is not passed on until the Innovation disseminator approves it
    Given an offering description has been drafted
    When the Innovation disseminator has not approved it, or declines it
    Then it reaches neither the service catalog nor the service agreement
    And the catalog and the agreement in force stay as they were

  Scenario: No service is offered that would have the Technical Team run something in production
    Given a drafted offering description would have the Technical Team run a tool, a component or a service in production or in a product
    When it is put to the Innovation disseminator
    Then that service is not part of the offering
    And the sandbox scope described is the Technical Team's tools development only

  Scenario: Only what the Technical Team actually offers is described
    Given an item the Technical Team does not offer
    When it is put forward for the offering description
    Then it is not described as on offer

  Scenario: Describing the offering publishes nothing and agrees nothing
    Given an approved technical service offering description
    When it has passed on
    Then no catalog listing is published, no service level is set and no service agreement is agreed by this capability
    And no team is obliged to use the service described
