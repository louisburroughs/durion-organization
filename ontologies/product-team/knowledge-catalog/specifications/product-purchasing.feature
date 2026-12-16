# id: pt:catalog/specification/product-purchasing
# status: accepted
# version: 1.0.0
# steward: pt:role/team-purchasing-coordinator
# capability: pt:capability/product-purchasing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; mgmt:catalog/policy/corporate-buying-sits-in-procurement; bss:catalog/policy/procurement-advice-is-advisory; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13); ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3); ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15); ontologies/product-team/domain-models/decisions-steward-survey.md (pt4-052)
# Roles are from the graph, accepted in approval round 4a. No amount or limit value is stated because none is recorded.
# Decided 7 December 2026 (steward survey, Finance 7, 11 and 13): nothing commits spend until the agreed budget holds it;
#          one check of each limit against the service catalog, above it the Management Team decides; shared vendors first.
# Decided 9 December 2026 (open register, ontologies/management/domain-models/reviews/open-register/FINAL-SET.md, pt-084 and pt-085):
#          ordering under a shared vendor's contract goes through Procurement; licence advice is never a precondition.
# Decided 10 December 2026 (open register 2, ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md, pt2-018):
#          the adoption is read from the product's shipped-component record; this capability sends no adoption output.
#          Work row pt2-026 (register-product-team.md): the approved order under a shared contract is passed to Procurement.
# Not specified because undecided: whether an order needs the team's consensus; which buys may be placed without a
#          person; whether a contract must be signed before an order.
# Decided 10 December 2026 (C-15): Governance decides an above-limit purchase in mgmt:capability/above-limit-purchase-decision.
Feature: Product purchasing
  Selecting and ordering goods and outside services for the product within the
  team's buying limits and budget.

  # Journey: bss:journey/recruiting-partner-engagement, stage 6; graph mode (candidate)
  @proposed
  Scenario: An order within the limit and the budget is placed once it is approved
    Given the Product Team needs a good or an outside service for its product
    And the purchase is within the published outside-buying limit
    And the Team finance steward has confirmed the purchase fits the team budget
    When the Team purchasing coordinator approves the drafted order
    Then the order is placed with the supplier
    And the order is recorded for submission for payment

  # Graph mode reason: "spending commits the team" (candidate)
  @proposed
  Scenario: A drafted order commits nothing until it is approved
    Given an order has been drafted for the Product Team
    And the Team purchasing coordinator has not approved it
    Then no order is placed with the supplier
    And the team is committed to no spend

  @proposed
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

  # Decision: Finance 11. The limit has no value yet.
  Scenario: A purchase above the limit is planned and decided by the Management Team
    Given the one check of the outside-buying limit against the value published in the service catalog says the purchase is above it
    When the Product Team wants to make the purchase
    Then the team may keep the purchase in its plan
    And no order is placed until the Management Team has decided the purchase, as for signature
    And no second check of the same limit is made here

  # Decision: Procurement Advisory 3 (Business Support)
  Scenario: A corrected quote comparison reaches the team after ordering
    Given the Business Support Team gave the Product Team a quote comparison
    And the team has already placed an order
    When the comparison is found wrong and corrected
    Then the team is told of the correction
    And the team decides what follows

  # Decision: Finance 13 (agreed with mgmt-shared-operations).
  Scenario: Shared vendors are considered first but do not bind the team's purchase
    Given Procurement of the Management Team has published which vendors are shared
    When the Product Team chooses a supplier for its product
    Then the Team purchasing coordinator reads the published list first
    And the team considers a shared vendor that covers the need first
    And the team may choose another supplier

  # Decision: pt-085 (open register, ontologies/management/domain-models/reviews/open-register/FINAL-SET.md)
  Scenario: A team orders under a shared vendor's contract through Procurement
    Given the Product Team chooses a vendor every product depends on
    And the need is covered by the shared vendor's contract
    When the team places its order
    Then it orders under the shared contract through Procurement
    And the order the Team purchasing coordinator approved is passed to Procurement to place
    And the team holds no separate contract with that vendor for what the shared contract covers
    And ordering under the shared contract adds no approval gate on the team's purchase

  # Decision: pt-085
  Scenario: A purchase the shared contract does not cover stays the team's own
    Given the Product Team chooses a vendor every product depends on
    And the need is not covered by the shared vendor's contract
    Then the purchase stays the team's own within its limits

  # Decision: pt-085; pt2-018 (open register 2)
  Scenario: A recommended component bought by a team is recorded as an adoption
    Given Durion has recommended a component
    When the Product Team buys that component itself
    Then the purchase is recorded as an adoption in the recommendation and adoption register
    And the adoption is read from the product's shipped-component record
    And Product purchasing sends no adoption output of its own

  # Decision: pt-084 (agreed with bss-legal)
  Scenario: Licence advice is an optional input and never a precondition
    Given the Product Team is buying a component to which a licence applies
    When no licence advice has been asked for
    Then the order is not held back for it
    And the licence obligation still binds the team

  # Decision: pt4-052 (fourth open register); Finance 11
  Scenario: Budget and limit guidance is asked for only if the team chooses
    Given the team plans to buy for the product
    When the team asks Business Support for budget and limit guidance
    Then the request carries the budget line and amount only if the team chooses to share them
    And no order, check of the limit or approval waits for the request or the guidance
