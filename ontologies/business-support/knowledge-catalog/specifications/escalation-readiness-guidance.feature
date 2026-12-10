# id: bss:catalog/specification/escalation-readiness-guidance
# status: draft
# steward: TBD
# capability: bss:capability/escalation-readiness-guidance
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/consensus-facilitation, stage 6. The capability is kept (steward
# survey, Coaching & Advice 1). The route for every matter (consensus facilitation, then
# escalation to Governance) and what is told of an engagement (Coaching & Advice 2) are decided.
# Who may ask, and the offer after a failed facilitation, follow the Product Team's steward
# survey, Management 11.
# No scenario covers what is kept of a check, or the Business Support, Technical and Management
# Teams as the team guided: both are open questions in the capability entry. No
# persistent-deadlock criterion applies: the team's own statement that it cannot reach consensus
# is taken (Conflict 4; second confirmation cycle, Q-045).
# The wording on direct discussion follows ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4).
Feature: Escalation readiness guidance
  A team that cannot reach consensus is helped, at its request,
  to check which resolution steps remain before it escalates to the Management Team.

  Scenario: Any member may ask for the check, and the facilitator may offer it after a failed facilitation
    Given a team's facilitated discussion has ended without consensus
    When the Consensus facilitator offers the check of remaining steps, or one member asks for it alone through the team's own request
    Then the check is given once the team or the member takes it up
    And the team's agreement is not needed for one member to ask

  Scenario: A team that asks learns which of the named steps remain
    Given a team that cannot reach consensus on a matter has asked which resolution steps remain
    And the team has said which steps it has taken
    When the remaining steps are checked against the steps the recorded sources name
    Then the team learns which of those steps remain
    And whether to take a step and whether to escalate stay the team's own decisions

  Scenario: For any matter, consensus facilitation is named before escalation
    Given a team cannot reach consensus on a matter
    And no facilitated discussion of it has taken place
    When the team asks which resolution steps remain
    Then consensus facilitation is named as the step that remains before escalation to Governance
    And the guidance blocks nothing

  Scenario: Other earlier steps are information only
    Given a team cannot reach consensus on a matter
    And the team says it has not had direct discussion, renegotiation or conflict coaching on it
    When the team asks which resolution steps remain
    Then those steps may be named as information
    And none of them is presented as required before escalation

  Scenario: A fact about an engagement of some members is not told to the team
    Given some of a team's members have had conflict coaching on a matter
    And the matter has not been escalated
    When the team asks which resolution steps remain
    Then the guidance uses only the steps the team says it has taken
    And nothing Coaching & Advice holds about the engagement is told to the team

  Scenario: Governance expects direct discussion and Business Support does not verify it
    Given a team cannot reach consensus on a matter
    And the team asks which resolution steps remain
    When the guidance names direct discussion
    Then it says that Governance expects direct discussion and that Business Support does not verify it
    And no escalation is blocked for want of direct discussion
    And consensus facilitation is the only step named as required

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
