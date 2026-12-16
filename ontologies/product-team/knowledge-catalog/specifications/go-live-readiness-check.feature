# id: pt:catalog/specification/go-live-readiness-check
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/go-live-readiness-check
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-043); ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-042)
# Roles are from the graphs (accepted, approval round 4a). The approving role is the Delivery engineer, not the role that ran the check (third open register, R-35, 10 December 2026).
# That the checks run automatically and a role approves the go-live rests on the mode decided in the open register (pt-043): AI-led and human-approved, deterministic secondary.
# Not specified because undecided: what the approved backup and recovery requirements say; where the team's own recorded targets are kept.
Feature: Go-live readiness check
  Checking, before a product serves its first customers, that a recovery
  rehearsal has passed and that monitoring works.

  # Product Development 6; pt-043 (the checks run automatically).
  Scenario: The checks run without anyone's approval
    Given a product is about to serve its first customers
    When the go-live readiness check is run
    Then it is checked whether a recovery rehearsal has been recorded as met
    And it is checked whether the product's monitoring is working
    And the result is drafted for approval

  # pt-043: a role approves the go-live; R-35: the Delivery engineer, not the role that ran the check.
  Scenario: The product serves its first customers only once the role has approved the go-live
    Given both checks have passed
    And the go-live has not been approved
    Then the product does not serve its first customers
    When the Delivery engineer, who did not run the check, approves the go-live
    Then the product may serve its first customers

  # Product Development 6.
  Scenario: A product without a passed recovery rehearsal is not ready
    Given a product is about to serve its first customers
    And no rehearsal of its recovery has been recorded as met
    When the go-live readiness check is made
    Then the product is not ready to serve its first customers

  # Product Development 6.
  Scenario: A product without working monitoring is not ready
    Given a product is about to serve its first customers
    And its monitoring is not working
    When the go-live readiness check is made
    Then the product is not ready to serve its first customers

  # Product Development 6: approved requirements, or until then the team's recorded targets.
  Scenario: The check is made against the approved requirements or, until then, the team's recorded targets
    Given no backup and recovery requirements have been approved
    And the team has recorded its own recovery targets
    When the go-live readiness check is made
    Then the rehearsal is checked against the team's recorded targets

  Scenario: Neither approved requirements nor recorded targets leave nothing to check against
    Given no backup and recovery requirements have been approved
    And the team has recorded no recovery targets
    When the go-live readiness check is made
    Then the product is not ready to serve its first customers

  # pt-043.
  Scenario: A declined go-live does not stand
    Given both checks have passed
    When the role declines the go-live
    Then the product does not serve its first customers
    And a declined go-live does not turn a failed check into a passed one
