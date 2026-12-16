# id: pt:catalog/specification/account-expansion
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/account-expansion
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Customer success & accounts),
#          ontologies/product-team/domain-models/context-map.md (renewal & expansion signals),
#          ontologies/product-team/domain-models/journey-map.md (Expanding an existing customer account; Amending a
#          customer contract for renewal or expansion), pt:catalog/contract/customer-terms-negotiation (guarantee 3)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2;
#            Go-to-Market 15)
# Not covered, because undecided: an opportunity no set plan offers; which expansions commit the team's capacity;
# a customer who accepts and then withdraws; what use of usage data to propose an expansion is permitted.
# See Open questions in capabilities/account-expansion.md.
Feature: Account expansion

  @proposed
  Scenario: An identified opportunity is pursued only by a person's decision
    Given an account review, a usage pattern or a customer request shows an opportunity for a customer to use more of the product
    And the opportunity is recorded as an expansion opportunity
    When the Customer success partner decides whether to pursue it
    Then the opportunity is pursued with the customer only on that decision
    And an opportunity identified from usage alone is put to no customer

  Scenario: A proposal the customer accepts is brought to be agreed, and agrees nothing itself
    Given the Customer success partner has put an expansion proposal to the customer on the plans and prices the team has set
    When the customer accepts the proposal
    Then the expansion is brought to Sales & customer contracts to be agreed
    And no terms are agreed, no contract is signed and no subscription is changed by account expansion

  Scenario: An opportunity that is not pursued or not accepted is closed
    Given an expansion opportunity is recorded
    When the Customer success partner decides not to pursue it, or the customer declines the proposal
    Then the opportunity is recorded as closed
    And nothing is brought to Sales & customer contracts

  Scenario: Expansion signals reach Customer feedback & discovery
    Given an expansion opportunity has ended, accepted or closed
    When the customer has said what more it needs or why it declines
    Then those expansion signals are passed to Customer feedback & discovery

  Scenario: Setup for an expansion is asked of Customer onboarding & education only when the expansion needs it
    Given a customer has accepted an expansion on expanded terms
    When the expansion needs new configuration, data migration or integration
    Then the Customer success partner asks Customer onboarding & education for the setup
    And the setup is agreed before the subscription changes
    And an expansion that needs none of these is not sent to setup

  Scenario: A self-service upgrade goes straight to Subscription order handling
    Given a customer upgrades by itself within the plan's rules
    When the upgrade is made
    Then it goes straight to Subscription order handling
    And it is not recorded as an expansion opportunity

  Scenario: An expansion at a renewal is one request
    Given an expansion is negotiated and the customer's renewal falls at the same time
    When it is brought to Sales & customer contracts
    Then the expansion and the renewal are one request

  Scenario: An expansion that commits the team's capacity needs the team's consensus
    Given an expansion opportunity would commit the team's capacity
    When the Customer success partner proposes to pursue it
    Then it is pursued only after the team has agreed by consensus
