# id: mgmt:catalog/specification/team-work-planning
# status: draft
# steward: TBD
# capability: mgmt:capability/team-work-planning
# rules: pt:catalog/invariant/consensus-not-voting (as the Management domain map extends consensus to this team)
# sources: ontologies/management/domain-models/domain-map.md (Team Management: "Project management", "Responsibilities & TMLUs";
#          Decisions from review: "How are the Management Team's own deadlocks resolved?"; 5 December 2026, the outcome of an
#          escalated hiring decision is direction); ontologies/management/domain-models/journey-map.md ("Resolving a deadlock in
#          the Management Team", stages 5 and 6; "Planning and tracking the Management Team's own work");
#          ontologies/management/knowledge-graph/graph.yaml (the capability and its mode reason);
#          mgmt:catalog/contract/own-deadlock-handling (guarantee 6)
# Not specified because undecided: whether, outside hiring, an outcome the CEO or the CTO decided is carried out without
#          the team's consensus; how the members approve their plan; how work in another domain is planned; the planning
#          period. See Open questions in capabilities/team-work-planning.md.
Feature: Team work planning
  Planning and coordinating the Management Team's own work.

  Scenario: The recorded outcome of a deadlock the team resolved is carried out through the team's plan
    Given the Management Team reached consensus on a deadlocked matter after Business Support's coaching
    And the outcome has been recorded in the team's decision record
    When the Management Team work coordinator plans the work that carries the outcome out
    And the revised plan is approved
    Then the team's current work plan holds the work that carries the outcome out
    And progress can be tracked against it

  Scenario: A draft plan binds no member until it is approved
    Given a revised plan of the Management Team's work has been drafted
    And it has not been approved
    When a member looks for the work the member is planned to do
    Then the current work plan stands
    And nothing in the draft binds the member

  Scenario: Direction on a deadlocked hiring decision is not planned as the team's decision
    Given the Management Team could not reach consensus on one of its own hiring decisions
    And the CEO or the CTO has decided the matter after coaching did not resolve it
    When the outcome reaches the team's work planning
    Then it is treated as direction to the team
    And no work to open the vacancy or to hand over a selected candidate is planned until the team itself reaches consensus

  Scenario: The plan allocates no responsibility
    Given the work that carries an outcome out needs a responsibility no member holds
    When the plan is drafted
    Then the plan allocates no responsibility to a member
    And the need is taken to Responsibilities & TMLUs
