# id: bss:catalog/specification/escalation-readiness-guidance
# status: draft
# steward: TBD
# capability: bss:capability/escalation-readiness-guidance
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/consensus-facilitation, stage 6. The capability is a proposal.
# No scenario covers when a failed consensus is a persistent deadlock, which steps apply to a
# matter other than a hiring decision, whether a step is required before an escalation, what
# Coaching & Advice may tell a team about an engagement of only some of its members, what is
# kept of a check, or the Business Support, Technical and Management Teams as the team guided:
# all are open questions in the capability entry.
Feature: Escalation readiness guidance
  A team that cannot reach consensus is helped, at its request,
  to check which resolution steps remain before it escalates to the Management Team.

  Scenario: A team that asks learns which of the named steps remain
    Given a team that cannot reach consensus on a matter has asked which resolution steps remain
    And the team has said which steps it has taken
    When the remaining steps are checked against the steps the recorded sources name
    Then the team learns which of those steps remain
    And whether to take a step and whether to escalate stay the team's own decisions

  Scenario: For a hiring decision, consensus facilitation is named before escalation
    Given a team cannot reach consensus on a hiring decision
    And no facilitated discussion of it has taken place
    When the team asks which resolution steps remain
    Then consensus facilitation is named as a step that remains before escalation to the Management Team

  Scenario: Guidance is never a condition of an escalation
    Given a team that cannot reach consensus on a matter has not asked for guidance
    When the team escalates the matter to the Management Team
    Then nothing waits for guidance
    And no approval from Consensus facilitation & escalation support is needed

  Scenario: The guidance names steps and never what was said
    Given a team has asked which resolution steps remain
    When somebody asks what was said in conflict coaching or in a facilitated discussion
    Then nothing that was said is passed on
    And the guidance names only steps

  Scenario: A team that wants a person is taken up by the Consensus facilitator
    Given a team has asked which resolution steps remain
    When the team asks to talk it through with a person
    Then the Consensus facilitator takes it up
    And the Consensus facilitator decides nothing for the team
