# id: mgmt:catalog/specification/own-deadlock-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-consensus-facilitator
# capability: mgmt:capability/own-deadlock-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Consensus decisions & escalation; Decisions from review:
#          "How are the Management Team's own deadlocks resolved?"; 5 December 2026, "When a hiring decision has gone
#          through consensus facilitation and escalation, does the outcome count as the team's own decision?"),
#          ontologies/management/domain-models/journey-map.md (mgmt-own-deadlock stages 1 to 4; escalated-deadlock-resolution stage 6),
#          ontologies/business-support/domain-models/domain-map.md (Consensus facilitation & escalation support),
#          Management domain map, Decisions from review, 7 December 2026 ("When the Management Team cannot reach consensus on
#          its own matter and coaching has not settled it, does the CEO's or the CTO's answer settle it?"; steward survey
#          Team Management 2), ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085, mgmt-037)
# rules: pt:catalog/invariant/consensus-not-voting (extended to the Management Team by its domain map). The route itself
#        rests on the recorded decisions; no policy in a catalog states it.
# Settled: no criteria for a persistent deadlock are needed (Q-045); every matter coaching did not resolve may be
# referred, with no weight test (third open register P-28, 10 December 2026); which matter falls under which subject
# (open register mgmt-085); still no consensus after direction goes to the board of directors (D-02, C-02, C-32; kept by E-1); a hiring decision
# still without consensus after the board's direction stays with the team (fifth open register mgmt5-021); opening a vacancy
# and the hiring decision are separate decisions (L-29), and on opening a vacancy the answer binds (L-29a); the CEO's
# or the CTO's answer depends on the subject (B1, The Board, round 5c, 15 December 2026); another team's escalated
# matter the Management Team cannot agree on goes straight to the board of directors (mgmt5-022, K-03).
# Not covered, because undecided: a deadlock on the team's own matter that the decider is party to.
# See Open questions in capabilities/own-deadlock-handling.md.
Feature: Own-deadlock handling
  Recognizing when the Management Team cannot reach consensus, taking the matter first to Business Support for coaching
  through it, and, if that does not resolve it, to the CEO or the CTO to decide.

  Scenario: A deadlock goes first to Business Support for coaching
    Given the Management Team has not reached consensus on one of its own decisions
    When the Management Team consensus facilitator recognizes the deadlock
    Then the matter is taken to Business Support for coaching through it
    And the matter is not taken to the CEO or the CTO before that coaching
    And no vote or tie-breaker settles the matter

  Scenario: The team resolves the matter itself after coaching
    Given a deadlocked matter has been taken to Business Support for coaching
    When the Management Team reaches consensus on the matter
    Then the matter is a decision of the team
    And the matter is not referred to the CEO or the CTO

  Scenario: A matter coaching has not resolved goes to the CEO or the CTO to decide
    Given a deadlocked matter has been coached by Business Support
    And the coaching has not resolved it
    When the matter is referred onward
    Then it goes to the CEO or the CTO to decide
    And the referral carries the steps already taken
    And the referral carries no content of the coaching

  Scenario Outline: On strategy or technical matters the executive's answer settles the matter
    Given the deadlocked matter is one of <subject>
    And coaching by Business Support has not resolved it
    When the <executive> answers the matter
    Then the answer settles the matter
    And the team does not have to reach consensus on it again

    Examples:
      | subject                        | executive |
      | strategy and product direction | CEO       |
      | technical matters              | CTO       |

  # The subject rule (B1, The Board, round 5c, 15 December 2026; Team Management 2, mgmt-085, L-29a).
  Scenario Outline: On people and hiring, finance or sales the answer is direction to the team
    Given the deadlocked matter is one of <subject>
    And coaching by Business Support has not resolved it
    When the CEO or the CTO answers the matter
    Then what they answer is direction to the team
    And the matter is settled only when the team itself reaches consensus

    Examples:
      | subject                                         |
      | people and hiring, other than opening a vacancy |
      | finance                                         |
      | sales                                           |

  Scenario Outline: The matter's subject follows the recorded classification
    Given the deadlocked matter is <matter>
    And coaching by Business Support has not resolved it
    When the matter is referred
    Then it is classified as <subject>
    And the answer is <effect>

    Examples:
      | matter                                                 | subject                      | effect                              |
      | a standard or a shared service where it is technical   | technical matters            | the CTO's, settling the matter      |
      | a Technical Team proposal for a standard               | technical matters            | the CTO's, settling the matter      |
      | a team's pricing or contract above the limit           | finance and sales            | direction only                      |
      | an operating rule of Governance                        | no subject                   | direction only                      |
      | Procurement, outside a declared emergency              | no subject                   | direction only                      |

  Scenario: A matter that fits no subject or two is direction only
    Given the deadlocked matter fits no subject, or fits two
    And coaching by Business Support has not resolved it
    When the CEO or the CTO answers the matter
    Then what they answer is direction to the team
    And no tie-breaker inside the team settles it
    And the matter is settled only when the team itself reaches consensus

  @proposed
  Scenario: Both executives disagree on a reserved matter
    Given the deadlocked matter is a reserved matter
    And the CEO and the CTO do not agree
    When the answers are recorded
    Then the matter is not settled
    And no tie-breaker settles it
    And the code "mgmt.undecided.reserved-matter-executives-disagree" is raised

  Scenario: A reserved matter needs both the CEO and the CTO
    Given the deadlocked matter is a reserved matter, such as debt, equity or a sale of the company
    And coaching by Business Support has not resolved it
    When only one of the CEO and the CTO answers the matter
    Then the matter is not settled
    And no tie-breaker settles it

  # The Board, L-29 and L-29a, 11 December 2026: the hiring decision is the choice of a candidate for an open vacancy.
  Scenario: On a hiring decision the CEO's or the CTO's decision is direction to the team
    Given the deadlocked matter is the choice of a candidate for a vacancy that is open
    And coaching by Business Support has not resolved it
    When the CEO or the CTO decides on the deadlock
    Then what they decide is direction to the team
    And no candidate is selected until the team itself reaches consensus

  Scenario: Another team's deadlock is not handled as the Management Team's own
    Given a Product, Business Support or Technical Team has escalated a matter it cannot decide by consensus
    When the matter reaches the Management Team
    Then it is resolved in Governance as an escalated deadlock, by the Management Team's consensus
    And this route applies only if the Management Team itself cannot reach consensus

  Scenario: The Management Team cannot agree on an escalated deadlock
    Given Governance is resolving another team's escalated deadlock by the Management Team's consensus
    And the Management Team cannot reach consensus on it
    When the Management Team consensus facilitator recognizes the deadlock
    Then the matter goes straight to the board of directors, with no CEO or CTO step
    And the escalating team is told that the matter has stalled

  # Retired (approval round 5c, B2, The Board, 15 December 2026): the scenario in which a CEO or CTO who is party to an
  # escalated matter steps aside; mgmt5-022 and K-03 leave no CEO or CTO step on a team's escalated matter.

  # Decided 10 December 2026 (The Board, third open register P-28, mgmt3-072): no weight test.
  Scenario: Every matter coaching has not resolved may be referred
    Given a deadlocked matter of the Management Team's own has been coached by Business Support
    And the coaching has not resolved it
    When a member refers the matter
    Then it is referred whatever its weight
    And its weight only decides who answers it

  # Decided 10 December 2026 (D-02, C-02, C-32; kept for the Management Team's own matters by E-1 and E-3).
  Scenario: Still no consensus after direction goes to the board of directors
    Given the CEO or the CTO has given direction on a deadlocked matter of the Management Team's own
    And the team still cannot reach consensus on it
    When the matter is referred onward
    Then it goes to the board of directors
    And the referral and the board's answer are recorded on the Management side
    And the board's answer binds the team unless the matter is a hiring decision

  Scenario: On a hiring decision the board's answer is direction to the team
    Given the Management Team's deadlocked hiring decision has gone to the board of directors after direction
    When the board answers
    Then what it answers is direction to the team
    And no candidate is selected until the team itself reaches consensus

  # The Board, L-29 and L-29a, 11 December 2026: opening a vacancy and the hiring decision are separate decisions,
  # each blocked by its own lack of consensus; on opening a vacancy the answer binds.
  Scenario: On opening a vacancy the answer binds the team
    Given the Management Team cannot reach consensus on opening a vacancy
    And coaching by Business Support has not resolved it
    When the CEO or the CTO answers, or the board of directors where the matter reaches it
    Then the answer binds the team
    And no vacancy is opened without the team's consensus or that binding answer

  # Fifth open register mgmt5-021 (option B), 11 December 2026; narrowed to the hiring decision by L-29 and L-29a.

  Scenario: A hiring decision still without consensus after the board's direction stays with the team
    Given a vacancy is open
    And the board of directors has given direction on the Management Team's deadlocked choice of a candidate for it
    And the team still cannot reach consensus on it
    When the team considers what to do next
    Then the matter stays with the Management Team with no further step
    And no candidate is selected or handed over until the team agrees
    And the team may withdraw the need
