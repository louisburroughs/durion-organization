# id: mgmt:catalog/specification/responsibility-allocation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/responsibility-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review:
#          long absence, the Management Team's own deadlocks, the hiring decisions of 5 December 2026),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-departure-handover stages 3 to 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5, 6, 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-069)
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Not covered, because undecided: an allocation touching the CEO's or CTO's named authority; the return from a long absence.
# See Open questions in capabilities/responsibility-allocation.md.
Feature: Responsibility allocation
  Allocating the Management Team's responsibilities among its members.

  Scenario: A departing member's responsibility is reallocated with acceptance and consensus
    Given the responsibilities a departing Management Team member held have been listed by the handover
    And a member of the Management Team has accepted to take on one of the departing member's responsibilities
    And the team has reached consensus on the reallocation
    When the Management Team responsibilities steward records the reallocation
    Then the allocation of responsibilities shows that member holding the responsibility
    And the allocation of responsibilities is available to Project management for commitment matching

  Scenario: Who takes a departing member's responsibility is decided here, not by the handover
    Given the responsibilities a departing Management Team member held have been listed by the handover
    When the handover would record who takes a responsibility without the team's consensus on the allocation
    Then no reallocation is recorded
    And the responsibility stays with this capability for the team's consensus

  @proposed
  Scenario: A proposed allocation is not an allocation
    Given a balanced allocation has been proposed with AI help
    When no member has accepted it or the team has not reached consensus on it
    Then the allocation of responsibilities is unchanged
    And the proposal binds no member

  Scenario: The team does not settle an allocation by vote
    Given the team has not reached consensus on who takes a responsibility
    When a vote or a tie-breaker is proposed to settle it
    Then no reallocation is recorded
    And the matter stays with the team's consensus decision, and a deadlock follows the Management Team's own route

  Scenario: A responsibility reallocation has not closed goes to Membership & hiring
    Given a gap or unmatched work has come back for allocation
    And no member accepts the responsibility after the team has tried to reallocate it
    When the allocation ends
    Then the responsibility is passed to Membership & hiring as a gap that names no person
    And no membership need is stated and no vacancy is opened by the allocation

  Scenario: During an open complaint the team plans cover from a notice without complaint content
    Given Employment & separation has told the team that a member's responsibilities need cover for a time
    When cover for the member's responsibilities is allocated
    Then cover is allocated to members who accept it, with the team's consensus, as for any allocation
    And the allocation holds no content of any complaint

  Scenario: Responsibility allocation is only considered when the need is stated
    Given the Management Team is identifying a membership need at stage 1 of its member hiring
    When the team considers how a new member's responsibilities would be allocated
    Then the consideration informs the need
    And no responsibility is allocated or recorded
    And no member's acceptance is sought and nothing is handed on

  Scenario: The allocation stays inside the team's own work
    Given a reallocation has been recorded
    Then no leave is administered by the allocation
    And no membership need is stated and no vacancy is opened by the allocation
    And no work is planned by the allocation
