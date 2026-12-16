# id: mgmt:catalog/specification/team-work-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-work-coordinator
# capability: mgmt:capability/team-work-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (as the Management domain map extends consensus to this team)
# sources: ontologies/management/domain-models/domain-map.md (Team Management: "Project management", "Responsibilities & TMLUs";
#          Decisions from review: "How are the Management Team's own deadlocks resolved?"; 5 December 2026, the outcome of an
#          escalated hiring decision is direction); ontologies/management/domain-models/journey-map.md ("Resolving a deadlock in
#          the Management Team", stages 5 and 6; "Planning and tracking the Management Team's own work");
#          ontologies/management/knowledge-graph/graph.yaml (the capability and its mode reason);
#          mgmt:catalog/contract/own-deadlock-handling (guarantee 6);
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2, 3, 11);
#          Management domain map, Decisions from review, 7 December 2026 (what a CEO's or CTO's answer after the team's own
#          deadlock does, by subject; B1, The Board, round 5c, 15 December 2026)
# Not specified because undecided: an outcome whose subject the record does not show; how work in another domain is planned; the
#          planning period. See Open questions in capabilities/team-work-planning.md.
Feature: Team work planning
  Planning and coordinating the Management Team's own work.

  Scenario: The recorded outcome of a deadlock the team resolved is carried out through the team's plan
    Given the Management Team reached consensus on a deadlocked matter after Business Support's coaching
    And the outcome has been recorded in the team's decision record
    When the Management Team work coordinator plans the work that carries the outcome out
    And the members approve the revised plan by consensus
    Then the team's current work plan holds the work that carries the outcome out
    And progress can be tracked against it

  Scenario: A draft plan binds no member until the members approve it by consensus
    Given a revised plan of the Management Team's work has been drafted
    And the members have not approved it by consensus
    When a member looks for the work the member is planned to do
    Then the current work plan stands
    And nothing in the draft binds the member

  Scenario Outline: An answer that settles a deadlock is carried out as it stands
    Given the Management Team could not reach consensus on a matter of <subject>
    And coaching by Business Support did not resolve it
    And the <executive> has answered the matter
    When the outcome reaches the team's work planning
    Then the work that carries the answer out is planned without a further consensus on the matter
    And the members approve the revised plan by consensus

    Examples:
      | subject                        | executive |
      | strategy and product direction | CEO       |
      | technical matters              | CTO       |

  Scenario Outline: An answer that is direction is not planned until the team reaches consensus
    Given the Management Team could not reach consensus on a matter of <subject>
    And the CEO or the CTO has answered the matter after coaching did not resolve it
    When the outcome reaches the team's work planning
    Then it is treated as direction to the team
    And no work that carries it out is planned until the team itself reaches consensus

    Examples:
      | subject                                         |
      | people and hiring, other than opening a vacancy |
      | finance                                         |
      | sales                                           |

  Scenario: Direction on a deadlocked hiring decision is not planned as the team's decision
    Given the Management Team could not reach consensus on the choice of a candidate for one of its own open vacancies
    And the CEO or the CTO has decided the matter after coaching did not resolve it
    When the outcome reaches the team's work planning
    Then it is treated as direction to the team
    And no work to hand over a selected candidate is planned until the team itself reaches consensus

  Scenario: During an open complaint the team plans from a cover notice only
    Given Employment & separation has told the team that a member's responsibilities need cover for a time
    When the team's work is replanned around the member
    Then the plan holds no content of any complaint
    And the work is replanned from that notice alone

  Scenario: The plan allocates no responsibility
    Given the work that carries an outcome out needs a responsibility no member holds
    When the plan is drafted
    Then the plan allocates no responsibility to a member
    And the need is taken to Responsibilities & TMLUs
