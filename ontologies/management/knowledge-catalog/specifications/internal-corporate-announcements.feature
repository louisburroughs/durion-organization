# id: mgmt:catalog/specification/internal-corporate-announcements
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/internal-corporate-announcements
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (capability description and mode reason; candidate),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/role-and-pay-framework-publication, stage 6),
#          mgmt:catalog/contract/role-and-pay-frameworks (Outputs), mgmt:catalog/contract/team-decision-recording
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: whether the announcement is part of the publication of the frameworks or
# follows it; a declined draft; a decision not reached by the team's consensus; an announcement that names a
# person or carries matter not meant for every team; correction or withdrawal; how all teams are reached.
# See Open questions in capabilities/internal-corporate-announcements.md.
Feature: Internal corporate announcements

  @proposed
  Scenario: All teams are told of a corporate decision
    Given a corporate decision has been recorded
    And an announcement of it has been drafted from the recorded decision
    When the Brand and communications steward approves the announcement
    Then the announcement is communicated to all teams

  @proposed
  Scenario: A drafted announcement is not communicated until it is approved
    Given an announcement has been drafted
    And the Brand and communications steward has not approved it
    When the announcement is asked to be communicated
    Then no team receives it

  @proposed
  Scenario: An announcement of a decision says what the recorded decision says
    Given a corporate decision has been recorded
    When an announcement of the decision is communicated to all teams
    Then the announcement says what the recorded decision says
    And the recorded decision is unchanged

  Scenario: All teams are told that the role and pay frameworks are published
    Given the Management Team has agreed the role and pay frameworks
    And the published roles and their base pay rates are on the company intranet
    When the approved announcement of the publication is communicated
    Then all teams are told that the role and pay frameworks are published on the company intranet
    And the announcement states no pay of a named person
