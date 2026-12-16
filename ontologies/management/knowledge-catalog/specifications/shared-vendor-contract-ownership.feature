# id: mgmt:catalog/specification/shared-vendor-contract-ownership
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/shared-vendor-contract-ownership
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, "Who holds the contract
#          and owns the relationship with a vendor every product depends on, such as the billing provider?";
#          "Is the standard billing service part of the finance system?"; "Who runs workplace technology and
#          buys for the corporation?"),
#          ontologies/management/domain-models/context-map.md (Product Teams and Procurement; Business Support
#          Team and Procurement; Technical Team and Procurement),
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature,
#          stage 8), ontologies/management/domain-models/journey-map.md (Contracting a vendor every product
#          depends on, stage 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5, 6 and 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4;
#          Coaching & Advice 19),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7;
#          Architecture & Standards 15),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: what makes a vendor one every product depends on; which register holds the
# signed copy when Corporate records keeping is also named; who signs and whether delegated limits apply; what
# the Product Teams receive of the contract; the point at which a vendor's failure to perform becomes a claim;
# the return of Durion's data at exit.
# Decided by The Board, C-19 (10 December 2026): contract facts for a claim go to Disputes & claims.
# Decided by The Board, P-16 (fourth open register, 11 December 2026): "used across teams" means on Procurement's
# published list of shared vendors; a provider is added once a second team uses it or asks to.
# See Open questions in capabilities/shared-vendor-contract-ownership.md.
Feature: Shared vendor contract ownership

  Scenario: A signed contract with a vendor every product depends on is held in Procurement
    Given the Technical Team has selected a vendor that every product depends on
    And the contract with that vendor has been signed by whoever holds the authority to sign it
    When the signed contract is filed
    Then the contract is held in Procurement
    And the relationship with the vendor is owned in Procurement
    And the Corporate buyer answers for the contract

  Scenario: A contract that is not signed is not held as a signed contract
    Given a draft contract with a vendor every product depends on
    And nobody holding the authority to sign it has signed it
    When the contract is filed as signed
    Then it is not held as a signed contract
    And the relationship is not recorded as resting on it

  Scenario: Holding the contract selects no vendor and drafts no contract
    Given a contract with a vendor every product depends on is held in Procurement
    When the vendor is to be chosen again or the contract is to be drafted again
    Then the vendor is selected in the Technical Team's Component sourcing
    And the contract is drafted in Business Support's Contract support
    And the contract and the relationship stay in Procurement

  Scenario: The billing provider's contract is held apart from the running of the billing service
    Given the contract with the billing provider is held in Procurement
    When work on the standard billing service is needed
    Then its configuration and data stay in Revenue collection & billing operations
    And staff accounts and access to the provider's console stay in Workplace technology & support
    And the vendor relationship stays in Procurement

  Scenario: The billing provider's performance matters pass to Procurement
    Given the contract with the billing provider is held in Procurement
    When Revenue collection & billing operations meets a matter of the provider's performance
    Then the matter passes to Procurement, which owns the vendor relationship

  Scenario: A vendor whose checks failed is not contracted
    Given a vendor's security, privacy, supplier-risk or sanctions check has failed, or its contract is unsigned
    When the contract is to be held as signed
    Then it is not held as contracted
    And the matter returns to the Technical Team with the failed check and why
    And nothing is contracted meanwhile

  Scenario: A vendor that will not sign on acceptable terms is returned, not failed
    Given a vendor every product depends on has passed the vendor checks
    And the vendor will not sign on terms the corporation can accept
    When Procurement cannot sign the contract
    Then Procurement records "returned: terms not agreed"
    And the matter returns to the Technical Team on the same existing row as a failed check
    And nothing is contracted meanwhile
    And the recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it
    And it is not recorded as a failed check

  Scenario: A team orders under the shared contract and holds no separate contract for what it covers
    Given Procurement holds a shared contract with a vendor
    When a team wants what the shared contract covers
    Then the team orders under the shared contract through Procurement
    And no approval gate is added on the team's purchase
    And the team holds no separate contract with that vendor for what the shared contract covers
    But a purchase from another vendor, or of what the shared contract does not cover, stays the team's own within its limits

  Scenario: The contract stays held until an exit is decided
    Given a contract with a vendor every product depends on is held in Procurement
    And an exit plan for the vendor has been accepted
    When the Management Team has not decided the exit by consensus after Enterprise risk checked the continuity plan
    Then the contract stays held and the vendor is not exited

  Scenario: A Product Team's own vendor contract is not held in Procurement
    Given a Product Team has contracted a vendor for its own product, within its limits
    When the signed contract is put to Procurement to hold
    Then it is not held in Procurement
    And the Product Team manages its own vendor

  Scenario: An AI model provider is held under one shared contract with an account per team
    Given the Technical Team has selected an AI model provider that more than one team uses
    When the provider is contracted
    Then Procurement holds one shared contract with the provider
    And each team that uses it, the Technical Team included, has its own account under that contract
    And which products depend on which model is recorded in the Technical Team's recommendation and adoption register

  Scenario: A product's end leaves a shared vendor's contract untouched
    Given a product that uses a shared vendor ends
    When the product's vendors are wound down
    Then the shared vendor's contract stays held in Procurement

  Scenario: A provider joins the list of shared vendors when a second team uses it or asks to
    Given one team uses a provider under its own account, within its outside-buying limit
    When a second Durion team uses the same provider, or asks to use it, for the same kind of service
    Then Procurement adds the provider to its published list of shared vendors
    And the provider counts as used across teams from then on

  Scenario: A provider only one team uses is not on the list of shared vendors
    Given only one team uses a provider
    When it is asked whether the provider is used across teams
    Then the provider is not on the list of shared vendors
    And the team's account stays its own, within its outside-buying limit

  Scenario: The old contract ends only when every product has switched
    Given a shared vendor is being replaced
    And the new contract has been signed
    And a product has neither switched to the new vendor nor an agreed fallback
    When the old contract is to end
    Then the old contract stays held
    And it ends only when every product has switched or has an agreed fallback

  Scenario: Contract facts for a shared vendor's claim go to Disputes & claims
    Given an issue with a vendor every product depends on has become a claim
    When the Corporate buyer hands it on
    Then Disputes & claims receives the contract, its terms and the record of the issue
    And Procurement decides nothing about the claim
