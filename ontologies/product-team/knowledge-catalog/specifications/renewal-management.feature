# id: pt:catalog/specification/renewal-management
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/renewal-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Customer success & accounts),
#          ontologies/product-team/domain-models/context-map.md (renewal & expansion signals; Customers, renewals, reviews),
#          ontologies/product-team/domain-models/journey-map.md (Renewing a customer; Amending a customer contract
#          for renewal or expansion), pt:catalog/contract/customer-terms-negotiation (guarantee 3)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        pt:catalog/policy/team-keeps-its-customer-contract-register,
#        pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit,
#        pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14);
#            ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)
# Not covered, because undecided: how far ahead a renewal approaches and what notice the customer is owed;
# a subscription that renews under the plan's rules with no conversation; a non-renewal the team wants;
# a customer who changes its mind after the outcome is recorded. See Open questions in
# capabilities/renewal-management.md.
Feature: Renewal management

  @proposed
  Scenario: The renewal conversation is held by a person and its outcome is recorded
    Given a customer's subscription approaches its renewal
    And the renewal has been prepared from the account's health and the terms in the customer contract register
    When the Customer success partner holds the renewal conversation with the customer
    Then the outcome of the conversation is recorded as a renewal to be agreed or as a non-renewal
    And prepared material alone is never recorded as an outcome

  Scenario: A renewal the customer wants is brought to be agreed, and agrees nothing itself
    Given the Customer success partner has recorded that the customer wishes to renew
    When the renewal is brought to Sales & customer contracts
    Then the renewal terms are agreed in customer terms negotiation on the plans and prices the team has set
    And no terms are agreed, no contract is signed and no subscription is changed by renewal management

  Scenario: A non-renewal is recorded and off-boarding begins
    Given the Customer success partner has recorded that the customer does not renew
    When the non-renewal is recorded
    Then customer off-boarding begins for that customer
    And the subscription is not ended by renewal management

  Scenario: Renewal signals reach Customer feedback & discovery
    Given the outcome of a renewal conversation is recorded
    When the customer has said what it values or why it leaves
    Then those renewal signals are passed to Customer feedback & discovery

  Scenario: An existing customer keeps its terms until renewal, then is told and moved
    Given the team has changed a price, a plan or a sales channel
    And an existing customer's subscription has not yet reached its renewal
    When the customer's renewal approaches
    Then the customer keeps its current terms until renewal
    And the customer is told of the change, and moved to the new terms at renewal, in Customer success & accounts
    And the subscription change is made in Pricing & subscriptions
