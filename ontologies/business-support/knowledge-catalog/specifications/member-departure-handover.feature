# id: bss:catalog/specification/member-departure-handover
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/member-departure-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/invariant/only-management-ends-employment, bss:catalog/policy/access-follows-access-policy
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Responsibilities & TMLUs";
#          Decisions from review, "Where is a team member's resignation handled?", "Where does a team member's
#          long absence sit?", "Where does granting a new employee's access to company systems sit");
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability);
#          ontologies/business-support/domain-models/journey-map.md ("Handling a member's resignation", stages 3 to 5;
#          "Covering a member's long absence", stages 1 and 2; "Granting, changing and removing a person's access", stage 6);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
# Decided 7 December 2026 (steward survey, Data Management & Security 8; conflict 2, 9 December 2026): the team's handover is planned first, then
#          access revocation when the departure takes effect; the team reallocates a departing member's responsibilities by consensus and records
#          membership changes in Membership & hiring.
# Settled, no scenario yet (contract guarantees 11 to 13; steward survey, Team Management 9, Data Management &
#          Security 9 and Conflict 2; open register 2, CONFIRMATIONS point 16): a responsibility no present member
#          takes goes to the team's consensus between a staffing need and outside help, after its budget check; the
#          handover names sole-held access and shared secrets and a second holder is found before removal; a handover
#          without the member continues from preserved records and break-glass custody.
# Not specified because undecided: how the team learns of a departure it did not start or of a long absence; the
#          return from a long absence. See Open questions in capabilities/member-departure-handover.md.
Feature: Member departure handover
  Reallocating a departing or long-absent member's responsibilities and commitments among the remaining
  members, planning cover for a long absence and handing over the work in progress.

  Scenario: A departing member's responsibilities and commitments are taken by remaining members
    Given a member of the Business Support Team is leaving the team
    When the remaining members agree who takes each of the member's responsibilities and commitments
    And the team agrees the reallocation by consensus
    Then each responsibility and commitment is carried by a remaining member who agreed to take it
    And the member's work in progress is handed over to the members who take it

  # Steward survey, Data Management & Security 8 (7 December 2026).
  Scenario: A departing member's responsibilities are reallocated by the team's consensus
    Given a member of the Business Support Team is leaving the team
    And a remaining member has agreed to take one of the member's responsibilities
    When the team has not agreed the reallocation by consensus
    Then the responsibility is not recorded as reallocated
    And it is shown as open

  # Steward survey, Data Management & Security 8 (7 December 2026).
  Scenario: The handover is planned first and revocation does not wait for it
    Given a member of the Business Support Team is leaving or moving to another team
    When the member's responsibilities, commitments and work in progress are handed over
    Then the handover is planned to finish before the departure takes effect
    And the member's access is revoked in Identity & access management when the departure takes effect
    And a handover not finished by then continues from preserved records and break-glass custody
    And the membership change is recorded in Membership & hiring, not by the handover

  @proposed
  Scenario: Nothing is reallocated until a remaining member has agreed to take it
    Given a member of the Business Support Team is leaving the team
    And the member's open work and commitments have been listed with the help of AI
    When no remaining member has agreed to take a responsibility on the list
    Then that responsibility is not recorded as reallocated
    And the list reallocates nothing

  Scenario: Cover is planned in the team for a member's long absence
    Given a member of the Business Support Team has started a long absence
    When the remaining members agree who covers the member's responsibilities for the absence
    Then the member's responsibilities are covered by remaining members for the absence
    And the leave itself is administered in Payroll & benefits, in the Management Team

  Scenario: The handover does not end the employment or change the member's access
    Given a member of the Business Support Team is leaving the team
    When the member's responsibilities, commitments and work in progress are handed over
    Then the employment side of the departure is handled in Employment & separation, in the Management Team
    And the member's access is removed in Identity & access management, under the access policy
