# id: bss:catalog/specification/disagreement-mediation
# status: draft
# steward: TBD
# capability: bss:capability/disagreement-mediation
# Roles named here are candidate roles from the graph; none is agreed.
# The capability's label is "Conflict coaching"; its id keeps the earlier name.
# Written for pt:journey/member-removal, stage 1, where the team is a Product Team.
# No scenario covers whether resolution must be attempted before a removal, who must ask and
# whether one side may be coached without the other, how the request reaches the subdomain,
# when an engagement ends and what is kept of it, or a complaint raised in conflict coaching:
# all are open questions in the capability entry or belong to other capabilities.
Feature: Conflict coaching
  The people in a disagreement are coached, at their request, and advised on ways through it,
  so that they reach their own resolution.

  Scenario: People in a disagreement who ask are coached and reach their own resolution
    Given people in a disagreement within a team have asked for conflict coaching
    When the Conflict coach coaches them and advises them on ways through it
    Then any resolution is the people's own
    And the Conflict coach settles nothing for them

  Scenario: The Conflict coach is never a neutral go-between
    Given the Conflict coach is coaching people in a disagreement within a team
    When the Conflict coach is asked to carry proposals between them or to stand between them as a neutral party
    Then the Conflict coach declines
    And the people are coached and advised on ways to work it through themselves

  Scenario: Conflict coaching gives no approval of a removal and no opinion on it
    Given members who raised that a member should leave the team have been given conflict coaching
    When the team takes the removal to its own consensus decision
    Then the Conflict coach takes no part in the decision
    And no approval and no recommendation from Conflict coaching & advice is given

  Scenario: What is said in conflict coaching stays behind the confidentiality wall
    Given people in a disagreement have been given conflict coaching
    When somebody outside the engagement asks what was said
    Then nothing that was said is passed on
    And on escalation the Management Team learns only that conflict coaching took place
