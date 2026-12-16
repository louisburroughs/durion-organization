# id: mgmt:catalog/specification/escalated-deadlock-resolution
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/escalated-deadlock-resolution
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, 5 December 2026),
#          ontologies/management/domain-models/context-map.md (Product Teams, Business Support Team and
#          Technical Team rows to Governance),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, "What is shared on escalation?"),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3, 6, 7, other 17),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-030, Q-086, Q-087),
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3),
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-04, K-07),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17, P-40, R-20),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-035, mgmt4-036, bss4-059, pt4-038),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-35, R-12)
# rules: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Settled in the fourth open register (11 December 2026) and now covered: the stall notice (P-09); a team
# that resolves the matter itself after escalating (pt4-038); the referral to the board (Durion's board of directors) recorded in
# Own-deadlock handling by the Management Team's Consensus facilitator (K-07, mgmt4-035). A hiring decision
# still without consensus after the Management Team's input is settled by K-04: no vacancy, nobody handed over.
# The scenario on a summary rests on the capability's candidate mode (human-only).
# See Open questions in capabilities/escalated-deadlock-resolution.md.
Feature: Escalated deadlock resolution

  Scenario: A decision a team escalated is resolved and the outcome returns to the team
    Given a team could not reach consensus on a decision
    And the team has escalated the decision to the Management Team
    And the Management Team has learned from Business Support which steps have already been taken
    When the escalated decision is resolved in Governance
    Then the outcome is returned to the team that escalated it

  Scenario: Only the steps already taken are learned, never the content of coaching
    Given a team has escalated a decision to the Management Team
    When the Management Team talks with Business Support about the escalation
    Then the Management Team learns which earlier steps have been taken
    And the content of coaching is not shared with the Management Team
    And the resolution does not rest on the content of coaching

  Scenario: The steps Business Support never saw come from the team
    Given a team has escalated a decision to the Management Team
    And Business Support has reported the steps it took part in, with the content-free fact of its suitability check
    When the steps already taken are put together
    Then the team supplies the steps Business Support never saw, such as direct discussion

  Scenario: Only Coaching & Advice keeps the fact of a suitability check, and it is shown on escalation only
    Given Coaching & Advice has made a mediation suitability check for a team
    When the decision is escalated to the Management Team
    Then the fact shows the team, the date and the result, which may be "not the applicable step"
    And no person, content or reasons are shown
    And neither the team nor the Management Team keeps a copy of it

  Scenario: A matter is taken up only after consensus facilitation
    Given a team has not reached consensus on a decision
    And Business Support's consensus facilitation has not been tried on it
    When the decision is brought to the Management Team
    Then the decision is not taken up for resolution
    And the decision stays undecided in the team

  Scenario: Direct discussion is asked about and never blocks an escalation
    Given Business Support's consensus facilitation has been tried and consensus is still not reached
    And the team has not told Governance that it held direct discussion
    When a member escalates the decision
    Then the Management Team asks the team about direct discussion and records the answer as information
    And Business Support does not verify direct discussion
    And the escalation is not blocked or delayed for want of it

  Scenario: Any member may escalate once facilitation has failed
    Given a team has tried Business Support's consensus facilitation on a decision
    And consensus is still not reached
    When one member of the team escalates the decision
    Then the escalation is taken up without a consensus of the team to escalate

  # open-register-3/FINAL-SET.md (P-17)
  Scenario: The team's statement that facilitation failed is enough
    Given a team states that Business Support's facilitation was tried and brought no consensus
    And Business Support confirms that facilitation took place
    When a member escalates the decision
    Then the escalation is taken up with no further test of whether the team is stuck

  Scenario: A reserved matter is referred, not escalated
    Given a team brings a matter that is reserved to the Management Team
    When the matter reaches Governance
    Then it is handled as a referral of a reserved matter
    And it is not handled as an escalated deadlock

  Scenario: A service complaint between teams uses the same route
    Given a service complaint between two teams has not been resolved after consensus facilitation
    When a member of either team escalates it
    Then it is resolved as an escalated deadlock

  Scenario: The conflict-of-interest check comes before the resolution
    Given a team has escalated a decision to the Management Team
    And the conflict-of-interest check has not been applied by the Management Team
    When a resolution is to be given
    Then no resolution is given until the check has been applied

  Scenario: A CEO or CTO who is party to the matter steps aside
    Given the CEO or the CTO is party to an escalated matter
    When the Management Team resolves it
    Then that executive steps aside
    And the other executive takes that executive's place where the route names one

  # open-register-3/REVISIT.md (E-0, E-2, E-3); CONFIRMATIONS-3.md (K-03)
  Scenario: The Management Team's decision binds the team
    Given a team has escalated a decision that belongs to the team and is not a hiring decision
    And the team and Business Support's facilitation have both failed to reach consensus
    When the Management Team reaches consensus on the resolution
    Then the decision is returned to the team
    And the decision binds the team
    And the team's Consensus facilitator records it as the Management Team's decision, apart from the team's own consensus

  # open-register-3/REVISIT.md (E-0)
  Scenario: A team does not send a matter to the board
    Given the Management Team has returned its decision on a team's escalated matter
    And the team does not agree with it
    When a member of the team asks for the matter to go to the board
    Then nothing is put to the board from the team
    And the Management Team's decision stands

  # open-register-3/REVISIT.md (E-0, E-3)
  Scenario: The board weighs in only when the Management Team cannot agree
    Given a team has escalated a decision to the Management Team
    And the Management Team cannot reach consensus on the resolution
    When the matter is referred to the board
    Then the Management Team's Consensus facilitator records the referral in own-deadlock handling, as a team's matter
    And the matter goes to the board with no CEO-or-CTO step
    And the matter is put to the board through board reporting
    And the status quo stands until the board answers

  # confirm-apply/BOARD-ANSWERS.md (C-02); open-register-3/REVISIT.md (E-2, E-3); open-register-4 (mgmt4-035, bss4-059)
  Scenario: The board's answer comes back through the Management Team and binds the team
    Given the Management Team could not agree on a team's escalated matter that belongs to the team and referred it to the board
    And the board has answered it
    When own-deadlock handling records the answer and passes it on
    Then the answer is returned to the team on the row that carries the Management Team's decision back
    And the answer binds the team
    And the team's Consensus facilitator records it as "The board's answer, given on the Management Team's referral", apart from the team's own consensus

  # open-register-3/CONFIRMATIONS-3.md (K-03, K-04); open-register-4 (mgmt4-014: C-32's "direction" read as input)
  Scenario: The board's answer on a hiring decision is input, not a decision
    Given the Management Team could not agree on a team's escalated hiring decision and referred it to the board
    And the board has answered it
    When own-deadlock handling records the answer and passes it on
    Then the answer is returned to the team on the row that carried the matter out as input
    And the team must still reach consensus itself
    And no vacancy is opened and nobody is handed over on the board's answer alone

  Scenario: The outcome of an escalated hiring decision is input to the team
    Given a team has escalated a hiring decision after consensus facilitation
    When the escalated decision is resolved in Governance
    Then the outcome is returned to the team as the Management Team's input
    And the team must reach consensus itself before anything proceeds
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  # open-register-4/BOARD-ANSWERS.md (P-09)
  Scenario: The Management Team cannot agree on the resolution
    Given a team has escalated a decision to the Management Team
    When the Management Team finds it cannot reach consensus on the resolution
    Then the escalating team is told at once that the matter has stalled
    And the notice says only that the matter has stalled and which step it is at

  # open-register-4/BOARD-ANSWERS.md (P-09)
  Scenario: A matter with no decision after 10 working days is reported as stalled
    Given a team has escalated a decision to the Management Team
    And 10 working days have passed with no Management Team decision
    Then the escalating team is told that the matter has stalled and which step it is at
    And it is told again every 10 working days until a decision is given

  # open-register-4/FINAL-SET.md (pt4-038)
  Scenario: A team that reaches consensus itself withdraws its escalation
    Given a team has escalated a decision to the Management Team
    And the team reaches consensus itself before the Management Team's decision comes back
    When the team's Consensus facilitator withdraws the escalation
    Then the resolution stops and nothing further is returned to the team
    And a decision already handed back before the withdrawal stands as recorded

  # open-register-4/BOARD-ANSWERS.md (R-12)
  Scenario: The Management Team's Consensus facilitator receives the escalation
    Given a team's Consensus facilitator sends an escalated decision
    When it reaches the Management Team
    Then the Management Team's Consensus facilitator receives it and checks that facilitation took place
    And frames it for the Management Team's consensus under the conflict-of-interest rule and the executive decision list
    And records the Management Team's decision

  # open-register-3/FINAL-SET.md (P-40)
  Scenario: A person with a stake gives facts and leaves the discussion
    Given a member of the Management Team has a personal stake in an escalated matter
    When the Management Team resolves the matter
    Then the member may give facts when asked
    And the member then leaves the discussion and takes no part in the consensus
    And the record notes in one line that and why the member stood aside

  Scenario: A risk treatment that is not agreed goes to Governance for direction
    Given the owning team and Enterprise risk have not agreed a risk treatment
    When the treatment is brought to Governance
    Then direction is given in Governance that returns the matter to the team
    And the team agrees the treatment by consensus, with no treatment imposed on it
    And a treatment that meets a legal obligation binds
    And a risk above appetite is never accepted

  # open-register-4/FINAL-SET.md (mgmt4-036, option A)
  Scenario: A service agreement disagreement with Shared services management follows the Management Team's own route
    Given Business Support and Shared services management disagree on a service agreement
    When the disagreement is raised
    Then a Coaching & Advice member with no part in the service helps the two sides agree
    And if they still disagree, the CEO or the CTO gives direction, then the board answers
    And the current agreement stays in force meanwhile
    And it is not decided as an escalated deadlock

  @proposed
  Scenario: An unfulfilled-commitment escalation is sent back without a TMLU review
    Given a team escalates a matter about an unfulfilled commitment
    When it is taken up in Governance
    Then the matter is sent back without a TMLU review

  @proposed
  Scenario: A summary of the steps already taken is not a resolution
    Given a summary of the steps already taken has been prepared for an escalated decision
    And the Management Team has not reached a resolution
    When the outcome of the escalation is asked for
    Then the summary is not given as the outcome
    And nothing is returned to the team as a resolution
