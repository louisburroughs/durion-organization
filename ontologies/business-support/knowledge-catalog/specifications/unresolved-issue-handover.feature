# id: bss:catalog/specification/unresolved-issue-handover
# status: accepted
# version: 1.0.0
# steward: bss:role/mediator
# capability: bss:capability/unresolved-issue-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/escalated-deadlock-resolution, stage 4. The capability is a proposal.
# No scenario covers whether the people coached must agree to the hand-over, what the
# hand-over names of the issue, when conflict coaching counts as not having settled a
# matter, or what the Consensus facilitator does on receipt: all are open questions in the
# capability entry. The Business Support Team's own issue is settled (Coaching & Advice 6) and not yet a scenario.
Feature: Unresolved issue handover
  A collective issue that the people could not settle with conflict coaching
  is passed on to consensus facilitation, without what was said.

  Scenario: An unresolved collective issue is passed on without what was said
    Given people have been coached in conflict coaching on a matter
    And the Conflict coach judges that the matter is a collective issue that conflict coaching has not settled
    When the Conflict coach passes the issue on to consensus facilitation
    Then the Consensus facilitator learns that an unresolved collective issue exists
    And nothing that was said in conflict coaching is passed on

  Scenario: The hand-over starts no facilitated discussion and no escalation
    Given an unresolved collective issue has been passed on to consensus facilitation
    When the team has not asked for consensus facilitation
    Then no facilitated discussion is started
    And nothing is escalated to the Management Team
    And whether to ask for facilitation and whether to escalate stay the team's own decisions

  Scenario: A disagreement that is not a collective issue is not passed on
    Given people have been coached in conflict coaching on a matter
    When the Conflict coach judges that the matter is a disagreement between people and not a collective issue
    Then nothing is passed on to consensus facilitation

  Scenario: What was said stays behind the confidentiality wall after the hand-over
    Given an unresolved collective issue has been passed on to consensus facilitation
    When the Consensus facilitator or anybody else asks what was said in conflict coaching
    Then nothing that was said is passed on
