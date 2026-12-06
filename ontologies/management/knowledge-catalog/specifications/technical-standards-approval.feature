# id: mgmt:catalog/specification/technical-standards-approval
# status: draft
# steward: TBD
# capability: mgmt:capability/technical-standards-approval
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, retirement and exceptions),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard; Retiring an approved standard),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason), tech:catalog/contract/standards-proposal-drafting,
#          bss:catalog/policy/security-policies-published-once-for-every-team
# Not covered, because undecided: who approves (Management Team consensus or the CEO or the CTO) and whether the CTO must agree;
# who is consulted before approval; whether a security standard binds only once approved here; resubmission after a return;
# how a refused retirement reaches the Technical Team; when an approved standard starts to bind.
# See Open questions in capabilities/technical-standards-approval.md.
Feature: Technical standards approval

  Scenario: An approved proposal becomes an approved standard and passes to publication
    Given the Technical Team has submitted a proposed standard or revision that the Standards proposer approved
    And a review of the proposal for conflicts and impact has been prepared
    When the Standards steward approves the proposal
    Then it is an approved standard
    And it passes to Standards publication and versioning

  Scenario: A proposal that is not approved is returned with reasons and binds no team
    Given the Technical Team has submitted a proposed standard or revision
    When the Standards steward does not approve it
    Then it is returned to the Technical Team with reasons
    And it binds no team
    And the approved standards in force are unchanged

  Scenario: A review prepared with AI help is not a decision
    Given a review of a proposal has been prepared with AI help
    And the Standards steward has not decided the proposal
    When the proposal is to be treated as approved or returned
    Then nothing is approved and nothing is returned
    And nothing passes to publication

  Scenario: An approved retirement passes to publication and the standard applies until then
    Given the Technical Team has proposed the retirement of an approved, published standard
    When the Standards steward approves the retirement
    Then the retirement passes to Standards publication and versioning, with any successor it names
    And until the retirement is approved, the standard still applies

  Scenario: Approval changes no published security policy
    Given a proposed standard carries a security policy Security policy & risk has published
    When the proposal is decided in Standards
    Then the published security policy is unchanged
    And Standards keeps no version of the security policy of its own
    And a change to the security policy is for Security policy & risk
