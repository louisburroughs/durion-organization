# id: pt:catalog/specification/plan-and-subscription-design
# status: accepted
# version: 1.0.0
# steward: pt:role/pricing-steward
# capability: pt:capability/plan-and-subscription-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; Decisions from review,
#          record of promised service levels), ontologies/product-team/domain-models/journey-map.md
#          (Introducing or changing prices and plans, stages 2 and 5), ontologies/product-team/knowledge-graph/graph.yaml,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6, 14),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit,
#        pt:catalog/policy/team-keeps-its-customer-contract-register, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what a plan definition must hold. What SRE's confirmation records is settled
#        (open register 2 pt2-032) and specified in plan-service-level-confirmation (Product Development).
# See Open questions in capabilities/plan-and-subscription-design.md.
Feature: Plan and subscription design

  Scenario: A plan states what it includes and the service levels it offers
    Given new or revised plans are called for
    When the Pricing steward defines a plan
    Then the plan definition states what the plan includes
    And it states the service levels and guarantees the plan offers

  Scenario: A drafted plan is not the product's plan until the team has agreed it
    Given the Pricing steward has drafted a plan definition
    And the team has not agreed it
    When the product's plans are asked for
    Then the draft is not given as one of the product's plans

  Scenario: A plan's service levels are confirmed in SRE before the team agrees it
    Given the Pricing steward has drafted a plan definition
    And it has not been confirmed in SRE that the service levels it offers can be kept
    When the plan is put to the team for agreement
    Then the team does not agree it yet
    And the draft is not the product's plan

  Scenario: The team agrees its plans
    Given the Pricing steward has drafted plan definitions
    And it has been confirmed in SRE that the service levels they offer can be kept
    When the team agrees them by consensus
    Then they are the product's plans

  Scenario: A changed plan leaves existing customers on their terms until renewal
    Given the team has agreed a change to a plan, or withdrawn it
    And customers subscribe to the plan
    When the change stands
    Then the customers keep their terms until renewal
    And they are told and moved at renewal from Customer success & accounts

  Scenario: Promised service levels are read from the contract register
    Given customers hold service levels promised in confirmed entries of the customer contract register
    When plans and their service levels are designed
    Then the promised service levels are read from the register
    And plan design keeps no record of its own of what was promised
