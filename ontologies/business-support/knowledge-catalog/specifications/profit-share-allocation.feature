# id: bss:catalog/specification/profit-share-allocation
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-budget-steward
# capability: bss:capability/profit-share-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/profit-sharing-follows-team-membership, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Team budget & profit-share allocation", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Allocating the team's profit share", stages 1, 3 and 4);
#          ontologies/management/domain-models/journey-map.md ("Paying the bonuses a team allocates", stages 1 and 2);
#          ontologies/business-support/knowledge-graph/graph.yaml (roles of the budget steward and the consensus steward);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11, Financial Advisory 11,
#          Coaching & Advice 1); ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2);
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3);
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-06)
# Scope: mgmt:journey/profit-share-bonus-payout, stage 2, for the Business Support Team's own share.
# Decided 7 December 2026 (steward survey): every team's allocation reaches Bonus payout by one route, with the team's
#          recorded decision, and nothing is paid while consensus fails (Management, Human Resources 13); a failed consensus
#          follows the common route (Technical, Team Management 2; Coaching & Advice 1), which since The Board's E-0 to E-3
#          (10 December 2026) ends in a binding Management Team decision; the effect of a profit-rule change is
#          explained before its effective date (Financial Advisory 11).
# Not specified: a person who joined or left during the period (P-08 applies; the pro rata payment is Bonus payout's,
#          bss5-052). Not specified because undecided: uses of the share other than payments to members; an allocation that
#          does not add up to the share; Governance's conflict-of-interest rule (a member's personal stake, settled in part by K-24). See Open questions in capabilities/profit-share-allocation.md.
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

  # Management steward survey, Human Resources 13 (7 December 2026).
  Scenario: The agreed allocation goes to Bonus payout with the team's recorded decision
    When the team reaches consensus on the allocation and the decision is recorded
    Then the agreed allocation is passed to Bonus payout in Payroll & benefits by the route every team's allocation takes
    And the team's recorded decision goes with it
    And the allocation stays in the team's own records

  # Technical steward survey, Team Management 2; Coaching & Advice 1 (7 December 2026); changed by The Board,
  # E-0 to E-3 (10 December 2026): the Management Team decides, and its decision binds the team (not a hiring decision).
  Scenario: A failed consensus on the allocation goes to facilitation, then to the Management Team for a decision
    When the team cannot reach consensus on the allocation
    Then nothing is passed on for payout and nothing is paid
    And the matter goes to facilitation by a Coaching & Advice member who steps outside the debate
    And a matter still unresolved is sent by the Business Support consensus steward to the Management Team for a decision
    And the Management Team's decision binds the team and is recorded as the Management Team's, not as the team's consensus
    And nothing is sent from the team to the board of directors

  # Steward survey, Financial Advisory 11 (7 December 2026).
  Scenario: A profit-rule change is explained before it applies
    Given the Management Team changes the profit rules with an effective date
    When the team is told of the change
    Then it is told the effect on its profit participation before the effective date, on a modelled figure that states the date
    And the team changes no rule
