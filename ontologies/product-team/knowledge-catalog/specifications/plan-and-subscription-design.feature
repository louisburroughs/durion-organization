# id: pt:catalog/specification/plan-and-subscription-design
# status: draft
# steward: TBD
# capability: pt:capability/plan-and-subscription-design
# sources: ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; Decisions from review,
#          record of promised service levels), ontologies/product-team/domain-models/journey-map.md
#          (Introducing or changing prices and plans, stages 2 and 5), ontologies/product-team/knowledge-graph/graph.yaml
# rules: pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit,
#        pt:catalog/policy/team-keeps-its-customer-contract-register, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what a plan definition must hold; who confirms a service level can be kept;
# a plan changed or withdrawn while customers subscribe to it.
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

  Scenario: The team agrees its plans
    Given the Pricing steward has drafted plan definitions
    When the team agrees them by consensus
    Then they are the product's plans

  Scenario: Promised service levels are read from the contract register
    Given customers hold service levels promised in confirmed entries of the customer contract register
    When plans and their service levels are designed
    Then the promised service levels are read from the register
    And plan design keeps no record of its own of what was promised
