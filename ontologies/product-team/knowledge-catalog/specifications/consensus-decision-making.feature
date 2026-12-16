# id: pt:catalog/specification/consensus-decision-making
# status: accepted
# version: 1.0.0
# steward: pt:role/consensus-facilitator
# capability: pt:capability/consensus-decision-making
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting, pt:catalog/policy/team-selects-its-own-members
# sources: ontologies/product-team/domain-models/domain-map.md (Purpose; Management domain, "Consensus decisions & escalation");
#          mgmt:rag/organizational-operating-model, section "Consensus, not voting" (evidence, working draft)
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          mgmt:catalog/specification/common-consensus-decision-making (the common version this capability fills)
# Not specified because undecided: what counts as consensus, who must take part.
# Decided (The Board, K-01, CONFIRMATIONS-3.md): a Coaching & Advice member outside the debate facilitates;
#          the Consensus facilitator sends an unresolved matter to the Management Team at any member's request (R-40, E-3).
# Decided 7 December 2026 (ontologies/management/domain-models/decisions-steward-survey.md, Strategy & Governance 7;
#          carried through 10 December 2026, open-register-2/CONFIRMATIONS.md point 16): for every matter, direct
#          discussion and consensus facilitation come before escalation, and any member may escalate once
#          facilitation has failed; no scenario here depends on criteria for a "persistent deadlock".
#          The Board, E-0 to E-3 (third open register, 10 December 2026; supersedes tech-066 here): after Business
#          Support's facilitation (K-01) the Management Team decides a decision that belongs to the team; its decision
#          binds the team only once the team and facilitation have both failed (K-03), and on a hiring decision it is
#          input and the matter goes back (if there is still no consensus, no vacancy is opened, nobody is handed
#          over and the team may withdraw the need, K-04); a team never sends a matter to the board of directors.
# Decided 10 December 2026 (ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md, pt2-024):
#          a revised draft budget never opens the vacancy in the journey that gave "does not fit"; "fits" comes only in
#          a new hiring journey restarted from the need, against the agreed budget in force at the time of that check.
# Decided 5 December 2026: the need is not a consensus decision of its own; the only consensus before selection
#          is the consensus to open the vacancy, after the team's own budget check, and only on a result of "fits".
# Decided 5 December 2026: a hiring decision the team cannot reach by consensus goes to Business Support's consensus
#          facilitation first, then to the Management Team; the outcome only returns the matter to the team.
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management other 18):
#          a member with a personal stake declares it and stands aside; a decision every decider shares in goes ahead
#          with every stake declared. Specified in conflict-of-interest-handling.feature.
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
    Then the matter goes first to Business Support's consensus facilitation
    And a matter that stays unresolved after facilitation is sent to the Management Team by the Consensus facilitator, at any member's request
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
    When the escalation gives the Management Team's input
    Then the matter returns to the team
    And the input is not a decision of the team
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

  # Open register 2, pt2-024 (Board answer 5, 10 December 2026).
  Scenario: A revised budget does not open the vacancy in the journey that gave "does not fit"
    Given the team's own check gave "does not fit" for a planned hire
    And the team has since agreed a revised budget by consensus
    When opening the vacancy for that hire is brought to the team in the same hiring journey
    Then opening the vacancy is not a decision of the team
    And a result of "fits" can come only in a new hiring journey restarted from the need
    And that check is made against the agreed budget in force at the time of the check

  Scenario: The team selects a candidate by consensus
    Given the team has interviewed the candidates for a vacancy
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And no candidate is selected while consensus is not reached
