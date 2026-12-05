# id: mgmt:catalog/specification/corporate-purchasing
# status: draft
# steward: TBD
# capability: mgmt:capability/corporate-purchasing
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"),
#          ontologies/management/domain-models/context-map.md (Procurement to Payables; Procurement to
#          Workplace technology & support; Suppliers and Procurement),
#          ontologies/management/domain-models/journey-map.md (Carrying out a collective separation, stage 7;
#          Buying for the corporation, stage 4)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the
# graph: "committing the corporation's money needs a role holder's approval until buying limits are
# defined"). It is not a recorded decision.
# Not covered, because undecided: who confirms need and budget and whether that is the same approval; a
# purchase above a limit for outside buying (the limits are not defined); whether a supplier is chosen,
# contracted and screened before every order; a supplier that does not confirm or deliver; a need withdrawn
# after the order is placed; who confirms receipt before payment.
# See Open questions in capabilities/corporate-purchasing.md.
Feature: Corporate purchasing

  Scenario: An approved order is placed for the corporation and passed on for payment
    Given a Management Team subdomain needs something bought for the corporation
    And a supplier to order from has been chosen
    When the Corporate buyer approves the order
    Then the order is placed with the supplier for the corporation
    And the purchase is passed to Payables for payment
    And Procurement pays nothing itself

  Scenario: No order is placed before the Corporate buyer has approved it
    Given an order for the corporation has been prepared
    And the Corporate buyer has not approved it
    When the order is to be placed
    Then no order is placed with the supplier
    And nothing is passed to Payables for payment

  Scenario: Workplace devices and company software are bought through Procurement
    Given Workplace technology & support needs a workplace device or company software
    When the Corporate buyer approves the order
    Then the order is placed with the supplier for the corporation
    And Workplace technology & support is told that the order is placed

  Scenario: An outside outplacement provider is ordered for a collective separation
    Given Outplacement support needs an outside provider for the people affected by a collective separation
    And the need names no person affected
    When the Corporate buyer approves the order
    Then the order is placed with the provider for the corporation
    And the purchase is passed to Payables for payment

  Scenario: A Product Team's own purchase is not placed in Procurement
    Given a purchase is a Product Team's own, within its limits
    When the purchase is put to Procurement as an order for the corporation
    Then no order is placed in Procurement
    And the Product Team places its own order
