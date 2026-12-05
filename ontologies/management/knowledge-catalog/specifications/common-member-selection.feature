# id: mgmt:catalog/specification/common-member-selection
# status: draft
# steward: TBD
# capability: mgmt:capability/common-member-selection
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/screening-is-advisory, mgmt:catalog/policy/hire-approval-on-published-conditions
# sources: pt:catalog/specification/member-selection-and-hiring; bss:catalog/specification/member-selection;
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", stage 6);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: who makes the offer, 4 December 2026;
#          abstract and concrete journeys, 4 and 5 December 2026)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: a member's personal stake; who interviews; lawful selection criteria and what AI may
#          do; how facilitation and escalation work and what their outcome yields; whether the team may keep looking
#          instead. See the entry's Differences and Open questions.
# Decided 5 December 2026: a selection a team other than a Product Team cannot reach by consensus goes the same route as
#          a Product Team's: Business Support's consensus facilitation first, then escalation to the Management Team.
#          For the Management Team's own hires the earlier decision on its own deadlocks stands. Parked, not decided:
#          that Business Support would be facilitating its own disagreement.
Feature: Member selection (common)
  The team interviews and selects its new member itself.

  Background:
    Given a team
    And a vacancy the team agreed by consensus to open, opened within corporate hiring procedures for a published role
    And candidates for the vacancy

  Scenario: The team selects its new member
    Given the team has interviewed the candidates
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And the selection passes to the hand-over of the selected hire for employment

  Scenario: The hiring decision stays with the team after preliminary screening
    Given the team asked the Business Support Team for preliminary screening of candidates
    And the screened candidates have been returned to the team
    When the team reaches consensus on a candidate
    Then the selection is the team's decision
    And the screening result does not decide it

  Scenario: Nobody is selected without consensus
    Given the team has interviewed the candidates
    When the team does not reach consensus on any candidate
    Then no candidate is selected
    And no selection passes to the hand-over for employment

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team
    Given the team is a Product Team, the Technical Team or the Business Support Team
    And the team has interviewed the candidates
    And the team has not reached consensus on any candidate
    When the team cannot settle the selection on its own
    Then the matter goes first to the Business Support Team's consensus facilitation
    And a matter that stays unresolved after that is escalated to the Management Team
    And no candidate is selected meanwhile

  # Management domain map, Decisions from review: "How are the Management Team's own deadlocks resolved?", kept for its
  # own hires by the decision of 5 December 2026.
  Scenario: The Management Team's own selection without consensus goes to coaching, then to the CEO or the CTO
    Given the team is the Management Team
    And the team has interviewed the candidates
    And the team has not reached consensus on any candidate
    When the team cannot settle the selection on its own
    Then the Business Support Team coaches the team through it
    And if that does not resolve it, the CEO or the CTO decides

  Scenario: Selection by the team does not offer or employ
    Given the team has selected a candidate by consensus
    When the selection passes to the hand-over for employment
    Then the team makes no offer of employment
    And the offer of employment and the hire approval are the Management Team's
