# id: bss:catalog/specification/complaint-route-signposting
# status: accepted
# version: 1.0.0
# steward: bss:role/self-management-coach
# capability: bss:capability/complaint-route-signposting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/management-member-complaint, stage 1. The capability is a proposal.
# A complaint about someone working in Governance and a report about a C-level executive follow
# the Management steward survey, Human Resources 5 and Team Management 8 (as amended).
# No scenario covers what Business Support must do when the person does not report, whether the coach
# may pass a complaint on at the person's wish, or whether anything is kept of a signposting:
# all are open questions in the capability entry. No scenario states any law.
Feature: Complaint route signposting
  When a conduct or wage concern is raised in coaching, the coach tells the person where such
  complaints are received and leaves the decision to report with the person.

  Scenario: A concern about a Management Team member is pointed to Governance
    Given a colleague raises a conduct or wage concern in coaching about a Management Team member who does not work in Governance and is not a C-level executive
    When the Self-management coach signposts the complaint route
    Then the colleague is told that such complaints are received in Governance
    And the decision to report stays with the colleague
    And nothing that was said is passed on

  Scenario: A concern about someone working in Governance is pointed to Employment & separation
    Given a colleague raises a conduct or wage concern in coaching about a Management Team member who works in Governance
    When the Self-management coach signposts the complaint route
    Then the colleague is told that it is a report about Governance, received at complaint intake in Employment & separation
    And the decision to report stays with the colleague

  Scenario: A concern about a C-level executive is pointed to the board of directors
    Given a colleague raises a conduct or wage concern in coaching about a C-level executive
    When the Self-management coach signposts the complaint route
    Then the colleague is told that such reports are received by the board of directors
    And the decision to report stays with the colleague

  Scenario: Any other conduct or wage concern is pointed to Human Resources
    Given a colleague raises a conduct or wage concern in coaching that is not about a Management Team member
    When the Self-management coach signposts the complaint route
    Then the colleague is told that such complaints are received in Human Resources
    And the decision to report stays with the colleague

  Scenario: The coach does not take the complaint
    Given a colleague has raised a conduct or wage concern in coaching
    When the colleague asks the Self-management coach to receive, investigate or decide the complaint
    Then the coach declines
    And the colleague is told where such complaints are received

  Scenario: Nobody outside the engagement learns of the concern
    Given a conduct or wage concern was raised in coaching and the complaint route was signposted
    When somebody outside the engagement asks what was said or whether a concern was raised
    Then nothing that was said is passed on
    And it is not passed on whether a concern was raised
