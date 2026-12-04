# id: bss:catalog/specification/team-capacity-planning
# status: draft
# steward: TBD
# capability: bss:capability/team-capacity-planning
# rules: pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Project management"; Service Management: "Service usage & demand reporting");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 and 2; "Team capacity and staffing review", stages 1 to 3);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability, its mode reason and its role edges)
# Not specified because undecided: how capacity and demand are measured and when a difference is a shortfall;
#          what happens when no view of demand exists; whether the approval is one role's or the team's.
#          See Open questions in capabilities/team-capacity-planning.md.
Feature: Team capacity planning
  Balancing the team's available capacity against expected demand for its services.

  Background:
    Given a view of expected demand for the Business Support Team's services
    And the Business Support Team's available capacity

  Scenario: A capacity shortfall is shown and made known as a possible staffing need
    Given expected demand is more than the team's available capacity
    When the capacity balance is approved
    Then the capacity balance shows the capacity shortfall
    And the capacity shortfall is made known to the Business Support membership coordinator as a possible staffing need

  Scenario: Capacity that covers demand raises no staffing need
    Given the team's available capacity covers expected demand
    When the capacity balance is approved
    Then the capacity balance shows no capacity shortfall
    And no possible staffing need is made known from it

  Scenario: A capacity balance that is not approved changes nobody's workload
    Given a capacity balance has been drafted
    And the capacity balance has not been approved
    When the team plans its work
    Then the drafted capacity balance does not stand
    And no member's workload changes because of it

  Scenario: A capacity shortfall does not itself open a vacancy
    Given an approved capacity balance shows a capacity shortfall
    When the Business Support Team has not agreed by consensus what to do about it
    Then no vacancy is opened
    And what to do about the capacity shortfall remains the team's own decision
