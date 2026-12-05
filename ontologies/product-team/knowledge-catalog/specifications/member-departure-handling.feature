# id: pt:catalog/specification/member-departure-handling
# status: draft
# steward: TBD
# capability: pt:capability/member-departure-handling
# sources: ontologies/product-team/domain-models/domain-map.md (Membership & hiring; Decisions from review,
#          "Where is a team member's resignation handled?"),
#          ontologies/product-team/domain-models/context-map.md (Management Team, "A team member's resignation,
#          passed on for the employment side"), ontologies/product-team/domain-models/journey-map.md
#          (member-resignation), ontologies/business-support/domain-models/journey-map.md
#          (person-access-lifecycle, stage 5),
#          ontologies/product-team/knowledge-graph/graph.yaml (relations and contributing roles of the capability),
#          mgmt:catalog/contract/offboarding (guarantees 3 to 5)
# rules: mgmt:catalog/invariant/only-management-ends-employment,
#        pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not covered, because undecided: a withdrawn resignation; a departure other than by resignation and how the
# team learns of it; whether the team gives a signal of its own for the removal of access; what a resignation
# passed on holds; what the team is told back; any time limit.
# See Open questions in capabilities/member-departure-handling.md.
Feature: Member departure handling

  Scenario: A member's resignation is received in the team and passed on for the employment side
    Given a Product Team member has told the team that the member is resigning
    When the Membership coordinator receives the resignation
    Then the resignation is passed to Employment & separation for the employment side
    And the TMLU steward is told that the member is leaving, so that the member's responsibilities can be reallocated
    And the Continuity steward is told that the member is leaving, so that the effect on the product's continuity can be assessed

  Scenario: The team does not handle the employment side of a resignation
    Given a Product Team member's resignation has been received in the team
    When the resignation has been passed to Employment & separation
    Then the member's employment is ended by nothing the team does
    And the ending of the employment, final pay and benefits remain to be handled in the Management Team

  Scenario: A team's removal of a member is not passed on as a resignation
    Given the team has removed a member from the team
    And the member has not resigned
    When the removal is offered to be passed to Employment & separation as a resignation
    Then nothing is passed on as a resignation
    And the member remains an employee

  Scenario: The member's access and devices are not removed or recovered by the team's handling of the departure
    Given a Product Team member's resignation has been passed to Employment & separation
    When the team handles its side of the departure
    Then the member's access is removed by nothing Member departure handling does
    And the member's devices are recovered by nothing Member departure handling does
    And the member's TMLU is changed by nothing Member departure handling does
