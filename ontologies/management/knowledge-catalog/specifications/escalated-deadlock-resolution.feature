# id: mgmt:catalog/specification/escalated-deadlock-resolution
# status: draft
# steward: TBD
# capability: mgmt:capability/escalated-deadlock-resolution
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
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17)
# rules: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Not covered, because undecided: how long a stall lasts before the team is told; a team that resolves
# the matter itself after escalating; a hiring decision the team still cannot agree after the Management
# Team's direction; which Management capability records a referral to The Board.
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
    Then Governance asks the team about direct discussion and records the answer as information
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

  Scenario: The resolution is the Management Team's consensus and returns the matter as direction
    Given a team has escalated a decision that is not a reserved matter
    When the Management Team reaches consensus on the resolution
    Then the outcome is returned to the team as direction
    And the team must reach consensus itself before anything proceeds

  Scenario: The outcome binds only on a reserved matter
    Given an escalated decision touches a reserved matter
    When the Management Team reaches consensus on the resolution
    Then the outcome binds the team on the reserved matter

  Scenario: A team that still cannot agree sends the matter to The Board
    Given the outcome of an escalation has returned a matter other than a hiring decision to the team as direction
    And the team still cannot reach consensus on it
    When the team acts on the matter
    Then it sends the matter to Governance with each member's position, for the board
    And Governance puts it to the board through board reporting
    And it is not escalated to the Management Team a second time
    And the status quo stands until The Board answers

  # confirm-apply/BOARD-ANSWERS.md (C-02); confirm-apply/ROUND-2-OUTCOME.md (Q-086 option B)
  Scenario: The board's answer comes back through Governance and binds the team
    Given a team has sent Governance a matter it still could not agree after an escalation's outcome
    And the board has answered it
    When board reporting brings the answer in
    Then Governance returns it to the team on the row that carried the matter out
    And the answer binds the team
    And the team records it as the board's answer, apart from its own consensus

  # confirm-apply/BOARD-ANSWERS.md (C-32)
  Scenario: The board's answer on a hiring decision is direction, not a decision
    Given a team has sent Governance a hiring decision it still could not agree after an escalation's outcome
    And the board has answered it
    When board reporting brings the answer in
    Then Governance returns it to the team on the row that carried the matter out as direction
    And the team must still reach consensus itself
    And no vacancy is opened and nobody is handed over on the board's answer alone

  Scenario: The outcome of an escalated hiring decision is direction to the team
    Given a team has escalated a hiring decision after consensus facilitation
    When the escalated decision is resolved in Governance
    Then the outcome is returned to the team as direction
    And the team must reach consensus itself before anything proceeds
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  Scenario: The Management Team cannot agree on the resolution
    Given a team has escalated a decision to the Management Team
    When the Management Team cannot reach consensus on the resolution
    Then the Management Team's own-deadlock route applies
    And the escalating team is told that the matter has stalled

  Scenario: A risk treatment that is not agreed goes to Governance for direction
    Given the owning team and Enterprise risk have not agreed a risk treatment
    When the treatment is brought to Governance
    Then Governance gives direction that returns the matter to the team
    And the team agrees the treatment by consensus, with no treatment imposed on it
    And a treatment that meets a legal obligation binds
    And a risk above appetite is never accepted

  Scenario: A service agreement disagreement between teams gets a perspective and is returned
    Given Business Support and Shared services management disagree on a service agreement
    When the disagreement is brought to Governance
    Then Governance gives a perspective
    And the matter returns to the two sides without a decision

  Scenario: An unfulfilled-commitment escalation is sent back without a TMLU review
    Given a team escalates a matter about an unfulfilled commitment
    When Governance takes it up
    Then the matter is sent back without a TMLU review

  Scenario: A summary of the steps already taken is not a resolution
    Given a summary of the steps already taken has been prepared for an escalated decision
    And the Management Team has not reached a resolution
    When the outcome of the escalation is asked for
    Then the summary is not given as the outcome
    And nothing is returned to the team as a resolution
