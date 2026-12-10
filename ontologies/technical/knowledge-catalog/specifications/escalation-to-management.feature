# id: tech:catalog/specification/escalation-to-management
# status: draft
# steward: TBD
# capability: tech:capability/escalation-to-management
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/contract/common-consensus-decision-making (guarantee 8)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Consensus decisions & escalation;
#          Decisions from review, 5 December 2026), ontologies/management/domain-models/domain-map.md
#          (Decisions from review, 5 December 2026), ontologies/technical/knowledge-graph/graph.yaml
#          (description, mode and mode reason of the capability), ontologies/technical/domain-models/journey-map.md
#          (unresolved-issue-escalation; mentor-capacity stage 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3; Talent Development 6;
#          Experimentation & Innovation 12)
# Open register 9 December 2026 (tech-066): no second escalation; ontologies/management/domain-models/reviews/open-register/FINAL-SET.md.
# The Board's escalation answers, 10 December 2026 (ontologies/management/domain-models/reviews/open-register-3/REVISIT.md, E-0 to E-3):
#          after mediation the matter goes to the Management Team for a decision, which binds the team except on a hiring decision,
#          where it is direction and the team must still reach consensus; a team never sends a matter to The Board; the Consensus
#          facilitator sends the matter and records the decision (R-55). They supersede tech-066 and Q-086/Q-087 (the team sending
#          a matter to The Board) and the outcome being direction on every matter (Team Management 3 as worded).
# No separate criteria for a persistent deadlock: any member may escalate once facilitation has failed
#          (Management Strategy & Governance 7; second confirmation cycle, Q-045).
# See Open questions in capabilities/escalation-to-management.md.
Feature: Escalation to Management
  Taking issues the Technical Team cannot resolve by consensus to the Management Team for resolution.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the Technical Team has sought consensus on an issue and has not reached it
    And the team's members judge that consensus has failed
    When the Consensus facilitator takes the issue to the Management Team
    Then the issue is with the Management Team for a decision
    And the issue stays undecided in the team
    And no vote or tie-breaker settles it

  Scenario: A hiring decision is escalated only after consensus facilitation
    Given the Technical Team has not reached consensus on a hiring decision
    And Business Support's consensus facilitation has not been tried on it
    When the hiring decision is to be taken to the Management Team
    Then it is not escalated
    And it goes to Business Support's consensus facilitation first

  Scenario: The Management Team's decision on a hiring decision is direction
    Given a hiring decision of the Technical Team has been escalated to the Management Team
    When the Management Team decides
    Then the Consensus facilitator records the Management Team's decision, kept apart from the team's own consensus
    And the decision is direction to the team
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  Scenario: Any matter is escalated only after consensus facilitation
    Given the Technical Team has not reached consensus on a matter that is not a hiring decision
    And Business Support's consensus facilitation has not been tried on it
    When the matter is to be taken to the Management Team
    Then it is not escalated
    And it goes to Business Support's consensus facilitation first

  Scenario: An overspend the team cannot cover takes the same route
    Given the team's spending exceeds its operating budget and the team cannot cover it by consensus
    When the overspend is taken further
    Then it goes to Business Support's consensus facilitation, then to Governance
    And the outcome returns the matter to the team, which must then agree itself

  Scenario: The outcome of any escalated matter returns it to the team
    Given a matter of the Technical Team has been escalated to the Management Team
    When the Management Team gives its outcome
    Then the outcome is direction to the team
    And the matter is decided only when the team itself has reached consensus on it

  Scenario: A team that still cannot agree after the matter is returned goes to The Board
    Given a matter of the Technical Team has been escalated and the outcome has returned it to the team
    When the team still cannot reach consensus on it
    Then there is no second escalation to Governance
    And nothing is decided for the team and the status quo stands
    And the team sends the matter, with each member's position, to Governance, which puts it to The Board
    And Business Support's consensus facilitation may be offered again

  Scenario: The board's answer binds the team
    Given the Technical Team has sent a matter other than a hiring decision that it still cannot agree through Governance to The Board
    When the board's answer comes back through Governance
    Then the team records it as the board's answer, kept apart from the team's own consensus
    And the answer binds the team

  Scenario: The board's answer on a hiring decision is direction, not a decision
    Given the Technical Team has sent a hiring decision it still cannot agree through Governance to The Board
    When the board's answer comes back through Governance
    Then the team records it as the board's answer, kept apart from the team's own consensus
    And the answer is direction to the team, which must still reach consensus itself
    And nobody is handed over on the board's answer alone

  Scenario: A drafted referral is not an escalation
    Given an AI agent has assembled the steps already taken and drafted a referral
    And the team's members have not judged that consensus has failed
    When the draft is ready
    Then nothing is taken to the Management Team

  Scenario: A persistent mentor shortfall is reported, not escalated
    Given a mentor shortfall persists against the measure the team has set
    And the team has not failed to reach consensus on it
    When the shortfall is to be taken to the Management Team
    Then it is not escalated
    And it reaches the Management Team through Advancement and transfer reporting

  Scenario: A failed consensus on a new research agenda takes the same route
    Given the Technical Team has not reached consensus on a new research agenda
    When the matter is taken further
    Then the previous agenda stands meanwhile
    And Business Support's consensus facilitation advises first, then Governance gives a new perspective
    And the matter returns to the team, which must agree itself
