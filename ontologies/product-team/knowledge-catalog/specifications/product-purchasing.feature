# id: pt:catalog/specification/product-purchasing
# status: draft
# steward: TBD
# capability: pt:capability/product-purchasing
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; mgmt:catalog/policy/corporate-buying-sits-in-procurement; bss:catalog/policy/procurement-advice-is-advisory
# Roles are candidates from the graph. No amount or limit value is stated because none is recorded.
# Not specified because undecided: what follows above the outside-buying limit; whether an order needs the
#          team's consensus; which buys may be placed without a person; whether a contract must be signed
#          before an order; ordering under a contract with a vendor every product depends on.
Feature: Product purchasing
  Selecting and ordering goods and outside services for the product within the
  team's buying limits and budget.

  # Journey: bss:journey/recruiting-partner-engagement, stage 6; graph mode (candidate)
  Scenario: An order within the limit and the budget is placed once it is approved
    Given the Product Team needs a good or an outside service for its product
    And the purchase is within the published outside-buying limit
    And the Team finance steward has confirmed the purchase fits the team budget
    When the Team purchasing coordinator approves the drafted order
    Then the order is placed with the supplier
    And the order is recorded for submission for payment

  # Graph mode reason: "spending commits the team" (candidate)
  Scenario: A drafted order commits nothing until it is approved
    Given an order has been drafted for the Product Team
    And the Team purchasing coordinator has not approved it
    Then no order is placed with the supplier
    And the team is committed to no spend

  Scenario: An order the Team purchasing coordinator declines does not stand
    Given an order has been drafted for the Product Team
    When the Team purchasing coordinator declines it
    Then no order is placed with the supplier
    And the drafted order does not stand

  # Context-map row: Team budget & P&L to Purchasing & outside services, "spend within budget"
  Scenario: A purchase that does not fit the team budget is not ordered
    Given an order has been drafted for the Product Team
    And the purchase does not fit the team budget
    Then no order is placed with the supplier

  # Rules: bss policies/procurement-advice-is-advisory; mgmt policies/corporate-buying-sits-in-procurement, point 2
  Scenario: Sourcing advice leaves the choice of supplier with the team
    Given the Business Support Team has given the Product Team sourcing and vendor advice
    When the Product Team chooses a supplier the advice did not favour
    Then the order is the team's own to place within its limits
    And the Business Support Team neither approves nor refuses the purchase
    And the order is not placed in Procurement
