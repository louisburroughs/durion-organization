# id: mgmt:catalog/specification/common-consensus-decision-making
# status: draft
# steward: TBD
# capability: mgmt:capability/common-consensus-decision-making
# rules: pt:catalog/invariant/consensus-not-voting
# sources: pt:catalog/specification/consensus-decision-making; bss:catalog/specification/consensus-decision-making;
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", stages 3 and 6);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 and 5 December 2026);
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: what counts as consensus, who must take part, criteria for persistent deadlock,
#          a member's personal stake. See the entry's Differences and Open questions.
# Decided 5 December 2026: the need is not a consensus decision of its own; the only consensus before selection
#          is the consensus to open the vacancy, after the budget check.
# Decided 5 December 2026: the consensus to open a vacancy can only be taken on a result of "fits" from the team's own
#          budget check; a result of "does not fit" stops the vacancy. What the team does next is not specified (undecided).
Feature: Consensus decision-making (common)
  The team reaches a decision by consensus, never by voting.

  Background:
    Given a team
    And a matter the team must decide collectively

  Scenario: The team decides a matter by consensus
    Given the matter has been brought to the team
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

  Scenario: The team agrees by consensus to open a vacancy
    Given a membership need has been stated
    And the team knows the result of the check of the planned hire against its budget
    And that result is that the planned hire fits the team's existing operating budget
    When the team reaches consensus on opening a vacancy for it
    Then opening the vacancy is a decision of the team
    And no vacancy is defined or opened while consensus is not reached

  Scenario: The team cannot agree to open a vacancy for a hire that does not fit its budget
    Given a membership need has been stated
    And the result of the team's own check is that the planned hire does not fit the team's existing operating budget
    When opening a vacancy for it is brought to the team
    Then opening the vacancy is not a decision of the team
    And the members' agreement to open it anyway does not make it one
    And no vacancy is defined or opened

  Scenario: The team selects a candidate by consensus
    Given the team has interviewed the candidates for a vacancy
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And no candidate is selected while consensus is not reached
