# id: bss:catalog/specification/profit-share-allocation
# status: draft
# steward: TBD
# capability: bss:capability/profit-share-allocation
# rules: mgmt:catalog/policy/profit-sharing-follows-team-membership, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Team budget & profit-share allocation", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Allocating the team's profit share", stages 1, 3 and 4);
#          ontologies/management/domain-models/journey-map.md ("Paying the bonuses a team allocates", stages 1 and 2);
#          ontologies/business-support/knowledge-graph/graph.yaml (roles of the budget steward and the consensus steward);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
# Scope: mgmt:journey/profit-share-bonus-payout, stage 2, for the Business Support Team's own share.
# Not specified because undecided: uses of the share other than payments to members; a person who joined or left during
#          the period; a member's personal stake; what follows a failed consensus; an allocation that does not add up to the
#          share; how the agreed allocation reaches Payroll & benefits. See Open questions in capabilities/profit-share-allocation.md.
Feature: Profit-share allocation
  Allocating among members the Business Support Team's agreed percentage of total company profits.

  Background:
    Given the Business Support Team's profit participation for the period has been calculated
    And the Business Support budget steward has prepared a proposal for allocating it among the team's members

  Scenario: The team allocates its profit share among its members by consensus
    When the team reaches consensus on the allocation
    Then the agreed allocation is the team's allocation of its profit share for the period
    And the agreed allocation is kept in the team's own records

  Scenario: A proposal allocates nothing until the team agrees it
    When the team has not yet reached consensus on the proposal
    Then no member is allocated any part of the team's profit share
    And nothing is passed on for payout

  Scenario: A majority does not decide the allocation
    When most of the team's members favour the proposal and the team has not reached consensus
    Then the proposal is not the team's allocation
    And no vote and no tie-breaker settles it

  Scenario: The allocation is the team's own and nobody outside the team approves it
    When the team reaches consensus on the allocation
    Then the allocation stands without the approval of another team
    And the Business Support budget steward has not decided it for the team

  Scenario: An allocation leaves base pay unchanged
    When the team reaches consensus on the allocation
    Then each member's base pay stays the published rate for the member's role

  # Steward survey, Team Management 11 (7 December 2026).
  Scenario: The profit share stays outside the operating budget
    When the team reaches consensus on the allocation
    Then the allocated share is not added to the team's operating budget
    And it is not drawn from the team's operating budget
