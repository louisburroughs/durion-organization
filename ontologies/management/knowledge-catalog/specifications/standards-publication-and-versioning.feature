# id: mgmt:catalog/specification/standards-publication-and-versioning
# status: draft
# steward: TBD
# capability: mgmt:capability/standards-publication-and-versioning
# sources: ontologies/management/domain-models/domain-map.md (Standards; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/context-map.md (Standards to Shared services management; Product Teams
#          and Technical Team rows; section 2), ontologies/management/knowledge-graph/graph.yaml (description, mode reason)
# Not covered, because undecided: whether reporting standards are Management-approved standards; what counts as a new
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

  Scenario: Service standards pass to Shared services management
    Given Standards has approved a standard that shared services must meet
    When the standard is published
    Then Shared services management has the published service standard for the service agreements
