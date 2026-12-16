# id: mgmt:catalog/specification/standards-publication-and-versioning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/standards-publication-and-versioning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Standards; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/context-map.md (Standards to Shared services management; Product Teams
#          and Technical Team rows; section 2), ontologies/management/knowledge-graph/graph.yaml (description, mode reason)
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
# Not covered, because undecided: who decides that a reporting standard is company-wide; what counts as a new
# version; time for teams to move to a revised standard; publishing granted exceptions.
# See Open questions in capabilities/standards-publication-and-versioning.md.
Feature: Standards publication and versioning

  Scenario: An approved standard is published to every team that works within it
    Given Standards has approved a standard
    When the standard is published
    Then it is available in one stable, versioned form to the Product Teams, the Technical Team and shared services

  Scenario: A proposal that is not approved is not published as a standard
    Given a standard has been proposed and Standards has not approved it
    When its publication is asked for
    Then it is not published as a standard
    And it binds no team

  Scenario: An approved change is published as a new version
    Given Standards has approved a change to a published standard
    When the change is published
    Then the standard is available as a new version

  Scenario: An approved retirement is published
    Given Standards has approved the retirement of a published standard
    When the retirement is published
    Then the standard is shown as retired, with any successor the retirement names

  Scenario: A reporting standard teams adopt by choice is not published as a standard
    Given Business Support publishes a reporting standard as a shared definition teams adopt by choice
    When its publication as an approved standard is asked for
    Then it is not published as a standard
    And it binds no team

  Scenario: A reporting standard needed for company-wide reporting is published once approved
    Given a reporting standard is needed for company-wide reporting
    And Standards has approved it
    When the standard is published
    Then it is available in one stable, versioned form and binds teams

  Scenario: A returned proposal is returned with its reason
    Given Standards does not approve a proposed standard
    When the proposal is returned
    Then nothing is published as a standard
    And the Technical Team's advice for the proposal is marked "returned" with the reason

  Scenario: Service standards pass to Shared services management
    Given Standards has approved a standard that shared services must meet
    When the standard is published
    Then Shared services management has the published service standard for the service agreements
