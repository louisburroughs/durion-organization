# id: bss:catalog/specification/policy-non-conformance-handling
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/policy-non-conformance-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security),
#          ontologies/business-support/domain-models/context-map.md (section 2, Conformist row; section 4, "security risk"),
#          ontologies/business-support/domain-models/journey-map.md (Assessing security risk, stage 4; Handling a team that
#          cannot yet meet a security or privacy policy),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/knowledge-catalog/glossary.md ("Draft security policy"),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
# rules: bss:catalog/policy/security-policies-published-once-for-every-team,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/one-exception-route-for-security-and-privacy-policies
# Not covered, because undecided: the risk appetite and which policies allow an exception; what follows a vendor's non-conformance; which rated risks count as a shortfall; how a team's report
# reaches Security policy & risk; the rating scale. See Open questions in capabilities/policy-non-conformance-handling.md.
Feature: Policy non-conformance handling
  Where a team cannot yet meet a security or privacy policy, the shortfall is recorded, the risk it leaves open is
  assessed, and a path to meeting the policy is worked out with the team.

  Scenario: A team's shortfall is recorded and a path to meeting the policy is agreed with the team
    Given a team cannot yet meet a published security policy
    And the shortfall has been reported or found by monitoring or testing
    When the shortfall is recorded and the risk it leaves open has been assessed
    And the Security risk architect has worked out with the team a path to meeting the policy
    Then the shortfall, the risk left open and the agreed path are recorded
    And the team carries out the agreed path with Business Support's help
    And the shortfall is followed up until the policy is met

  Scenario: Recording a shortfall does not set the policy aside
    Given a team's shortfall against a published security policy has been recorded
    And a path to meeting the policy has been agreed with the team
    When the team asks which policy applies to it meanwhile
    Then the published policy still applies to the team as published
    And the record of the shortfall is not given to the team as an exception

  Scenario: A gap against a draft policy is not recorded as a non-conformance
    Given a security policy has been drafted and has not been approved
    When a team is found not to meet the draft
    Then no shortfall is recorded against it
    And the team is held only to the published policies

  Scenario: A shortfall against a privacy requirement is assessed with the Privacy officer
    Given a team cannot yet meet a published privacy requirement
    When the risk the shortfall leaves open is assessed
    Then the Privacy officer takes part in the assessment
    And the path to meeting the requirement is worked out with the team as for a security policy

  @proposed
  Scenario: The open risk reaches Enterprise risk only as an approved assessment
    Given a team's shortfall has been recorded and the risk it leaves open has been rated
    When the Security risk architect has approved the assessment of that risk
    Then the open risk is passed to Enterprise risk
    And no open risk is passed to Enterprise risk from an assessment that has not been approved

  Scenario: The owning team accepts a security risk only within the appetite, in writing and for a limited time
    Given a team's shortfall against a published security policy has been recorded
    And the policy allows an exception
    When the owning team accepts the risk instead of fixing it
    Then the acceptance is recorded in Security policy & risk only if it is within the risk appetite, in writing and time-limited
    And a risk above the risk appetite is accepted by nobody and the shortfall stays open

  Scenario: A team that cannot meet a security policy asks for an exception, and a legal obligation is not excepted
    Given a team cannot meet a published security policy
    When the team asks Security policy & risk for an exception
    Then the request is taken as an exception request in Security policy & risk
    And the published policy applies to the team meanwhile
    But a legal obligation is not excepted here

  # Escalation path: The Board, 10 December 2026 (open-register-3/REVISIT.md, E-0 to E-3); it supersedes "then Governance".
  Scenario: An agreed path that is not followed goes to consensus facilitation, then to the Management Team for a decision
    Given a path to meeting a published security policy has been agreed with a team
    When the team does not follow it
    Then the matter goes to consensus facilitation
    And if it is not resolved there, the team's Consensus facilitator sends it to the Management Team for a decision
    And the Management Team's decision binds the team
    And the published policy keeps binding the team throughout
