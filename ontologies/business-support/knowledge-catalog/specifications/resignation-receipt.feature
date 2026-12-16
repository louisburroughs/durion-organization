# id: bss:catalog/specification/resignation-receipt
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/resignation-receipt
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Membership & hiring; Decisions from review,
#          "Where is a team member's resignation handled?"),
#          ontologies/business-support/domain-models/context-map.md (Management Team, "A team member's resignation,
#          passed on for the employment side"), ontologies/business-support/domain-models/journey-map.md
#          (Handling a member's resignation), ontologies/management/domain-models/journey-map.md
#          (Closing out a resignation or retirement, stages 1 and 2),
#          ontologies/business-support/knowledge-graph/graph.yaml (mode, relations and contributing role of the capability)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: a withdrawn resignation; a retirement; what a resignation passed on holds;
# any time limit for passing it on; what "in confidence" covers and when the rest of the team is told;
# a resignation by the member who holds the receiving role; what the team is told afterwards.
# See Open questions in capabilities/resignation-receipt.md.
Feature: Resignation receipt

  Scenario: A member's resignation is received in the team and passed on for the employment side
    Given a Business Support Team member has told the team that the member is resigning
    When the Business Support membership coordinator receives the resignation
    Then the resignation is passed to Employment & separation for the employment side

  Scenario: The team does not handle the employment side of a resignation
    Given a Business Support Team member's resignation has been received in the team
    When the resignation has been passed to Employment & separation
    Then the member's employment is ended by nothing the team does
    And the ending of the employment, final pay and benefits remain to be handled in the Management Team

  Scenario: A resignation starts in the member's own team
    Given a person who is not a member of the Business Support Team is resigning
    When the resignation is offered to the Business Support Team
    Then the Business Support Team passes nothing to Employment & separation
    And the resignation is taken to the person's own team

  @proposed
  Scenario: A resignation is received by a person
    Given a Business Support Team member has told the team that the member is resigning
    When the resignation is received and passed on
    Then a person holding the Business Support membership coordinator role has received it
    And no AI agent has received it or passed it on

  Scenario: The departing member's responsibilities are left to be reallocated in the team
    Given a Business Support Team member's resignation has been received in the team
    When the resignation has been passed to Employment & separation
    Then the reallocation of the member's responsibilities remains to be done in Responsibilities & TMLUs
    And the Business Support TMLU record keeper can track it
