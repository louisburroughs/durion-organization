# id: bss:catalog/specification/consensus-facilitation
# status: draft
# steward: TBD
# capability: bss:capability/consensus-facilitation
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/new-team-self-management-start, stage 5, where the team is a Product Team.
# No scenario covers how a new team comes to be facilitated, what counts as consensus, when a
# facilitation ends, a persistent deadlock on a matter other than hiring, the Business Support
# Team facilitating its own disagreement, or what AI may be given of what the team says: all are
# open questions in the capability entry.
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

  Scenario: A hiring decision goes to consensus facilitation first, then to the Management Team
    Given a team cannot reach consensus on a hiring decision
    When the team asks for consensus facilitation
    Then the discussion is facilitated before the matter is escalated
    And a hiring decision still unresolved after facilitation is escalated to the Management Team
    And the outcome of the escalation only returns the matter to the team, which must reach consensus itself

  Scenario: What is said in a facilitated discussion stays behind the confidentiality wall
    Given a team's discussion has been facilitated
    When somebody outside the facilitation asks what was said
    Then nothing that was said is passed on
    And on escalation the Management Team learns only which steps have been taken

  Scenario: A person facilitates and AI only helps to prepare and to record proposals
    Given a team has asked for help reaching consensus on a decision
    When the Consensus facilitator, with the help of AI, prepares an agenda and a summary of the options
    Then the live discussion is facilitated by the Consensus facilitator
    And AI decides nothing for the team or for the Consensus facilitator
