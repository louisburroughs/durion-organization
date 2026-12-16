# id: mgmt:catalog/specification/board-membership-changes
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/board-membership-changes
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, board membership changes),
#          ontologies/management/domain-models/context-map.md (Existing investor relations to Governance),
#          ontologies/management/domain-models/journey-map.md (Changing the board's membership; Raising capital from new investors)
# rules: mgmt:catalog/policy/board-membership-changes-sit-in-governance
# Not covered, because undecided: how a change is approved (board resolution, shareholder vote or investor
# agreement); the board's size, nomination rights and grounds for removal; what the check of a nominee against
# the conflict-of-interest rule tests and what a finding does. See Open questions in capabilities/board-membership-changes.md.
Feature: Board membership changes

  Scenario: An investors' board nomination is taken up as a proposed change
    Given Existing investor relations has passed on the investors' board nomination
    When the nomination is received in Governance
    Then a change to the board's membership is proposed for that nomination
    And the register of directors is unchanged

  Scenario: A change that is not decided leaves the register of directors unchanged
    Given a change to the board's membership is proposed
    And no decision on the change is recorded
    When the change is put forward for the register of directors
    Then the register of directors is unchanged

  @proposed
  Scenario: A decided change reaches the register of directors on the Corporate secretary's approval
    Given a decision on a change to the board's membership is recorded
    And the resolution and the register update have been prepared
    When the Corporate secretary approves what was prepared
    Then the change is recorded in the register of directors
    And the board's membership is current

  Scenario: Preparing a change does not choose who sits on the board
    Given a change to the board's membership is proposed
    When the resolution and the register update are prepared
    Then the choice of who sits remains with those who decide the board's membership
    And no nominee is put in another nominee's place
