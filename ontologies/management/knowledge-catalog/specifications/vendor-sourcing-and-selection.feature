# id: mgmt:catalog/specification/vendor-sourcing-and-selection
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/vendor-sourcing-and-selection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and
#          owns the relationship with a vendor every product depends on, such as the billing provider?"),
#          ontologies/management/domain-models/context-map.md (Suppliers and Procurement; Technical Team and
#          Procurement; Human Resources, "Personal data stays inside this domain"),
#          ontologies/management/domain-models/journey-map.md (Choosing and renewing the benefits programme,
#          stage 3; Buying for the corporation, stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6, 7 and other 17),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 12 and 22),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (points 2 and 4)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The approval in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the
# graph: "a role holder makes each choice because it commits the corporation"). It is not a recorded decision.
# Decided (Human Resources 4 and 18): a benefits provider is chosen in Organizational well-being.
# Not covered, because undecided: what a choice is measured against and how many quotes are needed; a need with no
# confirmed budget; no supplier answering; a need withdrawn during the comparison.
# See Open questions in capabilities/vendor-sourcing-and-selection.md.
Feature: Vendor sourcing and selection

  Scenario: A supplier is chosen for a need of the corporation from quotes and proposals
    Given a need for a purchase has been stated for the corporation
    And suppliers have given quotes or proposals for it
    When the Corporate buyer approves the proposed choice
    Then that supplier is the chosen supplier for the need
    And no order is placed and no contract is signed by the choice

  @proposed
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
    And the comparison is put to Organizational well-being, where the provider is chosen

  Scenario: A vendor every product depends on is selected only among those the Technical Team has evaluated
    Given a vendor is needed that every product will depend on
    And the Technical Team has recommended a vendor on build or buy and technical fit
    When Procurement contracts with the vendor
    Then the Technical Team's choice binds on technical fit
    And Procurement confirms that the vendor checks are met, the supplier risk assessment and exit plan among them
    And Procurement's confirmation is of the checks, not of the Technical Team's choice
    And Procurement holds the contract and signs it, and Legal drafts it

  Scenario: A vendor every product depends on that the Technical Team has not evaluated is not selected
    Given a vendor is needed that every product will depend on
    And the Technical Team has not evaluated the vendor Procurement wants
    When Procurement is to select it
    Then no supplier is chosen
    And the vendor may be put to the Technical Team only as a candidate for Build-or-buy evaluation, not as a return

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
    Then it checks only that the results that apply to that route are on record, without judging them
    And Legal does not judge the supplier risk

  Scenario: A Product Team's own vendor contract needs no Procurement supplier risk result
    Given a Product Team's own vendor contract, within the team's limits, is to be signed
    When signature routing checks the results on record for that route
    Then no Procurement supplier risk result is required
    And on request Procurement Advisory gives the team supplier-risk guidance and a checklist
    And the team makes and keeps its own result, which nobody outside the team approves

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
