# id: bss:catalog/specification/member-departure-handover
# status: draft
# steward: TBD
# capability: bss:capability/member-departure-handover
# rules: mgmt:catalog/invariant/only-management-ends-employment, bss:catalog/policy/access-follows-access-policy
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Responsibilities & TMLUs";
#          Decisions from review, "Where is a team member's resignation handled?", "Where does a team member's
#          long absence sit?", "Where does granting a new employee's access to company systems sit");
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability);
#          ontologies/business-support/domain-models/journey-map.md ("Handling a member's resignation", stages 3 to 5;
#          "Covering a member's long absence", stages 1 and 2; "Granting, changing and removing a person's access", stage 6)
# Not specified because undecided: what the team hands over at the "handover of shared secrets"; how the team
#          learns of a departure it did not start or of a long absence; the order with access revocation; a
#          responsibility no remaining member takes; a member who cannot take part in the handover; the return
#          from a long absence. See Open questions in capabilities/member-departure-handover.md.
Feature: Member departure handover
  Reallocating a departing or long-absent member's responsibilities and commitments among the remaining
  members, planning cover for a long absence and handing over the work in progress.

  Scenario: A departing member's responsibilities and commitments are taken by remaining members
    Given a member of the Business Support Team is leaving the team
    When the remaining members agree who takes each of the member's responsibilities and commitments
    Then each responsibility and commitment is carried by a remaining member who agreed to take it
    And the member's work in progress is handed over to the members who take it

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
