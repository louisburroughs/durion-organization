# id: bss:catalog/specification/team-capacity-planning
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/team-capacity-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Project management"; Service Management: "Service usage & demand reporting");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 and 2; "Team capacity and staffing review", stages 1 to 3);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability, its mode reason and its role edges);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4, Team Management 9)
# Not specified because undecided: how capacity and demand are measured and when a difference is a shortfall;
#          what happens when no view of demand exists.
#          See Open questions in capabilities/team-capacity-planning.md.
# Decided 7 December 2026 (steward survey, Team Management 4): the balance binds the team and is agreed by its consensus;
#          the work coordinator drafts it and confirms the record's wording.
# Decided 7 December 2026 (steward survey, Team Management 9): when the team is short of capacity it decides by consensus
#          between a staffing need and outside help within its limits, after its own budget check in both cases.
Feature: Team capacity planning
  Balancing the team's available capacity against expected demand for its services.

  Background:
    Given a view of expected demand for the Business Support Team's services
    And the Business Support Team's available capacity

  Scenario: A capacity shortfall is shown and made known as a possible staffing need
    Given expected demand is more than the team's available capacity
    When the Business Support Team agrees the capacity balance by consensus
    Then the capacity balance shows the capacity shortfall
    And the capacity shortfall is made known to the Business Support membership coordinator as a possible staffing need

  Scenario: Capacity that covers demand raises no staffing need
    Given the team's available capacity covers expected demand
    When the Business Support Team agrees the capacity balance by consensus
    Then the capacity balance shows no capacity shortfall
    And no possible staffing need is made known from it

  Scenario: A capacity balance the team has not agreed changes nobody's workload
    Given a capacity balance has been drafted
    And the Business Support Team has not agreed the capacity balance by consensus
    When the team plans its work
    Then the drafted capacity balance does not stand
    And no member's workload changes because of it

  # Steward survey, Team Management 4 (7 December 2026).
  Scenario: The work coordinator drafts the balance and confirms the record, but does not approve it alone
    Given the Business Support work coordinator has drafted a capacity balance
    When the work coordinator confirms the balance without the team's consensus
    Then the drafted capacity balance does not stand
    And once the team agrees the balance by consensus, the work coordinator confirms that the record matches what the team agreed

  Scenario: A capacity shortfall does not itself open a vacancy
    Given a capacity balance agreed by the team shows a capacity shortfall
    When the Business Support Team has not agreed by consensus what to do about it
    Then no vacancy is opened
    And what to do about the capacity shortfall remains the team's own decision

  # Steward survey, Team Management 9 (7 December 2026).
  Scenario: The team chooses between a staffing need and outside help after its own budget check
    Given a capacity balance agreed by the team shows a capacity shortfall
    And the team has checked the remedy against its own operating budget
    When the Business Support Team decides by consensus what to do about the shortfall
    Then the team chooses between a staffing need passed to Membership & hiring and outside help within its limits
    And neither a staffing need nor outside help follows without that consensus
