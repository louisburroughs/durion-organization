# id: pt:catalog/specification/deadlock-escalation
# status: draft
# steward: TBD
# capability: pt:capability/deadlock-escalation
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
#          (superseded below); open-register-3/REVISIT.md (The Board, E-0 to E-3, 10 December 2026): mediation by
#          Business Support, then the Management Team decides; its decision binds the team except on a hiring
#          decision, where it is direction; a team never sends a matter to The Board; the Consensus facilitator
#          sends the matter and records the decision (E-3; R-40, R-42); P-17 (no test of being stuck)
# Not specified because undecided: what an escalation holds; what happens when the team resolves the issue itself
#          after escalating; what follows when the team still cannot reach consensus after the Management Team's
#          direction on a hiring decision. See Open questions in capabilities/deadlock-escalation.md.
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

  # Decisions of 5 December 2026; The Board, E-2 (third open register, 10 December 2026).
  Scenario: The Management Team's decision on an escalated hiring decision is direction
    Given a hiring decision of the team has been escalated to the Management Team
    When the Management Team gives its decision
    Then the Consensus facilitator records it as the Management Team's decision, apart from the team's own consensus
    And it is routed back to the team as direction
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the decision alone

  # The Board, E-2 and E-3 (third open register, 10 December 2026); supersedes Strategy & Governance 6 and pt2-039 here.
  Scenario: The Management Team's decision on a matter other than a hiring decision binds the team
    Given a matter of the team that is not a hiring decision and not a reserved matter has been escalated
    When the Management Team gives its decision
    Then the Consensus facilitator records it as the Management Team's decision, apart from the team's own consensus
    And the decision binds the team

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

  # Open register, tech-066; second-register confirmation 6; open-register-2 Q-087 (The Board's answer C-06).
  Scenario: A matter the team still cannot agree after an escalation's outcome is sent to the board through Governance
    Given an escalation's outcome has returned a matter to the team as direction and is recorded
    And the team has sought consensus on the matter again and still not reached it
    When the team sends the matter on with each member's position
    Then the matter goes to Governance, which puts it to the board
    And there is no second escalation
    And nothing is decided for the team and the status quo stands until the board answers

  # Open-register-2 Q-086, option B; The Board's answer C-02 (10 December 2026).
  Scenario: The board's answer binds the team and is recorded as the board's answer
    Given the team has sent a matter it could not agree to the board through Governance
    When the board's answer comes back through Governance
    Then the team records it as the board's answer, apart from its own consensus
    And the answer binds the team

  # The Board's answer C-32 (10 December 2026): on a hiring decision the board's answer is direction (the 5 December 2026 rule stands).
  Scenario: The board's answer on a hiring decision is direction and nobody is handed over on it alone
    Given the team has sent a hiring decision it could not agree to the board through Governance
    When the board's answer comes back through Governance
    Then the team records it as the board's answer, apart from its own consensus
    And the answer is direction and does not bind the team to take on the person
    And no vacancy is opened and nobody is handed over for employment on the answer alone
    And the team must still reach consensus itself
