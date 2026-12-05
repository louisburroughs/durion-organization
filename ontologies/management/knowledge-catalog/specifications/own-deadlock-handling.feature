# id: mgmt:catalog/specification/own-deadlock-handling
# status: draft
# steward: TBD
# capability: mgmt:capability/own-deadlock-handling
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Consensus decisions & escalation; Decisions from review:
#          "How are the Management Team's own deadlocks resolved?"; 5 December 2026, "When a hiring decision has gone
#          through consensus facilitation and escalation, does the outcome count as the team's own decision?"),
#          ontologies/management/domain-models/journey-map.md (mgmt-own-deadlock stages 1 to 4; escalated-deadlock-resolution stage 6),
#          ontologies/business-support/domain-models/domain-map.md (Consensus facilitation & escalation support)
# rules: pt:catalog/invariant/consensus-not-voting (extended to the Management Team by its domain map). The route itself
#        rests on the recorded decision; no policy in a catalog states it.
# Not covered, because undecided: when a failed consensus counts as a deadlock; which of the CEO or the CTO decides a given
# matter, and which matters are weighty enough; a deadlock the decider is party to; whether, outside hiring, the decision
# stands without the team's consensus; what happens when the team still cannot reach consensus after direction.
# See Open questions in capabilities/own-deadlock-handling.md.
Feature: Own-deadlock handling
  Recognizing when the Management Team cannot reach consensus, taking the matter first to Business Support for coaching
  through it, and, if that does not resolve it, to the CEO or the CTO to decide.

  Scenario: A deadlock goes first to Business Support for coaching
    Given the Management Team has not reached consensus on one of its own decisions
    When the Management Team consensus facilitator recognizes the deadlock
    Then the matter is taken to Business Support for coaching through it
    And the matter is not taken to the CEO or the CTO before that coaching
    And no vote or tie-breaker settles the matter

  Scenario: The team resolves the matter itself after coaching
    Given a deadlocked matter has been taken to Business Support for coaching
    When the Management Team reaches consensus on the matter
    Then the matter is a decision of the team
    And the matter is not referred to the CEO or the CTO

  Scenario: A matter coaching has not resolved goes to the CEO or the CTO to decide
    Given a deadlocked matter has been coached by Business Support
    And the coaching has not resolved it
    When the matter is referred onward
    Then it goes to the CEO or the CTO to decide
    And the referral carries the steps already taken
    And the referral carries no content of the coaching

  Scenario: On a hiring decision the CEO's or the CTO's decision is direction to the team
    Given the deadlocked matter is the decision to open a vacancy or the selection of a new member
    And coaching by Business Support has not resolved it
    When the CEO or the CTO decides on the deadlock
    Then what they decide is direction to the team
    And no vacancy is opened and no candidate is selected until the team itself reaches consensus

  Scenario: Another team's deadlock is not handled as the Management Team's own
    Given a Product, Business Support or Technical Team has escalated a matter it cannot decide by consensus
    When the matter reaches the Management Team
    Then it is resolved in Governance as an escalated deadlock
    And this route applies only if the Management Team itself cannot reach consensus on a decision of its own
