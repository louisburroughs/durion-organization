# id: mgmt:catalog/specification/responsibility-deputy-cover
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/responsibility-deputy-cover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations; a proposal),
#          ontologies/management/domain-models/journey-map.md (long-absence stage 3; mgmt-member-long-absence-cover stage 2;
#          mgmt-sudden-unavailability-cover stage 1 and outcome; mgmt-responsibility-coverage-cycle stage 3 and outcome),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: long absence; break-glass access)
# rules: none of its own; the decisions "Where does a team member's long absence sit?" and "Who holds emergency (break-glass)
#        access to critical accounts held by one person or one team?"
# Not covered, because undecided: when cover is stale; a member who does not agree to deputise, or nobody able to; a deputy
# who is unavailable too; whether in a long absence the deputy holds the responsibility for the whole absence or only until
# the team reallocates by consensus; what makes an absence long and how the team learns of it; the hand-back on return.
# See Open questions in capabilities/responsibility-deputy-cover.md.
Feature: Responsibility deputy cover
  Naming, for each responsibility a Management Team member holds, who steps in when that member
  is suddenly unavailable, and keeping that cover current.

  Background:
    Given an allocation of responsibilities among the Management Team's members exists

  Scenario: A responsibility with no deputy is reported
    Given a responsibility a Management Team member holds has no named deputy
    When the Management Team responsibilities steward has the deputy cover checked
    Then that responsibility is reported as having no deputy

  Scenario: A deputy is named only with that member's agreement
    Given a member is proposed as deputy for a responsibility another member holds
    And the proposed member has not agreed to deputise
    When the deputy is to be recorded
    Then no deputy is recorded for that responsibility
    And the responsibility stays reported as having no deputy

  Scenario: The named deputies step in when a member is suddenly unavailable
    Given a Management Team member is unavailable without notice
    And each responsibility that member holds has a named deputy
    When the Management Team responsibilities steward records that the deputies have stepped in
    Then each named deputy holds the responsibility until the absence is understood
    And the Management Team work coordinator is told which responsibilities are held by a deputy, for the replanning of the member's work
    And no responsibility is reallocated by the deputy cover

  Scenario: In a long absence the team has its deputies to plan from, and the leave stays in Payroll & benefits
    Given a Management Team member is, or is going to be, absent for a long period
    When the team plans cover for the absent member's responsibilities
    Then for each responsibility the absent member holds, the named deputy or the lack of one is given to the Management Team responsibilities steward
    And the leave is not administered by the deputy cover
    And the reason for the absence is not held by the deputy cover

  Scenario: Deputy cover grants no access
    Given a named deputy has stepped in for a responsibility
    And the responsibility needs a critical account only the unavailable member holds
    When the deputy needs that account
    Then no access is granted by the deputy cover
    And emergency access to the account is a matter for Workplace technology & support
