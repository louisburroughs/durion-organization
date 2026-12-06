# id: bss:catalog/specification/complaint-route-signposting
# status: draft
# steward: TBD
# capability: bss:capability/complaint-route-signposting
# Roles named here are candidate roles from the graph; none is agreed.
# Written for mgmt:journey/management-member-complaint, stage 1. The capability is a proposal.
# No scenario covers a complaint about a Management Team member whose responsibilities are in
# Governance, what Business Support must do when the person does not report, whether the coach
# may pass a complaint on at the person's wish, or whether anything is kept of a signposting:
# all are open questions in the capability entry. No scenario states any law.
Feature: Complaint route signposting
  When a conduct or wage concern is raised in coaching, the coach tells the person where such
  complaints are received and leaves the decision to report with the person.

  Scenario: A concern about a Management Team member is pointed to Governance
    Given a colleague raises a conduct or wage concern about a Management Team member in coaching
    When the Self-management coach signposts the complaint route
    Then the colleague is told that such complaints are received in Governance
    And the decision to report stays with the colleague
    And nothing that was said is passed on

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
