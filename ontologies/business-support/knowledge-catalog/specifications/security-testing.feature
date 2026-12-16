# id: bss:catalog/specification/security-testing
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/security-testing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security policy & risk),
#          ontologies/business-support/domain-models/context-map.md (sections 2 and 3),
#          ontologies/business-support/domain-models/journey-map.md (Testing Durion's security independently),
#          ontologies/management/domain-models/journey-map.md (Gaining and keeping a certification, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode reason, relates_to edges),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)
# rules: bss:catalog/policy/procurement-advice-is-advisory, mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: who buys a test; the rating scale; what a
# certification standard requires of testing; how findings or a readiness result reach a Product Team, the Technical
# Team or the Management Team. See Open questions in capabilities/security-testing.md.
Feature: Security testing
  Independent security tests of Durion's systems and products are arranged, and their findings become rated risks
  for the owning team to treat.

  @proposed
  Scenario: An outside tester receives a test scope only once the Security risk architect has approved it
    Given a security test of a product or system has fallen due or been called for
    And a scope for the test has been proposed
    When the Security risk architect has approved the scope
    Then the approved scope is handed to the outside tester engaged for the test
    And nothing was handed to the tester before the approval

  Scenario: Rated findings are passed on once the Security risk architect has approved them
    Given the outside tester has returned the findings of a test
    And the findings have been rated
    When the Security risk architect has approved the rated findings
    Then the rated findings are passed to the owning team to treat
    And they are passed to Security operations & incident response to be tracked alongside known vulnerabilities

  @proposed
  Scenario: Findings that are not approved are relied on by nobody
    Given the outside tester has returned the findings of a test
    And the Security risk architect has not approved their ratings
    When an owning team or a readiness assessment asks for the results of the test
    Then no rating from the unapproved findings is given
    And nothing from them is tracked as a rated finding

  Scenario: Security testing fixes no finding and buys nothing
    Given rated findings of a test have been approved
    When the findings concern a product or one of the corporation's own systems
    Then fixing them sits with the owning team: the Product Team for its product, Workplace technology & support for the corporation's own systems
    And security testing has changed no product or system and has bought or signed nothing
