# id: tech:catalog/specification/profit-share-allocation
# status: draft
# steward: TBD
# capability: tech:capability/profit-share-allocation
# rules: mgmt:catalog/policy/profit-sharing-follows-team-membership,
#        mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support,
#        pt:catalog/invariant/consensus-not-voting
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Team budget & profit-share allocation),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, roles and relations of
#          the capability; tech:journey/profit-share-allocation-cycle),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/profit-share-bonus-payout, stage 2),
#          ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review on profit sharing),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2 and 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
# Not specified because undecided: the basis for allocating among members; whether part of the share may go to
# something other than the members; how a personal stake that
# every member has is handled; whom the allocation covers when membership changed within the period; whether the
# allocation must add up to the calculated share; how the agreed allocation crosses to Payroll & benefits (no
# context-map row yet).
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

  Scenario: An allocation the team cannot agree goes to facilitation, then Governance, and returns to the team
    Given the team's members cannot reach consensus on the allocation
    When the matter is taken further
    Then it goes to Business Support's consensus facilitation, then to Governance
    And the outcome returns the matter to the team, which must then agree the allocation itself
    And nothing is passed on to be paid on the outcome of the escalation alone

  Scenario: The team allocates the share it is given and does not set it
    Given the team's share has been calculated under the Management Team's profit participation rules
    When the team allocates the share among its members
    Then the allocation is made from that calculated share
    And the team neither calculates the share nor changes the rules it was calculated under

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
    And the team's recorded decision goes with it
    And the allocation stays the team's
