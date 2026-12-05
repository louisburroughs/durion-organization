# id: tech:catalog/specification/team-work-planning
# status: draft
# steward: TBD
# capability: tech:capability/team-work-planning
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management; Decisions
#          from review on a mandatory cross-team change), ontologies/technical/knowledge-graph/graph.yaml
#          (description, mode reason and relations of the capability; the Work coordinator's edge to
#          Staffing needs planning), ontologies/technical/domain-models/journey-map.md
#          (membership-adjustment-after-transfer stages 3 and 5; team-work-planning-cycle;
#          mandatory-change-work-planning)
# rules: none in the Technical Team's catalog; consensus follows mgmt:catalog/capability/common-consensus-decision-making
# Not specified because undecided: how a plan or a change to it becomes the team's plan (consensus or not);
# what follows when method or tooling work cannot be ready in time for the fixed date; where mentor
# capacity is replanned; what a planning period is.
# See Open questions in capabilities/team-work-planning.md.
Feature: Team work planning
  Planning the Technical Team's own work across its experiments, methods and tooling.

  Scenario: The team's own work is planned from its priorities
    Given priorities have been gathered from the Technical Team's domains
    When the team's work is planned
    Then the work plan covers the team's own work across its experiments, methods and tooling
    And the planned work is available for matching to members' commitments

  Scenario: The work is replanned when a member leaves the team's membership
    Given a member selected by another team is leaving the Technical Team's membership
    And the member's responsibilities have been reallocated
    When the Work coordinator replans the team's work
    Then the work plan no longer counts on the member who is leaving
    And the workload view from the planned work is available to the Membership coordinator for staffing needs planning

  Scenario: Method and tooling work for a mandatory cross-team change is planned in time for its fixed date
    Given Shared services management has declared a cross-team change mandatory and stated its fixed date
    When the team's work is planned
    Then the work plan holds the method work and the tooling work the Technical Team supplies for the change
    And that work is planned to be ready in time for the fixed date

  Scenario: The team plans no work to run or track a mandatory cross-team change
    Given Shared services management has declared a cross-team change mandatory
    When work to run the change in a team, or to track it, is put forward for the work plan
    Then that work is not planned in the Technical Team
    And the work plan holds only the method and tooling the team supplies

  Scenario: What an AI agent drafts is not the team's work plan
    Given an AI agent has drafted a work plan and checked it against the fixed dates
    When no person holding the Work coordinator role has taken the draft up
    Then the team's work plan is unchanged
