# id: mgmt:catalog/specification/commitment-matching
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-work-coordinator
# capability: mgmt:capability/commitment-matching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Project management and Responsibilities & TMLUs),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-departure-handover stages 3 to 5),
#          mgmt:catalog/contract/member-departure-handover (guarantee 2), mgmt:catalog/contract/team-work-planning (guarantee 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 3, 5)
# rules: none in a catalog; the domain map's rows named above
# Not covered, because undecided: whether matching comes before or after the plan is approved; what overcommitted means;
# a member who declines. See Open questions in capabilities/commitment-matching.md.
Feature: Commitment matching
  Matching planned work to the commitments the Management Team's members have made.

  Background:
    Given the Management Team's allocation of responsibilities is recorded
    And planned work has been drafted or revised in Project management

  Scenario: Planned work is matched to a member who confirms it
    Given a piece of planned work fits a member's recorded responsibilities
    When the member confirms taking it on
    Then the work is matched to that member in the team's plan
    And no other approval of the match is needed

  Scenario: A match the member has not confirmed does not stand
    Given a match of planned work to a member has been proposed
    When the member has not confirmed taking it on
    Then the work is not matched to that member
    And the proposed match binds no member

  Scenario: A departing member's open commitments are matched only after the new allocation
    Given a departing member's open commitments have been passed to Project management for replanning
    And Responsibility allocation has not yet recorded who takes the departing member's responsibilities
    When the replanned work is to be matched to members' commitments
    Then no open commitment is matched yet

  Scenario: A departing member's open commitments are matched to the members who remain
    Given a departing member's open commitments have been passed to Project management for replanning
    And the departing member's responsibilities have been reallocated
    When the replanned work is matched to members' commitments
    Then each open commitment is matched to a remaining member who confirmed it, or is reported as unmatched

  Scenario: Work no member's commitments cover goes back to Responsibility allocation
    Given a piece of planned work fits no member's recorded responsibilities
    When the work is matched
    Then it is reported as unmatched and goes back to Responsibility allocation
    And no responsibility is allocated by the matching
