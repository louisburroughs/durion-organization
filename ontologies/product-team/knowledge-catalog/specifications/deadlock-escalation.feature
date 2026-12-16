# id: pt:catalog/specification/deadlock-escalation
# status: accepted
# version: 1.0.0
# steward: pt:role/consensus-facilitator
# capability: pt:capability/deadlock-escalation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/deadlock-escalation: description, mode
#          and mode reason); ontologies/product-team/domain-models/domain-map.md (Management, Consensus decisions &
#          escalation); ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          ontologies/management/domain-models/journey-map.md ("Resolving a team's deadlock", stage 3);
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, "What is shared on
#          escalation?"); pt:catalog/contract/consensus-decision-making (guarantee 8);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10: a TMLU review or direct
#          renegotiation comes before an unfulfilled commitment is escalated; coaching is never a condition);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7: direct
#          discussion and consensus facilitation come before escalation; any member may escalate once facilitation
#          has failed), carried through 10 December 2026 (open-register-2/CONFIRMATIONS.md, point 16);
#          open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-046, Q-086, Q-087) and BOARD-ANSWERS.md (C-02, C-06):
#          (superseded below); open-register-3/REVISIT.md (The Board, E-0 to E-3, 10 December 2026) as confirmed
#          and corrected by CONFIRMATIONS-3.md (K-01, K-03 to K-05, 10 December 2026): facilitation by a
#          Coaching & Advice member outside the debate; only when the team and facilitation have both failed does
#          the Management Team decide a matter that belongs to the team, and its decision then binds; on a hiring
#          decision it gives input and the matter goes back to the team; a Management decision cannot set a
#          member's TMLU; a team never sends a matter to the board of directors; the Consensus facilitator sends the matter
#          and records the decision (E-3; R-40, R-42); P-17 (no test of being stuck);
#          open-register-4/BOARD-ANSWERS.md (The Board, 11 December 2026: P-35, what an escalation holds; P-34, no
#          separate test of a persistent deadlock) and FINAL-SET.md (pt4-038, withdrawing an escalation; bss4-059 and
#          C54, the board's answer on the Management Team's referral)
# Not specified: guarantee 7. See Open questions in
#          capabilities/deadlock-escalation.md.
Feature: Deadlock escalation
  Taking an issue that stays unresolved after direct discussion, renegotiation, facilitation and conflict coaching
  to the Management Team.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the team has sought consensus on a matter and has not reached it
    And Business Support's consensus facilitation has been tried and consensus is still not reached
    And a member of the team has decided to escalate the unresolved issue
    When the Consensus facilitator sends the escalation to the Management Team
    Then the issue is with Governance for the Management Team's decision
    And the issue stays undecided in the team
    And no vote or tie-breaker settles it

  Scenario: A hiring decision is escalated only after consensus facilitation
    Given the team has not reached consensus on opening a vacancy or on selecting a candidate
    And Business Support's consensus facilitation has not been tried on it
    When the hiring decision is to be taken to the Management Team
    Then it is not escalated
    And it goes to Business Support's consensus facilitation first

  # Management decisions steward survey, Strategy & Governance 7.
  Scenario: Any member may escalate a matter once consensus facilitation has failed
    Given the team has not reached consensus on a matter that is not a reserved matter
    And Business Support's consensus facilitation has been tried and consensus is still not reached
    When one member of the team decides to escalate the matter
    Then the matter is taken to the Management Team
    And it stays undecided in the team

  # Decisions of 5 December 2026; The Board, E-2 (third open register, 10 December 2026) and K-03 (CONFIRMATIONS-3).
  Scenario: The Management Team's decision on an escalated hiring decision is input
    Given a hiring decision of the team has been escalated to the Management Team
    When the Management Team gives its decision
    Then the Consensus facilitator records it as the Management Team's input, apart from the team's own consensus
    And the matter goes back to the team
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the decision alone

  # The Board, K-04 (CONFIRMATIONS-3, 10 December 2026).
  Scenario: A hiring decision still without consensus after the Management Team's input
    Given the Management Team has given its input on an escalated hiring decision and the matter has gone back to the team
    And the team has still not reached consensus
    Then no vacancy is opened
    And nobody is handed over for employment
    And the team may withdraw the need

  # The Board, E-2 and E-3 (third open register, 10 December 2026) and K-03 (CONFIRMATIONS-3); supersedes Strategy & Governance 6 and pt2-039 here.
  Scenario: The Management Team's decision on a decision that belongs to the team binds it only after the team and facilitation have failed
    Given a decision that belongs to the team, and is not a hiring decision, has been escalated
    And the team and Business Support's facilitation have both failed to reach consensus
    When the Management Team gives its decision
    Then the Consensus facilitator records it as the Management Team's decision, apart from the team's own consensus
    And the decision binds the team

  # The Board, K-05 (CONFIRMATIONS-3, 10 December 2026).
  Scenario: A Management decision does not stand in for a member's agreement to a TMLU
    Given the Management Team has decided an escalated matter that rests on a member's TMLU
    Then the decision settles the team's position only
    And the TMLU is not agreed until the member agrees to it

  Scenario: A drafted escalation is not an escalation
    Given an AI agent has assembled the record of steps already taken and drafted the escalation
    And no member of the team has decided to escalate
    When the draft is ready
    Then nothing is taken to the Management Team

  Scenario: The escalation names the steps taken and never the content of coaching
    Given the team has used Business Support's coaching on the unresolved issue
    When the record of steps already taken is assembled for the escalation
    Then it states which steps were taken
    And it holds nothing that was said in coaching

  # Steward survey, Management 10 (7 December 2026).
  Scenario: An unfulfilled commitment is escalated only after a TMLU review or renegotiation
    Given a member has not fulfilled a commitment in their TMLU
    And no TMLU review or direct renegotiation of the commitment has been held
    When the team is to escalate the matter to the Management Team
    Then it is not escalated
    And the team holds a TMLU review or renegotiates the commitment directly first
    And Business Support's conflict coaching is offered but is not required first

  # Management decisions steward survey, Strategy & Governance 7; open-register-2 Q-046.
  Scenario: A reserved matter is referred, not escalated
    Given a matter is reserved outside the team
    When the matter is to be escalated to the Management Team
    Then it is not escalated
    And it is taken to where it is reserved

  # The Board, E-0 and E-3 (third open register, 10 December 2026). Replaces the three scenarios on sending a matter
  # to the board and on the board's answer (tech-066; Q-086; Q-087; C-02; C-06; C-32 as far as it concerned the board).
  Scenario: The team never sends a matter to the board of directors
    Given the team has escalated a matter to the Management Team
    When members of the team disagree with the Management Team's decision
    Then nothing is sent from the team to the board of directors
    And the board of directors weighs in only if the Management Team cannot reach consensus, which is recorded on the Management side

  # The Board, P-35 (fourth open register, 11 December 2026).
  Scenario: An escalation holds the six items and nothing more
    Given a member of the team has decided to escalate a matter after consensus facilitation has ended
    When the Consensus facilitator sends the escalation to the Management Team
    Then it states the decision needed, the options and the date needed
    And it states why the matter belongs to the team and is not a reserved matter
    And it names the steps taken, including the date of the notice that facilitation has ended, and nothing said in them
    And it states the positions on the matter without naming members, unless a member asks to be named
    And it states whether the matter is a hiring decision
    And it holds only the personal data the matter needs, a candidate named only by applicant reference

  # Fourth open register, pt4-038 (11 December 2026).
  Scenario: The team withdraws an escalation once it reaches consensus itself
    Given the team has escalated a matter and the Management Team's decision has not come back
    And the team then reaches consensus on the matter itself
    When the Consensus facilitator has recorded the team's consensus and withdraws the escalation
    Then the team's consensus stands
    And Governance is told only that the matter is settled in the team, and when
    And a Management Team decision that arrives after the withdrawal is not recorded

  # Fourth open register, bss4-059 and C54 (11 December 2026).
  Scenario: The board's answer on a referral is recorded as such
    Given the team has escalated a matter that belongs to the team
    And the Management Team could not reach consensus and referred the matter to the board of directors
    When the board's answer reaches the team on the row that carries the Management Team's decision back
    Then the Consensus facilitator records it as "The board's answer, given on the Management Team's referral", apart from the team's own consensus
    And it binds the team, unless the matter is a hiring decision, where it is input and the matter goes back to the team

  # The Board, P-09 (fourth open register, 11 December 2026).
  Scenario: The team is told when an escalation stalls
    Given the team has escalated a matter to the Management Team
    When the Management Team finds it cannot agree, or 10 working days pass with no decision
    Then the team is told at once, and again every 10 working days after
    And each notice says only that the matter has stalled and at which step
