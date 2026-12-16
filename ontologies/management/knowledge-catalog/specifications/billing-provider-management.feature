# id: mgmt:catalog/specification/billing-provider-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/billing-provider-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations; Decisions
#          from review, shared vendor decision; billing service separate from the finance system),
#          ontologies/management/domain-models/context-map.md (Billing service provider),
#          ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
# Not covered, because undecided: where a day-to-day matter becomes a performance matter; the division of sales tax work with sales tax oversight; a provider that does not respond.
# See Open questions in capabilities/billing-provider-management.md.
Feature: Billing provider management

  Scenario: Day-to-day work with the billing provider starts once its contract is held in Procurement
    Given a signed contract with the billing provider is held in Procurement
    When the operational set-up for the provider is carried out
    Then the day-to-day work with the provider is taken up in Revenue collection & billing operations

  @proposed
  Scenario: A matter in the provider's handling of card payments or sales tax is taken up with the provider
    Given a signed contract with the billing provider is held in Procurement
    And a matter has arisen in the provider's handling of card payments or sales tax
    When the Billing operations specialist takes the matter up with the provider
    Then the matter is raised with the provider
    And its outcome is recorded once the provider has answered

  Scenario: The contract and the vendor relationship are not handled in day-to-day work
    Given a matter concerns the terms of the contract with the billing provider or the vendor relationship
    When the matter is brought to billing provider management
    Then the contract is not changed
    And the matter is referred to Procurement

  Scenario: Access to the provider's console is not granted in day-to-day work
    Given a member of staff needs an account on the billing provider's console
    When the account is asked for from billing provider management
    Then no account or access is granted
    And the need is referred to Workplace technology & support

  Scenario: Working with the provider on sales tax files no return
    Given the billing provider handles sales tax
    When a matter in the provider's sales tax handling is taken up with the provider
    Then no tax return is prepared or filed in Revenue collection & billing operations

  Scenario: A billing provider performance matter passes to Procurement
    Given a matter concerns the billing provider's performance
    When the matter is brought to billing provider management
    Then it passes to Procurement
    And the contract is not changed in Revenue collection & billing operations
