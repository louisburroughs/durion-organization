# id: mgmt:catalog/specification/commitment-matching
# status: draft
# steward: TBD
# capability: mgmt:capability/commitment-matching
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations),
#          ontologies/management/domain-models/domain-map.md (Team Management, Project management and Responsibilities & TMLUs),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-departure-handover stages 3 to 5),
#          mgmt:catalog/contract/member-departure-handover (guarantee 2), mgmt:catalog/contract/team-work-planning (guarantee 5)
# rules: none in a catalog; the domain map's rows named above
# Not covered, because undecided: what follows for work no member's commitments cover; whether matching comes before or
# after the plan is approved; who approves a match besides the member; what overcommitted means; a member who declines.
# See Open questions in capabilities/commitment-matching.md.
Feature: Commitment matching
  Matching planned work to the commitments the Management Team's members have made.

  Background:
    Given the Management Team's allocation of responsibilities is recorded
    And planned work has been drafted or revised in Project management

  Scenario: Planned work is matched to a member who confirms it
    Given a piece of planned work fits a member's recorded responsibilities
    When the member confirms taking it on and the Management Team work coordinator approves the match
    Then the work is matched to that member in the team's plan

  Scenario: A match the member has not confirmed does not stand
    Given a match of planned work to a member has been proposed
    When the member has not confirmed taking it on
    Then the work is not matched to that member
    And the proposed match binds no member

  Scenario: A departing member's open commitments are matched to the members who remain
    Given a departing member's open commitments have been passed to Project management for replanning
    And the departing member's responsibilities have been reallocated
    When the replanned work is matched to members' commitments
    Then each open commitment is matched to a remaining member who confirmed it, or is reported as unmatched

  Scenario: Work no member's commitments cover is reported, not allocated
    Given a piece of planned work fits no member's recorded responsibilities
    When the work is matched
    Then it is reported to the Management Team work coordinator as unmatched
    And no responsibility is allocated by the matching
