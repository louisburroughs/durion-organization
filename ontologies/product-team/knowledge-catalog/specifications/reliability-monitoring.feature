# id: pt:catalog/specification/reliability-monitoring
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/reliability-monitoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer; pt:catalog/policy/team-keeps-its-customer-contract-register; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6, 11); ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
# Roles are from the Product Team graph (accepted, approval round 4a). No times, thresholds or targets are stated because none is recorded.
# That monitoring runs with no approval beforehand and is reviewed afterwards rests on the graph's candidate mode (AI-autonomous) and its reason.
# Not specified because undecided: what the team's own targets are and who sets them; whether measured reliability is reported outside SRE;
#          what happens when operational signals or the observability tooling are not available.
Feature: Reliability monitoring
  Observing the running product and tracking its reliability against the team's
  own targets and the service levels promised to customers.

  # Context map: DevOps to SRE, operational signals; Sales & customer contracts to SRE, service levels promised to each customer.
  @proposed
  Scenario: Reliability is tracked against the team's own targets and the promised service levels
    Given operational signals from production are available in SRE
    And the team has set its own reliability targets
    And the contract register holds a confirmed entry with the service levels promised to a customer
    When the running product is observed
    Then its reliability is measured against the team's own targets
    And its reliability is measured against the service levels promised to that customer
    And the measurement is recorded without waiting for anyone's approval

  # Graph, mode reason: "a role reviews reliability against targets afterwards".
  @proposed
  Scenario: The Site reliability engineer reviews reliability afterwards
    Given reliability measurements have been recorded
    When the Site reliability engineer reviews them
    Then the review is recorded with the measurements
    And no measurement was held back until the review

  # Cross-domain contract: Permitted interactions, Error behaviour.
  Scenario: A service level from an entry that is not confirmed is not monitored against
    Given the contract register holds only a proposed entry for a customer
    When reliability is to be measured against the service levels promised to that customer
    Then no promised service level is read from the proposed entry
    And reliability is still measured against the team's own targets

  # Journeys: pt:journey/product-incident, stage 1; pt:journey/team-vendor-exit, stage 1.
  @proposed
  Scenario: A failing or degraded product is detected and the detection is available for incident handling
    Given the running product is observed
    When the product is failing or degraded
    Then the detection is recorded and is available in SRE for incident handling
    And Reliability monitoring handles no incident itself

  # Product Team decisions-steward-survey.md, Product Development 11.
  Scenario: The vendor services the product depends on are published
    Given the product depends on services from outside vendors
    When Reliability monitoring observes the running product
    Then it publishes which vendor services the product depends on

  # Product Team decisions-steward-survey.md, Product Development 11.
  Scenario: A vendor's failure is noticed to Purchasing & outside services and Product succession & continuity
    Given a detected failure is in a vendor service the product depends on
    When the detection is recorded
    Then notice of the vendor's failure is sent to Purchasing & outside services
    And notice of the vendor's failure is sent to Product succession & continuity

  # Product Team decisions-steward-survey.md, Product Development 6.
  Scenario: A product does not serve its first customers without working monitoring
    Given a product is about to serve its first customers
    And its monitoring is not working
    When the go-live readiness check in SRE is made
    Then the product is not ready to serve its first customers

  # Decisions from review: "Which Product Team subdomain keeps the record of service levels promised to customers?"
  Scenario: Reliability monitoring keeps no record of what was promised and decides no service credit
    Given reliability has been measured against a promised service level
    Then the promised service level is still the one in the contract register
    And no service credit or refund is decided in Reliability monitoring

  # Business Support decisions-steward-survey.md, Data Management & Security 1: each holder sends agreed security events.
  Scenario: Agreed security events are forwarded to Security monitoring
    Given the team has agreed with Security operations & incident response which security events its product sends
    When the product's observability records such an event
    Then the event is forwarded to Security monitoring in Business Support
    And watching it for security is not done in Reliability monitoring
