# id: mgmt:catalog/specification/billing-service-configuration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/billing-service-configuration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations;
#          Decisions from review, "Is the standard billing service part of the finance system?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to Revenue
#          collection & billing operations),
#          ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7, 13),
#       ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
# rules: none in the catalog; the decisions above.
# Not covered, because undecided: testing before
# approval; a change found wrong after it took effect; notice to and migration of existing subscribers;
# what looking after the billing data covers. See Open questions in capabilities/billing-service-configuration.md.
Feature: Billing service configuration

  Scenario: A configuration change takes effect only once a role holder has approved it
    Given a change to the configuration of the standard billing service has been prepared for a stated need
    When the Billing operations specialist approves the change
    Then the change is in effect in the billing service

  @proposed
  Scenario: A prepared change that is not approved changes nothing
    Given a change to the configuration of the standard billing service has been prepared
    And no role holder has approved it
    When the configuration of the billing service is used to bill customers
    Then the configuration is the one in effect before the change was prepared

  @proposed
  Scenario: A declined change does not stand
    Given a change to the configuration of the standard billing service has been prepared
    When the Billing operations specialist declines the change
    Then the change does not stand
    And the configuration of the billing service is unchanged

  Scenario: The billing service stays separate from the finance system
    Given a change to the configuration of the standard billing service is in effect
    When the finance system is looked at
    Then the configuration and data of the finance system are unchanged

  Scenario: Access to the billing provider's console is not granted here
    Given a member of staff needs an account on the billing provider's console
    When the need is brought to billing service configuration
    Then no account or access is granted here
    And the need is passed to Workplace technology & support

  Scenario: A team's handed-over prices and plans are configured without re-checking the price
    Given a Product Team has agreed and published its prices and plans in Pricing & subscriptions
    And the team has handed them over
    When a role holder approves the configuration change
    Then the prices and plans are configured in the billing service as handed over
    And the price is not re-checked against the team pricing limit

  Scenario: A new plan's sales tax treatment is set before the plan goes live
    Given a Product Team has agreed a new plan
    When the plan is configured in the standard billing service
    Then its sales tax treatment is set here
    And the plan does not go live until the treatment is in effect

  Scenario: A sales tax difference is corrected only after Tax & statutory filings decides it
    Given sales tax oversight has found a difference in a plan's sales tax treatment
    When a correction to the configuration is asked for
    Then the configuration is not corrected until the difference has been decided in Tax & statutory filings

  Scenario: Billing for a retired product ends only after refunds
    Given a product is being wound down under the retirement decision
    And unused prepayments are still to be refunded
    When billing for the product is to end
    Then billing ends only once the refunds have been issued

  # Rests on The Board's P-35 (third open register, item mgmt3-078, 10 December 2026, draft,
  # "needs evidence"); no operation sends the notice yet.
  Scenario: Customers are given 60 days' notice before billing ends at a wind-down
    Given a product is being wound down and its end date is set
    When billing for the product is to end
    Then its customers were given notice 60 days before the end date

  # Rests on The Board's P-08, R-03 and P-12 (fifth open register, 11 December 2026, draft).
  # The figures are P-35's and P-36's; state and provincial law is not checked (E-03 parked).
  Scenario: The wind-down notice carries a fixed list of facts and is approved before it is sent
    Given an AI agent has prepared a wind-down notice for a product being retired
    When the Billing operations specialist approves it
    Then the end date matches Product portfolio management's decision and is at least 60 days after sending
    And the notice names the product, the date billing ends, that unused prepayments are refunded, and whom to contact
    And it is sent in-app and by email

  Scenario: A billing end date refused for a short notice period succeeds unchanged once the period has passed
    Given a billing end date was refused because it was fewer than 60 days after the notice
    When the same request is sent again once 60 days after the notice have passed
    Then it succeeds unchanged
