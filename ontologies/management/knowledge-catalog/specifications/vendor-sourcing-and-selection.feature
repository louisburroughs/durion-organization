# id: mgmt:catalog/specification/vendor-sourcing-and-selection
# status: draft
# steward: TBD
# capability: mgmt:capability/vendor-sourcing-and-selection
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and
#          owns the relationship with a vendor every product depends on, such as the billing provider?"),
#          ontologies/management/domain-models/context-map.md (Suppliers and Procurement; Technical Team and
#          Procurement; Human Resources, "Personal data stays inside this domain"),
#          ontologies/management/domain-models/journey-map.md (Choosing and renewing the benefits programme,
#          stage 3; Buying for the corporation, stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6, 7 and other 17),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 12 and 22)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the
# graph: "a role holder makes each choice because it commits the corporation"). It is not a recorded decision.
# Not covered, because undecided: who chooses a benefits provider (this capability or benefits programme
# design); what a choice is measured against and how many quotes are needed; a need with no
# confirmed budget; no supplier answering; a need withdrawn during the comparison.
# See Open questions in capabilities/vendor-sourcing-and-selection.md.
Feature: Vendor sourcing and selection

  Scenario: A supplier is chosen for a need of the corporation from quotes and proposals
    Given a need for a purchase has been stated for the corporation
    And suppliers have given quotes or proposals for it
    When the Corporate buyer approves the proposed choice
    Then that supplier is the chosen supplier for the need
    And no order is placed and no contract is signed by the choice

  Scenario: No supplier stands as chosen before the Corporate buyer has approved the choice
    Given quotes and proposals have been compared for a need of the corporation
    And the Corporate buyer has not approved a choice
    When an order is to be prepared for the need
    Then no supplier is the chosen supplier
    And no order is prepared

  Scenario: Providers for a benefits programme are sourced without facts about any employee
    Given Organizational well-being needs providers for the benefit plans
    And the need names no employee
    When suppliers are found and compared for it
    Then the quotes and proposals are asked for without any fact about a person
    And the comparison is put to the Corporate buyer

  Scenario: A vendor every product depends on is selected only among those the Technical Team has evaluated
    Given a vendor is needed that every product will depend on
    And the Technical Team has recommended a vendor on build or buy and technical fit
    When Procurement selects the vendor
    Then Procurement selects only among vendors the Technical Team has evaluated
    And Procurement holds the contract and signs it
    And the supplier risk assessment and exit plan are still conditions of signing

  Scenario: A vendor every product depends on that the Technical Team has not evaluated is not selected
    Given a vendor is needed that every product will depend on
    And the Technical Team has not evaluated the vendor Procurement wants
    When Procurement is to select it
    Then no supplier is chosen
    And the matter goes back to the Technical Team

  Scenario: A shared vendor that fails the vendor checks returns to the Technical Team
    Given Procurement has a vendor every product depends on from the Technical Team's recommendation
    And its supplier risk assessment or exit plan fails
    When the contract is to be signed
    Then it is not signed
    And the vendor returns to the Technical Team

  Scenario: Supplier risk is a result on record for signature routing
    Given a vendor contract is to be signed
    And Procurement has recorded the supplier risk result with the other vendor checks
    When signature routing checks the results
    Then it checks only that the results are on record
    And Legal does not judge the supplier risk

  Scenario: The vendor checks run during the assessment and record only their result
    Given a supplier is being assessed for a need of the corporation
    When its security, privacy, supplier-risk and sanctions checks are made
    Then each check records its result
    And no underlying personal data is kept with the result
    And the chosen supplier can be contracted only once every check has passed

  Scenario: A supplier whose check failed returns to selection
    Given a supplier has been chosen for a need of the corporation
    And one of its vendor checks has failed, or its contract is left unsigned
    When the purchase is to go ahead
    Then nothing is signed, integrated or added to the reusable set
    And the need returns to selection

  Scenario: Something more than one team uses is sourced in Procurement
    Given a need for a shared component, an AI model account or a security test that more than one team uses
    And the Technical Team's build-or-buy outcome recommends buying it
    When a supplier is to be chosen
    Then the supplier is chosen in Procurement
    And the build-or-buy outcome is treated as a recommendation

  Scenario: A Product Team's own supplier is not chosen in Procurement
    Given a purchase is a Product Team's own, within its limits
    When the need is put to Procurement for a supplier to be chosen
    Then no supplier is chosen in Procurement
    And the Product Team chooses its own supplier
