# id: mgmt:catalog/specification/responsibility-allocation
# status: draft
# steward: TBD
# capability: mgmt:capability/responsibility-allocation
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review:
#          long absence, the Management Team's own deadlocks, the hiring decisions of 5 December 2026),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-departure-handover stages 3 to 5)
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Not covered, because undecided: whether the handover or this capability decides who takes a departing member's
# responsibility; what follows when no member accepts a responsibility; an allocation touching the CEO's or CTO's named
# authority; the return from a long absence; responsibilities during an open complaint.
# See Open questions in capabilities/responsibility-allocation.md.
Feature: Responsibility allocation
  Allocating the Management Team's responsibilities among its members.

  Background:
    Given the responsibilities a departing Management Team member held have been handed over

  Scenario: A departing member's responsibility is reallocated with acceptance and consensus
    Given a member of the Management Team has accepted to take on one of the departing member's responsibilities
    And the team has reached consensus on the reallocation
    When the Management Team responsibilities steward records the reallocation
    Then the allocation of responsibilities shows that member holding the responsibility
    And the allocation of responsibilities is available to Project management for commitment matching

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

  Scenario: The allocation stays inside the team's own work
    Given a reallocation has been recorded
    Then no leave is administered by the allocation
    And no membership need is stated and no vacancy is opened by the allocation
    And no work is planned by the allocation
