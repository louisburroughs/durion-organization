# id: mgmt:catalog/specification/common-consensus-decision-making
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-consensus-facilitator
# capability: mgmt:capability/common-consensus-decision-making
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting
# sources: pt:catalog/specification/consensus-decision-making; bss:catalog/specification/consensus-decision-making;
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", stages 3 and 6);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 and 5 December 2026);
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: what counts as consensus, who must take part. No criteria for persistent deadlock
#          are needed (Q-045; mgmt.undecided.persistent-deadlock-criteria retired, third open register mgmt3-012).
#          See the entry's Differences and Open questions.
# Decided 7 December 2026 (steward survey: Management other 18 and Finance 2, Product Team; Team Management 10,
#          Management Team): a member with a personal stake declares it and stands aside; a decision every decider
#          shares in goes ahead with every stake declared.
# Decided 5 December 2026: the need is not a consensus decision of its own; the only consensus before selection
#          is the consensus to open the vacancy, after the budget check.
# Decided 5 December 2026: the consensus to open a vacancy can only be taken on a result of "fits" from the team's own
#          budget check; a result of "does not fit" stops the vacancy. What the team does next is not specified (undecided).
# Decided 5 December 2026: a hiring decision (to open the vacancy, or to select a candidate) that a team other than a
#          Product Team cannot reach by consensus goes the same route as a Product Team's: Business Support's consensus
#          facilitation first, then escalation to the Management Team (Governance). It holds for the Technical Team and
#          for Business Support's own hires. For the Management Team's own hires the earlier decision on its own
#          deadlocks stands (Business Support coaches the team through it; if unresolved, the matter goes to the CEO or
#          the CTO, by the domain the matter belongs to, with no weight test: P-10, P-28; on opening a vacancy their answer binds: L-29a). Not specified because undecided: how
#          facilitation and escalation work, and (parked) that Business Support would be facilitating its own
#          disagreement.
# Decided 10 December 2026 (The Board, E-0 to E-3, open-register-3/REVISIT.md): a team other than the Management Team
#          that cannot reach consensus goes to Business Support for mediation, then to the Management Team for a
#          decision, which binds the team only on a decision that belongs to it after facilitation failed (K-03), and on a hiring decision is input that the team must still
#          reach consensus. The team's Consensus facilitator sends the matter and records the decision. A team never
#          sends a matter to the board of directors; the board weighs in only when the Management Team cannot reach consensus. The
#          Management Team's own route: Business Support coaching, then the CEO or the CTO, then the board of directors.
# Decided 5 December 2026: the outcome of consensus facilitation and escalation is not the team's own decision; it only
#          returns the matter to the team. The escalation gives direction, and the team must then reach consensus itself
#          before anything proceeds. For the Management Team's own hires, what the CEO or the CTO decides on the team's
#          deadlock is direction to the team, not the team's decision to open or its selection.
# Decided (open register tech-066, tech2-018), as far as E-0 does not supersede it: if the team still cannot reach consensus after an escalation returns a hiring decision with direction, nothing is decided for the team and the status quo stands. Superseded by E-0 (10 December 2026): the team no longer sends the matter to The Board. What follows instead is not decided.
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
    And a matter that stays unresolved goes to the Management Team, or, for the Management Team's own matter, to the CEO or the CTO and then to the board of directors
    And the matter is still not a decision of the team

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A hiring decision without consensus goes to consensus facilitation first, then to the Management Team
    Given the team is a Product Team, the Technical Team or the Business Support Team
    And the matter is opening a vacancy or the selection of a candidate
    And the team has not reached consensus on it
    When the team cannot settle the matter on its own
    Then the matter goes first to the Business Support Team's consensus facilitation
    And a matter that stays unresolved after that is escalated to the Management Team
    And the matter is still not a decision of the team
    And no vacancy is opened and no candidate is selected on it

  # Management domain map, Decisions from review: "How are the Management Team's own deadlocks resolved?", kept for its
  # own hires by the decision of 5 December 2026; what the CEO or the CTO decides is direction to the team (decision
  # of 5 December 2026 on the outcome of an escalation); on opening a vacancy the answer binds (L-29a,
  # open-register-5/CONFIRMATIONS-5.md; the subject rule, The Board, round 5c, 15 December 2026).
  Scenario: The Management Team's own hiring decision without consensus goes to coaching, then to the CEO or the CTO
    Given the team is the Management Team
    And the matter is opening a vacancy or the selection of a candidate for the team itself
    And the team has not reached consensus on it
    When the team cannot settle the matter on its own
    Then the Business Support Team coaches the team through it
    And if that does not resolve it, the matter goes to the CEO or the CTO
    And on the selection of a candidate, what the CEO or the CTO decides is direction to the team, the matter returns to the team, and no candidate is selected until the team itself reaches consensus
    And on opening a vacancy, the answer of the CEO or the CTO binds the team

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: The outcome of an escalation returns a hiring decision to the team
    Given the matter is opening a vacancy or the selection of a candidate
    And the team is a Product Team, the Technical Team or the Business Support Team
    And the team has not reached consensus on it
    And the matter has gone through consensus facilitation and escalation
    When the escalation gives its direction
    Then the matter returns to the team
    And the direction is not a decision of the team
    And no vacancy is opened and no candidate is selected on the outcome of the escalation alone
    And the matter is a decision of the team only when the team itself reaches consensus on it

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

  # Steward survey decisions of 7 December 2026: Management other 18 (Product Team); Team Management 10 (Management Team).
  Scenario: A member with a personal stake declares it and stands aside
    Given a member has a stake in the matter that is particular to that member
    When the team takes up the matter
    Then the member declares the stake
    And the member stands aside from the decision
    And the other members decide the matter by consensus

  # Steward survey decisions of 7 December 2026: Management other 18 and Finance 2 (Product Team).
  Scenario: A decision every member shares in goes ahead with every stake declared
    Given every member deciding the matter has the same stake in it
    When the team takes up the matter
    Then every member declares the stake
    And the team decides the matter by consensus
