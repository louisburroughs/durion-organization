# id: tech:catalog/specification/security-policy-incorporation
# status: accepted
# version: 1.0.0
# steward: tech:role/standards-proposer
# capability: tech:capability/security-policy-incorporation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technical standards; scope decision "Security,
#          identity & compliance"; Decisions from review, "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md ("security policies"),
#          bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies,
#          bss:catalog/policy/security-policies-published-once-for-every-team,
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, owner),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
# rules: bss:catalog/policy/security-policies-published-once-for-every-team,
#        tech:catalog/policy/engineering-principles-security (EP-SEC-11),
#        tech:catalog/policy/engineering-principles-user-experience (EP-UX-12)
# Not covered, because it sits elsewhere: the permission-mapping check of a generator version, in MCP tool
# generation (AI & Agent Engineering 3; Q-119, 10 December 2026: this capability leaves stage 3 of
# tech:journey/mcp-generator-release). Not covered, because undecided:
# how privacy requirements reach Technical standards; what happens when an incorporated policy is revised or
# retired; whether a security standard binds before it is incorporated. See Open questions in
# capabilities/security-policy-incorporation.md.
Feature: Security policy incorporation

  Scenario: A published security policy is carried into a proposed standard once the Standards proposer confirms it
    Given a security policy that bears on a technical standard being proposed has been published in Security policy & risk
    And its clauses have been mapped into the draft standard with AI help
    When the Standards proposer confirms that nothing in the published policy was lost or altered
    Then the draft standard carries the policy and continues as a proposal to Standards

  @proposed
  Scenario: A mapping that loses or alters the policy goes nowhere
    Given the clauses of a published security policy have been mapped into a draft standard with AI help
    When the Standards proposer finds that something in the policy was lost or altered, or has not confirmed the mapping
    Then the mapping is not carried into the proposal
    And the published policy is unchanged

  Scenario: Only a published policy is built into a standard
    Given a security policy is still a draft in Security policy & risk
    When it is to be built into a proposed standard
    Then it is not incorporated
    And only published policies are used

  Scenario: No version of a policy is kept in Technical standards and no policy is changed
    Given a published security policy is being built into a proposed standard
    When the draft standard would weaken, extend or restate the policy differently
    Then the policy is not changed
    And a change to the policy is a matter for Security policy & risk, not for Technical standards

  Scenario: The proposal binds no team until it is approved in Standards
    Given a proposed standard carries an incorporated security policy
    When the proposal has not been approved in Standards
    Then the proposal binds no team
    And the published security policy still applies to every team as Business Support's policy
