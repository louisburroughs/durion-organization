# id: bss:catalog/specification/security-awareness-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/security-awareness-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Security policy & risk),
#          ontologies/business-support/domain-models/context-map.md (section 2, Data Management &
#          Security to other domains and to Product Teams),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 6),
#          graph node bss:capability/security-awareness-guidance (description and mode reason, candidate)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies,
#        bss:catalog/policy/access-follows-access-policy
# Scope: a new joiner in first-day support (mgmt:journey/workplace-joiner-equipping, stage 6) only.
# Not covered, because undecided: what a joiner must be told on the first day; who gives the guidance at
# the stage; whether a record is kept that a named person received guidance; where a question no
# published policy covers goes next; the content of the security policies. See Open questions in
# capabilities/security-awareness-guidance.md.
Feature: Security awareness guidance

  Scenario: A new joiner's question is answered from the published security policies
    Given a new joiner is in first-day support
    And a published security policy covers the joiner's question
    When the joiner asks how to meet that policy
    Then the joiner receives an explanation drawn from the published policy and approved awareness material
    And the explanation names the policy it explains

  @proposed
  Scenario: Awareness material is used only once the Security risk architect has approved it
    Given new awareness material has been drafted
    And the Security risk architect has not approved it
    When a new joiner is given guidance
    Then the unapproved material is not used
    And only approved awareness material is used

  Scenario: Guidance changes no security policy and grants no access
    Given a published security policy applies to the new joiner's work
    When the joiner asks for the policy to be set aside or for access to be granted
    Then the guidance explains the policy as published
    And no security policy is changed or waived
    And no access is granted

  @proposed
  Scenario: A question no published policy covers is not answered with an invented rule
    Given no published security policy covers the new joiner's question
    When the joiner asks the question
    Then no rule is stated that the published policies do not hold
    And the joiner is told that no published policy covers the question
