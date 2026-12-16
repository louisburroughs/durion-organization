# id: tech:catalog/specification/escalation-to-management
# status: accepted
# version: 1.0.0
# steward: tech:role/consensus-facilitator
# capability: tech:capability/escalation-to-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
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
#          after Business Support's consensus facilitation the matter goes to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) except on a hiring decision,
#          where it is input (K-03) and the team must still reach consensus; a team never sends a matter to the board of directors; the Consensus
#          facilitator sends the matter and records the decision (R-55). They supersede tech-066 and Q-086/Q-087 (the team sending
#          a matter to the board of directors) and the outcome being direction on every matter (Team Management 3 as worded).
# No separate criteria for a persistent deadlock: any member may escalate once facilitation has failed
#          (Management Strategy & Governance 7; second confirmation cycle, Q-045).
# Fourth open register, 11 December 2026 (ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md):
#          tech4-045 (the team's facilitation request record, closed by help ended), bss4-059 and C54 (The board of directors' answer
#          on the Management Team's referral, recorded apart), P-09 (notice that a matter has stalled), R-12.
# See Open questions in capabilities/escalation-to-management.md.
Feature: Escalation to Management
  Taking issues the Technical Team cannot resolve by consensus to the Management Team for resolution.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the Technical Team has sought consensus on an issue and has not reached it
    And Business Support's consensus facilitation has also failed to bring consensus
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

  Scenario: The Management Team's input on a hiring decision goes back to the team
    Given a hiring decision of the Technical Team has been escalated to the Management Team
    When the Management Team decides
    Then the Consensus facilitator records the Management Team's decision, kept apart from the team's own consensus
    And the matter goes back to the team with the Management Team's input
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
    Then it goes to Business Support's consensus facilitation, then to the Management Team for a decision
    And the Management Team's decision binds the team once the team and facilitation have both failed

  Scenario: The Management Team's decision on a decision that belongs to the team binds the team
    Given a decision that belongs to the Technical Team, and is not a hiring decision, has been escalated after the team and Business Support's facilitation both failed to reach consensus
    When the Management Team decides
    Then the Consensus facilitator records the Management Team's decision, kept apart from the team's own consensus
    And the decision binds the team

  Scenario: A team never sends a matter to the board of directors
    Given a matter of the Technical Team has been escalated to the Management Team
    When the team considers taking the matter further
    Then the team sends nothing to the board of directors
    And the board of directors weighs in only if the Management Team itself cannot reach consensus
    And that referral is recorded on the Management side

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
    And Business Support's consensus facilitation advises first
    And if facilitation also fails, the Management Team decides, and its decision binds the team (The Board, K-03)

  Scenario: Help ended closes the team's facilitation request even when facilitation succeeds
    Given the team asked Business Support for consensus facilitation and recorded the request with its reference
    And the team reached consensus with that help
    When Business Support's notice that help has ended arrives
    Then the Consensus facilitator closes the team's record of the request
    And nothing is escalated
    And the record holds no outcome and nothing said in facilitation

  @proposed
  Scenario: Help ended for a request the team has no record of closes nothing
    Given the team has no record of a facilitation request with a given reference
    When a notice that help has ended arrives for that reference
    Then nothing is closed
    And the Consensus facilitator checks the reference with Business Support

  Scenario: Help ended is never a precondition of the team's own decision
    Given the team asked for consensus facilitation on a matter
    And no notice that help has ended has arrived
    When the team's members reach consensus on the matter
    Then the team's decision stands

  Scenario: The board of directors' answer on the Management Team's referral is recorded apart
    Given a matter of the Technical Team that belongs to the team has been escalated to the Management Team
    And the Management Team could not agree and referred the matter to the board of directors
    When the board of directors' answer comes back to the team
    Then the Consensus facilitator records it as "The board of directors' answer, given on the Management Team's referral"
    And it is kept apart from the team's own consensus
    And it binds the team, except on a hiring decision, where it is input and the matter goes back to the team

  Scenario: A notice that a matter has stalled is not a decision
    Given a matter of the Technical Team has been escalated to the Management Team
    And the Management Team has not decided it within 10 working days
    When the notice that the matter has stalled reaches the team
    Then the Consensus facilitator records that the matter has stalled and at which step
    And the matter stays undecided in the team
