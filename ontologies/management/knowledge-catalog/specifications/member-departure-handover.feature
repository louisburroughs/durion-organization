# id: mgmt:catalog/specification/member-departure-handover
# status: draft
# steward: TBD
# capability: mgmt:capability/member-departure-handover
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review:
#          resignation, long absence, break-glass access, the split of accounts and access of 4 December 2026, the hiring
#          decisions of 5 December 2026),
#          ontologies/management/domain-models/journey-map.md (voluntary-separation stage 3; mgmt-member-departure-handover
#          stages 3 to 7; mgmt-member-long-absence-cover stage 2),
#          ontologies/business-support/domain-models/journey-map.md (person-access-lifecycle stage 6)
# rules: mgmt:catalog/invariant/only-management-ends-employment; the decisions named above (no catalog policy states them yet)
# Not covered, because undecided: whether the handover or Responsibility allocation decides who takes a responsibility (the
# scenarios name nobody who decides); what the handover does about access or a shared secret only the member holds; whether
# the handover comes before or after access is removed; a member who cannot hand over in person; what makes an absence long;
# the return from a long absence; how the team learns of a departure other than a resignation.
# See Open questions in capabilities/member-departure-handover.md.
Feature: Member departure handover
  Reallocating a departing or long-absent Management Team member's responsibilities, planning cover
  for a long absence, and handing over the knowledge and open commitments that go with them.

  Background:
    Given an allocation of responsibilities among the Management Team's members exists

  Scenario: Every responsibility of a departing member is accounted for
    Given a Management Team member is leaving
    When the Management Team responsibilities steward has the member's responsibilities handed over
    Then each responsibility the member held is held by another member of the team or is reported as a gap
    And no responsibility the member held is left without one or the other

  Scenario: Open commitments pass to Project management for replanning
    Given a Management Team member who is leaving holds open commitments
    When the member's responsibilities are handed over
    Then the open commitments are passed to the Management Team work coordinator in Project management
    And the handover itself replans no work

  Scenario: A gap that needs a new member decides nothing
    Given a responsibility of a departing member is reported as a gap that needs a new member
    When the handover ends
    Then the gap is passed to the Management Team membership steward in Membership & hiring
    And no membership need is stated by the handover
    And no vacancy is opened by the handover

  Scenario: Cover is planned for a long absence and the leave stays in Payroll & benefits
    Given a Management Team member is absent for a long period
    When cover is planned for the absent member's responsibilities
    Then each responsibility the member holds has cover planned or is reported as uncovered
    And the leave itself is administered in Payroll & benefits, not by the handover

  Scenario: The handover touches neither the employment nor access
    Given a Management Team member is leaving
    When the member's responsibilities, knowledge and open commitments are handed over
    Then nothing of the member's employment is ended, settled or changed by the handover
    And no account is closed and no access is granted or revoked by the handover
