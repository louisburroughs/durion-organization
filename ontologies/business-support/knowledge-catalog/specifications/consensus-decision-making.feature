# id: bss:catalog/specification/consensus-decision-making
# status: draft
# steward: TBD
# capability: bss:capability/consensus-decision-making
# rules: pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 3 and 6);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          mgmt:catalog/specification/common-consensus-decision-making (the common version);
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6 and 7);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
# Not specified because undecided: what counts as consensus; who must take part; a member's personal stake.
# Settled (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, CONFIRMATIONS point 16): no criteria
#          for a "persistent deadlock" are needed; any member may escalate once consensus facilitation has failed.
#          See Open questions in capabilities/consensus-decision-making.md.
# Decided 5 December 2026: the need is not a consensus decision of its own; the only consensus before selection
#          is the consensus to open the vacancy, after the budget check.
# Decided 5 December 2026: the consensus to open a vacancy can only be taken on a result of "fits" from the team's own
#          budget check; a result of "does not fit" stops the vacancy. What the team does next is not specified (undecided).
# Decided 5 December 2026: a hiring decision (to open the vacancy, or to select a candidate) that the team cannot reach
#          by consensus goes the same route as a Product Team's: Business Support's consensus facilitation first, then
#          escalation to the Management Team (Governance); any member may escalate once facilitation has failed
#          (Conflict 4). The team's own disagreement is facilitated by a Coaching & Advice member not party
#          to it (steward survey, Coaching & Advice 6).
# Decided 5 December 2026: the outcome of consensus facilitation and escalation is not the team's own decision; it only
#          returns the matter to the team.
# Decided 10 December 2026 (The Board, E-0 to E-3; open-register-3/REVISIT.md): the same route holds for every other
#          matter: mediation, then the Management Team for a decision, which binds the team except on a hiring
#          decision, where it is direction. The consensus steward sends the matter and records the decision as the
#          Management Team's. The team never sends a matter to The Board. This replaces Strategy & Governance 6,
#          pt2-039, C-02 A and Q-086 option B (the board's answer recorded by the team) and C-32 as far as it concerns
#          the board's answer binding a team. Further specified in escalation-to-management-team.feature.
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

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A hiring decision without consensus goes to consensus facilitation first, then to the Management Team
    Given the matter is opening a vacancy or the selection of a candidate
    And the team has not reached consensus on it
    When the team cannot settle the matter on its own
    Then the matter goes first to the Business Support Team's consensus facilitation
    And a matter that stays unresolved after that is escalated to the Management Team
    And the matter is still not a decision of the team
    And no vacancy is opened and no candidate is selected on it

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: The outcome of an escalation returns a hiring decision to the team
    Given the matter is opening a vacancy or the selection of a candidate
    And the team has not reached consensus on it
    And the matter has gone through consensus facilitation and escalation
    When the escalation gives its direction
    Then the matter returns to the team
    And the direction is not a decision of the team
    And no vacancy is opened and no candidate is selected on the outcome of the escalation alone
    And the matter is a decision of the team only when the team itself reaches consensus on it

  Scenario: The team agrees by consensus to open a vacancy
    Given a staffing need has been stated
    And the team knows the result of the check of the planned hire against its budget
    And that result is that the planned hire fits the team's existing operating budget
    When the team reaches consensus on opening a vacancy for it
    Then opening the vacancy is a decision of the team
    And no vacancy is defined or opened while consensus is not reached

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: The team cannot agree to open a vacancy for a hire that does not fit its budget
    Given a staffing need has been stated
    And the result of the team's own check is that the planned hire does not fit the team's existing operating budget
    When opening a vacancy for it is brought to the team
    Then opening the vacancy is not a decision of the team
    And the members' agreement to open it anyway does not make it one
    And no vacancy is defined or opened

  Scenario: The team selects a candidate by consensus
    Given the team has candidates for its vacancy
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And no candidate is selected while consensus is not reached

  # The Board, C-02 A (10 December 2026); open register 2 confirm-apply, Q-086 option B.
  Scenario: The board's answer binds the team and is recorded as the board's answer
    Given the team still could not agree a matter after an escalation's outcome returned it
    And the matter was put to the board through Governance
    When the board's answer comes back through Governance
    Then the matter is settled for the team by the board's answer
    And it is recorded as the board's answer, not as what the team decided

  # The Board, C-32 (10 December 2026): on a hiring decision the board's answer is direction, not a decision.
  Scenario: On a hiring decision the board's answer is direction and the team still reaches consensus
    Given the team still could not agree a hiring decision after an escalation's outcome returned it
    And the matter was put to the board through Governance
    When the board's answer comes back through Governance
    Then it is recorded as the board's answer, not as what the team decided
    And the team must still reach consensus itself
    And nobody is handed over for employment on the board's answer alone
