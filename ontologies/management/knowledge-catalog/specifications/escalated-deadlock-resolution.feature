# id: mgmt:catalog/specification/escalated-deadlock-resolution
# status: draft
# steward: TBD
# capability: mgmt:capability/escalated-deadlock-resolution
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, 5 December 2026),
#          ontologies/management/domain-models/context-map.md (Product Teams, Business Support Team and
#          Technical Team rows to Governance),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, "What is shared on escalation?")
# rules: mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Not covered, because undecided: what the outcome is for the team when the matter is not a hiring
# decision; which role gives the resolution and whether it is the Management Team's consensus; the
# criteria for persistent deadlock and the escalation procedure; how a personal stake is handled; a team
# that resolves the matter itself after escalating, or still cannot after the matter is returned.
# The last scenario rests on the capability's candidate mode (human-only).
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

  Scenario: A hiring decision is taken up only after consensus facilitation
    Given a team has not reached consensus on a hiring decision
    And Business Support's consensus facilitation has not been tried on it
    When the hiring decision is brought to the Management Team
    Then the hiring decision is not taken up for resolution
    And the hiring decision stays undecided in the team

  Scenario: The outcome of an escalated hiring decision is direction to the team
    Given a team has escalated a hiring decision after consensus facilitation
    When the escalated decision is resolved in Governance
    Then the outcome is returned to the team as direction
    And the team must reach consensus itself before anything proceeds
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  Scenario: A summary of the steps already taken is not a resolution
    Given a summary of the steps already taken has been prepared for an escalated decision
    And no person holding an accountable role has given a resolution
    When the outcome of the escalation is asked for
    Then the summary is not given as the outcome
    And nothing is returned to the team as a resolution
