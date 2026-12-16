# id: pt:catalog/specification/customer-environment-closure
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/customer-environment-closure
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/policy/team-carries-out-customer-off-boarding; pt:catalog/contract/customer-off-boarding; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything; mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team; ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
# Roles are from the Product Team graph (accepted, approval round 4a). No times, periods or forms of return are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: what is returned, in what form and by when;
#          a cancellation withdrawn after closure has begun.
# How deletion reaches backups: P-53's method, stated in Backup and restore operation (fourth open register pt4-059 option A; contract guarantee 7).
Feature: Customer environment closure
  Carrying out the production side of customer off-boarding: closing the
  customer's environment and access and returning or deleting its data in the
  product.

  # Journey: pt:journey/customer-environment-closure. Rule: pt policies/team-carries-out-customer-off-boarding.
  Scenario: A departing customer's environment is closed and its data handled as the data rules say
    Given Customer success has called for a departing customer's environment to be closed
    And the data rules for off-boarding are available
    And a closure has been prepared for that customer
    When the Delivery engineer approves the closure
    Then the customer's data is returned, kept or deleted as the data rules say
    And the customer's environment and access are closed
    And the closure is confirmed to Customer success

  # Graph, mode reason: "deletion is irreversible and contract-bound, so a role approves each closure".
  @proposed
  Scenario: Nothing is closed, returned or deleted until the Delivery engineer has approved the closure
    Given a closure has been prepared for a departing customer
    And the Delivery engineer has not approved it
    Then the customer's environment and access are as they were
    And none of the customer's data has been returned or deleted
    When the Delivery engineer declines the closure
    Then the closure does not stand and nothing changes for the customer

  # Rule: bss policies/retention-schedule-and-legal-holds-reach-everything.
  Scenario: Customer data under a legal hold or kept by the retention schedule is not deleted
    Given a closure has been approved for a departing customer
    And a legal hold or the retention schedule keeps some of the customer's data
    When the customer's data is deleted
    Then the data that is kept is not deleted
    And the closure is not confirmed to Customer success as having deleted it

  # Contract: pt:catalog/contract/customer-off-boarding, guarantees 2 and 4.
  Scenario: No environment is closed without a call from Customer success
    Given no closure has been called for a customer
    When a closure of that customer's environment is asked for
    Then no closure is prepared
    And Customer environment closure ends no subscription and stops no billing

  # Journey: pt:journey/product-retirement, stages 1, 4 and 7. Rule: mgmt policies/product-succession-and-retirement-reserved-to-the-management-team.
  # Product Team decisions-steward-survey.md, Customer Experience 9: one off-boarding case per customer; each closure
  # called for and approved per customer.
  Scenario: In a retirement each customer's environment is closed and the product is not switched off here
    Given the Management Team has decided to retire the product
    And Product retirement execution has opened one off-boarding case per customer in Customer success & accounts
    And each customer's closure has been called for from that customer's case
    When the Delivery engineer approves each customer's closure on its own
    And every customer's environment has been closed
    Then each closure is confirmed in the same way as for a single departing customer
    And the product itself is not switched off by Customer environment closure

  # Third open register pt3-047 (customer-access-closure-scope); contract guarantee 6.
  Scenario: The customer's own user accounts are closed here and Identity & access management removes only Durion people's access
    Given the Delivery engineer has approved a departing customer's closure
    When the customer's environment and access are closed
    Then the customer's own user accounts in the product are closed in Customer environment closure
    And Identity & access management is asked only to remove Durion people's access to the customer's environment

  # Fourth open register pt4-059 option A; P-53 (draft; partly supported by pt:rag/research-note-retention-and-disposal-of-product-and-customer-records, finding 2; needs evidence on backups expiring normally and on proof of disposal); contract guarantee 7.
  Scenario: A closure confirms deletion from production and the backup expiry date
    Given the Delivery engineer has approved a departing customer's closure
    And no legal hold or retention rule keeps the customer's data
    When the customer's data is deleted by P-53's method as Backup and restore operation states it
    Then the closure confirms that deletion from production is done
    And it states the date the backups holding the customer's data expire
    And in a retirement that confirmation is the record of disposal Product retirement execution cites

  # Product Team decisions-steward-survey.md, Customer Experience 9.
  Scenario: In a retirement no closure is approved as part of a set
    Given the Management Team has decided to retire the product
    And closures have been called for several customers
    When the Delivery engineer approves one customer's closure
    Then only that customer's environment is closed
    And every other customer's closure still waits for its own approval
