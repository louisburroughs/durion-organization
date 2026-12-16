# id: tech:catalog/specification/team-work-planning
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/team-work-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management; Decisions
#          from review on a mandatory cross-team change), ontologies/technical/knowledge-graph/graph.yaml
#          (description, mode reason and relations of the capability; the Work coordinator's edge to
#          Staffing needs planning), ontologies/technical/domain-models/journey-map.md
#          (membership-adjustment-after-transfer stages 3 and 5; team-work-planning-cycle;
#          mandatory-change-work-planning),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1, 5, 6 and 14;
#          Experimentation & Innovation 12)
# rules: tech:catalog/policy/scouted-work-share-of-planned-research; consensus follows mgmt:catalog/capability/common-consensus-decision-making
# Open register 9 December 2026 (tech-065): a replanning within the cycle needs the agreement of the members
# whose commitments change, not whole-team consensus (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md).
# Not specified because undecided: what a planning period is.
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
    Given the Management Team has declared a cross-team change mandatory, in Shared services management, and stated its fixed date
    When the team's work is planned
    Then the work plan holds the method work and the tooling work the Technical Team supplies for the change
    And that work is planned to be ready in time for the fixed date

  Scenario: The team plans no work to run or track a mandatory cross-team change
    Given the Management Team has declared a cross-team change mandatory, in Shared services management
    When work to run the change in a team, or to track it, is put forward for the work plan
    Then that work is not planned in the Technical Team
    And the work plan holds only the method and tooling the team supplies

  Scenario: What an AI agent drafts is not the team's work plan
    Given an AI agent has drafted a work plan and checked it against the fixed dates
    When no person holding the Work coordinator role has taken the draft up
    Then the team's work plan is unchanged

  Scenario: The cycle's plan needs the team's consensus
    Given the Work coordinator has taken up a plan for the team's planning cycle
    When the team has not agreed the plan by consensus
    Then the plan is not the team's plan for the cycle

  Scenario: A replanning within the cycle needs the agreement of the members whose commitments change
    Given the team's plan for the cycle has been agreed by consensus
    And a replanning within the cycle changes the commitments of some members
    When those members have agreed the change through Responsibility allocation
    Then the replanned work stands
    And no consensus of the whole team is needed for it

  Scenario: A dispute over a replanning goes to the whole team's consensus
    Given a replanning within the cycle is disputed
    When the dispute is raised
    Then the dispute goes to the whole team's consensus
    And the plan is unchanged until the team has agreed

  Scenario: Replanning after a member leaves waits for the reallocation
    Given a member is leaving the Technical Team's membership
    And the member's responsibilities have not been reallocated
    When the team's work is to be replanned
    Then the work is not replanned yet
    And the reallocation is done first in Responsibility allocation

  Scenario: Priorities agreed in a clash feed the plan directly
    Given the affected members have agreed priorities where two domains' work clashed
    When the team's work is planned
    Then the agreed priorities are taken into the plan
    And no further consensus decision of the whole team is needed for them

  Scenario: Something the plan counts on cannot be met in time
    Given something the team's plan counts on cannot be met in time
    When the team replans its work
    And a gap remains after replanning
    Then the remaining gap is reported to Team risk reporting

  Scenario: Method or tooling for a mandatory change cannot be ready in time
    Given the Management Team has declared a cross-team change mandatory, in Shared services management, and stated its fixed date
    And the method or tooling work the Technical Team supplies cannot be ready in time
    When this is found
    Then the subdomain that supplies the late work is told at once: CI/CD practices & pipeline tooling for tooling, Technology portability & migration methods for a method
    And the notice goes from there to Shared services management at once
    And what gives way is decided in Shared services management (Management Team)
    And the Technical Team does not decide it

  Scenario: Unmatched work is replanned, then goes to the team and to Staffing needs planning
    Given Commitment matching has returned planned work that no member's commitment covers
    When the team's work is replanned
    And the replanning does not cover that work
    Then the work is taken to the team
    And if the team does not cover it, it goes to Staffing needs planning

  Scenario: The plan keeps the share reserved for scouted work
    Given the agreed research agenda reserves a share of capacity for scouted work
    When the team's work plan is recorded
    Then that share stays in the plan for the researcher to use alone

  Scenario: The previous research agenda stands when consensus on a new one fails
    Given the team has not reached consensus on a new research agenda
    When the team's work is planned
    Then the plan goes on from the previous agenda
    And the new agenda goes to Business Support's consensus facilitation, then to the Management Team, whose decision binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03)
