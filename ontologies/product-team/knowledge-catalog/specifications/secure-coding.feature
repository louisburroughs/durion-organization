# id: pt:catalog/specification/secure-coding
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/secure-coding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; bss:catalog/policy/security-policies-published-once-for-every-team; bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies; mgmt:catalog/contract/standards-to-product-engineering-approved-standards; pt:catalog/contract/incident-response; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2, 7)
# Roles are from the Product Team graph (accepted, approval round 4a). No security policy content, standard, time or threshold is stated because none is recorded.
# The Product engineer's approval before DevOps rests on Product Development 7.
# Not specified because undecided: whether an interim exception to a security policy can be asked for; where hardening ends and Live
#          product maintenance begins; how rated security-test findings reach Product engineering.
Feature: Secure coding
  Building the product so that it meets the security policies and approved
  standards it must accept.

  # Graph mode reason: "Scanners enforce the rules as code and AI fixes findings; a role approves".
  Scenario: A security change to the product stands only once the Product engineer has approved it
    Given a change to the product has been drafted to meet a published security policy or to harden the product
    And the Product engineer has not approved it
    Then the product is unchanged by the draft
    When the Product engineer approves the change
    And its automated tests pass
    Then the change is passed to DevOps as a release

  # bss policy security-policies-published-once-for-every-team, points 3 and 4; cross-domain contract, error row
  # "The team relies on a draft that is not approved".
  Scenario: The product is built to the published security policies as they are
    Given Security policy & risk has published a security policy that applies to the product
    When a change to the product is checked
    Then it is checked against the published policy as published
    And no version of the policy kept by the team is used
    And a policy that is not yet approved is not treated as binding

  # Product Team domain map, Decisions from review (exceptions to an approved standard); Product Team glossary, "Approved standard".
  Scenario: A change that departs from an approved standard waits for Standards
    Given a drafted security change departs from an approved standard
    And Standards has not granted an exception
    When the change is considered
    Then it does not stand
    And a request for an exception goes to Standards through Architecture and framework selection
    And the team does not decide the exception itself

  # Journey pt:journey/security-incident-product-side, stage 5; rows "SRE | Product engineering | fixes" and
  # "Product engineering | DevOps | releases"; pt:catalog/contract/incident-response, output "Fixes needed during the incident";
  # Product Team decisions-steward-survey.md, Product Development 2.
  Scenario: The product is hardened after a contained security incident and the hardening is deployed in DevOps
    Given a security incident in the product has been contained
    And Incident response has handed the fixes the incident calls for to Product engineering
    And the incident is still open
    When the Product engineer approves the hardening change
    And Security operations & incident response confirms that the change closes the incident's cause
    And its automated tests pass
    Then the change is passed to DevOps as a release
    And Secure coding deploys nothing itself

  # Product Team decisions-steward-survey.md, Product Development 2 ("while open, Security operations confirms a
  # hardening closes the cause before release").
  Scenario: A hardening change Security operations has not confirmed is not released while the incident is open
    Given a security incident in the product is still open
    And the Product engineer has approved a hardening change
    And Security operations & incident response has not confirmed that it closes the incident's cause
    When the change is to be released
    Then it is not passed to DevOps
    And it waits for Security operations & incident response's confirmation

  # Product Team decisions-steward-survey.md, Product Development 2 ("review fixes are built in a new stage through Secure coding").
  Scenario: Fixes found in the joint post-incident review are built through Secure coding
    Given the joint post-incident review of a security incident has found fixes for the product
    When the fixes are built
    Then they are drafted and approved through Secure coding
    And approved fixes whose automated tests pass are passed to DevOps as a release

  # Error bss.not-found.no-security-policy-covers-question ("Take the question to the Security risk architect").
  Scenario: A security question no published policy covers is not answered with an invented rule
    Given a drafted change raises a security question
    And no published security policy covers it
    When the change is checked
    Then no rule is assumed for it
    And the question is taken to Security policy & risk
