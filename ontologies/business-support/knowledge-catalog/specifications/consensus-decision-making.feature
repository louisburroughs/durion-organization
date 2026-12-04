# id: bss:catalog/specification/consensus-decision-making
# status: draft
# steward: TBD
# capability: bss:capability/consensus-decision-making
# rules: pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 2 and 6);
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft)
# Not specified because undecided: what counts as consensus; who must take part; criteria for persistent deadlock;
#          facilitation of the team's own decisions by its own Coaching & Advice domain; a member's personal stake.
#          See Open questions in capabilities/consensus-decision-making.md.
Feature: Consensus decision-making
  Making the Business Support Team's own collective decisions by consensus of its members.

  Background:
    Given the Business Support Team
    And a matter the team must decide collectively

  Scenario: The team decides a matter by consensus
    Given the Business Support consensus steward has brought the matter to the team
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
    Then the unresolved issue goes to the Management Team
    And the matter is still not a decision of the team

  Scenario: The team agrees by consensus to open a vacancy
    Given a staffing need has been put to the team
    When the team reaches consensus on opening a vacancy
    Then opening the vacancy is a decision of the team
    And no vacancy is defined while consensus is not reached

  Scenario: The team selects a candidate by consensus
    Given the team has candidates for its vacancy
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And no candidate is selected while consensus is not reached
