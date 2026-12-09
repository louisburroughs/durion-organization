# id: tech:catalog/specification/shared-vendor-selection
# status: draft
# steward: TBD
# capability: tech:capability/shared-vendor-selection
# sources: ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); Decisions from
#          review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract,
#          or operate a product whose team cannot?"),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Who holds the contract and
#          owns the relationship with a vendor every product depends on, such as the billing provider?"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "Selection of vendors every
#          product depends on"),
#          ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055, mgmt-060)
# rules: tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement,
#        mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: what makes a vendor one every product depends on; who besides the
# Sourcing analyst must agree a selection; who decides that a vendor must be replaced; what a Product Team contracting its own outside
# service provider is told about selected vendors (pt:journey/outside-service-contracting, stage 1).
# See Open questions in capabilities/shared-vendor-selection.md.
Feature: Shared vendor selection

  Scenario: The vendor for a component every product depends on is selected and the choice handed over for contracting
    Given products need a component every product depends on
    And the requirements the vendor must meet are stated
    When the Sourcing analyst decides which vendor every product is to depend on
    Then the shared vendor selection is recorded in Component sourcing
    And the choice is handed over to Procurement for contracting
    And the Component maintainer can state the integration requirements for the selected vendor's service

  Scenario: Analysis of vendors is not a selection until the Sourcing analyst has decided
    Given an analysis of candidate vendors has been prepared with AI
    When the Sourcing analyst has not decided
    Then no vendor is selected
    And nothing is handed over for contracting

  Scenario: Selecting a vendor holds no contract and runs no change
    Given a shared vendor selection has been handed over for contracting
    When the contract with the vendor is drafted, signed and held
    Then the contract is held and the relationship owned in Procurement
    And the Technical Team holds no contract with the vendor and has drafted and signed none
    And a mandatory change that follows from the choice is tracked by the Management Team

  Scenario: A replacement vendor is selected when the vendor of a shared component must be replaced
    Given it is recognised that the vendor of a component every product depends on must be replaced
    When the Sourcing analyst decides on the replacement vendor
    Then the reselection is recorded in Component sourcing
    And the choice is handed over to Procurement for contracting
    And the contract with the earlier vendor stays held in Procurement until it is closed there

  Scenario: Procurement confirms the vendor checks and contracts with the recommended vendor
    Given the Technical Team has recommended a vendor for a component every product depends on
    When Procurement confirms that the supplier risk assessment and exit plan are met and contracts with the vendor
    Then the vendor is the one the Technical Team recommended
    And the Technical Team's choice binds on technical fit
    And Procurement's confirmation is of the checks, not of the Technical Team's choice
    And the supplier risk assessment and exit plan are conditions of signing

  Scenario: A vendor that fails the vendor checks returns to the Technical Team
    Given the recommended vendor fails the supplier risk assessment, the exit plan or the vendor security and privacy check
    When Procurement returns the matter with the failed check and why
    Then it goes back to the Technical Team
    And nothing is contracted meanwhile
    And the recommendation stands as "returned: checks failed" and no hand-over for contracting stands on it
    And no vendor is contracted that skips the vendor checks
    And Procurement does not choose a vendor the Technical Team has not evaluated

  Scenario: A vendor that passes the checks but will not sign on acceptable terms returns to the Technical Team
    Given the recommended vendor has passed the vendor checks
    When the vendor will not sign on acceptable terms and Procurement records "returned: terms not agreed"
    Then the return goes to the Technical Team on the same existing selection row as a failed check
    And nothing is contracted meanwhile
    And the recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it
    And Shared vendor selection re-recommends through its existing re-recommendation path, with no new event and no new Technical operation

  Scenario: A returned recommendation is confirmed again or replaced in Build-or-buy evaluation
    Given a recommendation stands as "returned: checks failed" or "returned: terms not agreed"
    When Build-or-buy evaluation confirms the same vendor once the failure is remedied, or approves a changed recommendation
    Then the outcome goes back to Procurement on the existing selection row
    And the vendor checks start again
    And only an approved changed recommendation ends the earlier recommendation

  Scenario: Procurement may suggest another vendor only as a candidate for evaluation
    Given the recommended vendor has not failed a check
    When Procurement prefers a different vendor
    Then the matter is not returned
    And the other vendor may be offered as a candidate for the Technical Team's evaluation
    And the Technical Team decides whether to evaluate it

  Scenario: A Product Team's own outside service provider is not selected here
    Given a Product Team engages an outside service provider for its own product
    When shared vendor selection is asked to choose that provider
    Then no vendor is selected in Component sourcing
    And the Product Team selects and manages its own vendor within its limits
