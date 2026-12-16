# id: tech:catalog/specification/profit-share-allocation
# status: accepted
# version: 1.0.0
# steward: tech:role/team-budget-steward
# capability: tech:capability/profit-share-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/profit-sharing-follows-team-membership,
#        mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support,
#        pt:catalog/invariant/consensus-not-voting
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Team budget & profit-share allocation),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, roles and relations of
#          the capability; tech:journey/profit-share-allocation-cycle),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/profit-share-bonus-payout, stage 2),
#          ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review on profit sharing),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2 and 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-08, P-12),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-23)
# Not specified because undecided: the basis for allocating among members; whether part of the share may go to
# something other than the members; how a personal stake that
# every member has is handled; whether a person who transferred or was in development for part of the period shares
# beyond P-08's day count; whether the
# allocation must add up to the calculated share.
# Fourth open register, 11 December 2026 (tech4-044, mgmt4-009, C52): the allocation crosses to Payroll & benefits
# on one route with its stated basis (team consensus, or the Management Team's binding decision, K-03, K-06).
# See Open questions in capabilities/profit-share-allocation.md.
Feature: Profit-share allocation
  Allocating the Technical Team's agreed percentage of total company profits among its members.

  Scenario: The team's share is allocated among its members by consensus
    Given the Technical Team's calculated share of total company profits for a period has reached the team
    And the Team budget steward has prepared an allocation proposal
    When the team's members reach consensus on how the share is allocated among them
    Then that agreed allocation is the team's allocation for the period
    And it is ready to be paid out through payroll

  Scenario: A prepared proposal is not an allocation until the team has agreed it
    Given the Team budget steward has prepared an allocation proposal
    And the team's members have not reached consensus on it
    When the proposal is to be read or passed on as the team's allocation
    Then nothing stands as the team's allocation
    And nothing is passed on to be paid
    And no vote or tie-breaker settles the allocation

  Scenario: An allocation the team cannot agree goes to facilitation, then the Management Team
    Given the team's members cannot reach consensus on the allocation
    When the matter is taken further
    Then it goes to Business Support's consensus facilitation, then to the Management Team for a decision
    And the Management Team's decision on the allocation binds the team once the team and facilitation have both failed
    And the Consensus facilitator records it as the Management Team's decision, not as the team's consensus

  Scenario: An allocation the Management Team set is passed on by the same route, with its basis
    Given the team and Business Support's facilitation both failed to reach consensus on the allocation
    And the team's Consensus facilitator has recorded the Management Team's binding decision on it
    When the allocation is passed on to be paid
    Then it goes to Bonus payout by the route every team's allocation takes
    And it states its basis as "Management Team decision, K-03, K-06"

  Scenario: Nothing is passed on while neither consensus nor a binding decision exists
    Given the team has not reached consensus on the allocation
    And no binding Management Team decision on it has been recorded
    When the allocation is to be passed on to be paid
    Then nothing is passed on

  Scenario: The team allocates the share it is given and does not set it
    Given the team's share has been calculated under the Management Team's profit participation rules
    When the team allocates the share among its members
    Then the allocation is made from that calculated share
    And the team neither calculates the share nor changes the rules it was calculated under

  @proposed
  Scenario: No AI agent settles how members share
    Given the team's calculated share is to be allocated among its members
    When an allocation is proposed, weighed or agreed
    Then it is proposed, weighed and agreed by the team's members themselves
    And no AI agent proposes or agrees a member's share

  Scenario: Allocating pays nothing and changes no base pay
    Given the team has agreed its allocation by consensus
    When the allocation is complete
    Then nothing has been paid by the team
    And paying what the team allocated sits in Payroll & benefits
    And each member's base pay stays the published rate for the member's role

  Scenario: The agreed allocation goes to Bonus payout by the one route, with the recorded decision
    Given the team has agreed its allocation by consensus and recorded the decision
    When the allocation is passed on to be paid
    Then it goes to Bonus payout in Payroll & benefits by the route every team's allocation takes
    And the team's recorded decision goes with it, with the basis "team consensus"
    And the allocation stays the team's
