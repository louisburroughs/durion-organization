# id: bss:catalog/specification/consensus-facilitation
# status: accepted
# version: 1.0.0
# steward: bss:role/consensus-facilitator
# capability: bss:capability/consensus-facilitation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/new-team-self-management-start, stage 5, where the team is a Product Team.
# Who may ask, how a request arrives and closes, the route for every matter, the order against
# first TMLUs and the Business Support Team's own case follow the steward survey, Coaching &
# Advice 1 to 6. A first TMLU not agreed after a transfer follows Team Management 6, with the route after facilitation replaced by E-0 to E-2 and K-05, a data
# owner's request follows Data Management & Security 16, and the offer of a check of remaining
# steps follows the Product Team's Management 11. No scenario covers what counts as consensus,
# what else is kept of a facilitation, or what AI may be given of what the team says: all are
# open questions in the capability entry. No persistent-deadlock criterion applies: any member
# may escalate once facilitation has failed (Conflict 4; second confirmation cycle, Q-045).
Feature: Consensus facilitation
  A team's discussion is facilitated, at its request,
  so that it can reach its own consensus decision.

  Scenario: A team that asks is facilitated and reaches its own consensus decision
    Given a team has asked for help reaching consensus on a decision
    When the Consensus facilitator facilitates the team's discussion
    And the team reaches consensus
    Then the decision is the team's own
    And the Consensus facilitator decides nothing for the team

  Scenario: A facilitated discussion without consensus leaves the matter undecided
    Given the Consensus facilitator is facilitating a team's discussion
    When the team does not reach consensus
    Then the matter is not a decision of the team
    And no vote and no tie-breaker settles it
    And the Consensus facilitator does not settle it

  # The Board, 10 December 2026 (E-0 to E-3, open-register-3/REVISIT.md): after facilitation the
  # Management Team decides; binding only on a decision that belongs to the team, after the team and facilitation have both failed (not on a hiring decision). Supersedes "escalation to Governance;
  # the outcome only returns the matter to the team". P-17 (bss3-064): no test of when a team is stuck.
  Scenario: A matter the team cannot settle goes to consensus facilitation first, then to the Management Team for a decision
    Given a team other than the Management Team cannot reach consensus on a matter
    When the team asks for consensus facilitation
    Then the discussion is facilitated before the matter is escalated
    And a matter still unresolved after facilitation is sent by the team's own Consensus facilitator to the Management Team for a decision
    And Business Support sends nothing and approves nothing
    And the Management Team's decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself)
    And the team does not send the matter to the board of directors itself

  Scenario: Business Support checks only that facilitation took place before a member escalates
    Given a team's facilitated discussion has ended without consensus
    When any member says the team is still stuck and wants to escalate
    Then the member may escalate on the team's own statement
    And Business Support checks only that facilitation took place
    And no test of how stuck the team is applies

  Scenario: Any member may ask alone
    Given one member of a team asks for consensus facilitation through the team's own request
    And the rest of the team has not agreed to ask
    When the request reaches Consensus facilitation & escalation support through Service request intake
    Then the request is taken up
    And no agreement of the team is needed to ask

  Scenario: A new team is offered facilitation and accepts it by asking
    Given a Product Team has just been formed
    And its members do not yet have their first TMLUs
    When facilitation of its first consensus decisions is offered at start-up
    Then the team is facilitated only once it asks
    And nothing waits for the team's first TMLUs

  Scenario: Business Support reports when its help ends
    Given a team's discussion has been facilitated at its request
    When the facilitation ends
    Then Business Support reports to the team that its help has ended, so that the team's record of the request closes
    And the report carries only the request reference, no coaching content and no outcome
    And whether the team reached consensus is not noted in Business Support
    And the team's own decision does not wait for the report

  Scenario: The Business Support Team's own disagreement is facilitated by a member not party to it
    Given the Business Support Team cannot reach consensus on a matter
    When it asks for consensus facilitation
    Then a Coaching & Advice member who is not party to the matter steps outside the debate and helps the team reach consensus
    And that member takes no side on the matter
    And if facilitation does not bring consensus, the matter goes to the Management Team for a decision

  Scenario: A first TMLU a transferred member and the team cannot agree is helped to consensus by a member outside the debate
    Given a member has transferred into a team
    And the member and the team cannot agree the member's first TMLU
    When the team asks for help
    Then a Coaching & Advice member who steps outside the debate helps the team reach consensus, taking no side
    And a first TMLU still not agreed goes to the Management Team for a decision
    And that decision does not set the member's TMLU, which is not agreed until the member agrees
    And the transfer stands

  Scenario: A data owner asks for facilitation on a data problem it has not fixed
    Given Data governance & stewardship reports a data quality problem that stays open
    And the team that owns the data asks for facilitation on it
    When the request reaches Consensus facilitation & escalation support
    Then the owning team's discussion is facilitated so that it can reach its own decision
    And nothing is facilitated on the problem unless the owner asks

  Scenario: After a failed facilitation the check of remaining steps may be offered
    Given a team's facilitated discussion has ended without consensus
    When the facilitation ends
    Then the Consensus facilitator may offer the team the check of the steps that remain before escalation
    And the check is guidance, never a condition of escalation

  Scenario: What is said in a facilitated discussion stays behind the confidentiality wall
    Given a team's discussion has been facilitated
    When somebody outside the facilitation asks what was said
    Then nothing that was said is passed on
    And on escalation the Management Team learns only which steps have been taken

  @proposed
  Scenario: A person facilitates and AI only helps to prepare and to record proposals
    Given a team has asked for help reaching consensus on a decision
    When the Consensus facilitator, with the help of AI, prepares an agenda and a summary of the options
    Then the live discussion is facilitated by the Consensus facilitator
    And AI decides nothing for the team or for the Consensus facilitator
