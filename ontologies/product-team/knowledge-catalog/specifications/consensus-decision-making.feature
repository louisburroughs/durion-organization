# id: pt:catalog/specification/consensus-decision-making
# status: draft
# steward: TBD
# capability: pt:capability/consensus-decision-making
# rules: pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md (Purpose; Management domain, "Consensus decisions & escalation");
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft)
# Not specified because undecided: what counts as consensus, who must take part, criteria for persistent deadlock.
Feature: Consensus decision-making
  Reaching the team's collective decisions by consensus, never by voting.

  Background:
    Given a Product Team with no managers
    And a matter the team must decide collectively

  Scenario: The team decides a matter by consensus
    Given the Consensus facilitator has brought the matter to the team
    When the team reaches consensus on it
    Then the matter is a decision of the team

  Scenario: A majority does not decide for the team
    Given most members favour one option
    And the team has not reached consensus
    When a member proposes to settle the matter by a vote or a tie-breaker
    Then the matter is not decided
    And no option becomes a decision of the team

  Scenario: An unresolved matter leaves the team undecided, not outvoted
    Given the team has not reached consensus
    When the team cannot settle the matter on its own
    Then the team can ask Business Support to coach and advise it
    And a matter that stays unresolved goes to the Management Team
    And the matter is still not a decision of the team

  Scenario: The team agrees by consensus that it needs a new member
    Given Responsibility allocation has surfaced a gap in the team's membership
    When the team reaches consensus that the gap needs a new member
    Then the need for a new member is a decision of the team
    And the journey "Hiring a team member" can go on to the budget check

  Scenario: The team selects a candidate by consensus
    Given the team has interviewed the candidates for a vacancy
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And no candidate is selected while consensus is not reached
