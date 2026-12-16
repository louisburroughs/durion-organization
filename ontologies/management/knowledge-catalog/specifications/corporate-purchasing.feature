# id: mgmt:catalog/specification/corporate-purchasing
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/corporate-purchasing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who runs workplace technology and buys for the corporation?"),
#          ontologies/management/domain-models/context-map.md (Procurement to Payables; Procurement to
#          Workplace technology & support; Suppliers and Procurement),
#          ontologies/management/domain-models/journey-map.md (Carrying out a collective separation, stage 7;
#          Buying for the corporation, stage 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7, 9, 13 and 15;
#          Finance & Investor Relations other 18; Human Resources 4 and 18; Risk & Compliance 14;
#          Strategy & Governance 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 18),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The Corporate buyer's approval of the order stays beside the recorded capital decision (mgmt4-038). The recorded capital decision and the requester's
# confirmation of receipt rest on Shared Operations 9.
# The line between routine and board spending is The Board's P-39 (third open register, 10 December 2026).
# The fourth open register (11 December 2026) settled that P-31 does not bind the corporation's own
# purchases (mgmt4-037) and that the Corporate buyer's approval stays beside the capital decision (mgmt4-038).
# Not covered, because undecided: whether a contract is signed before every order; a supplier that does not
# confirm or deliver; a need withdrawn after the order is placed.
# See Open questions in capabilities/corporate-purchasing.md.
Feature: Corporate purchasing

  Scenario: Spending outside the budget, above 5% or longer than 12 months goes to the board
    Given a Management Team subdomain needs something bought for the corporation
    When the purchase is outside the board-approved annual budget, or is a single commitment above 5% of the annual operating budget, or is a commitment longer than 12 months
    Then the capital decision covering it is the board's, through Board reporting
    And no order is prepared before that decision is recorded

  Scenario: An item in the board-approved annual budget is routine spending
    Given a purchase is an item in the board-approved annual budget
    And it is not a single commitment above 5% of the annual operating budget or a commitment longer than 12 months
    When its capital decision is recorded in Team budget & profit-share allocation
    Then the order may be prepared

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

  @proposed
  Scenario: An outside outplacement provider is ordered for a collective separation
    Given Outplacement support needs an outside provider for the people affected by a collective separation
    And the need names no person affected
    When the Corporate buyer approves the order
    Then the order is placed with the provider for the corporation
    And the purchase is passed to Payables for payment

  Scenario: Nothing is bought before a capital decision is recorded
    Given a Management Team subdomain needs something bought for the corporation
    And no capital decision covering the purchase has been recorded
    When the order is to be prepared
    Then no order is prepared
    And the purchase waits for a decision in Team budget & profit-share allocation, or for a larger item the board's decision through Board reporting

  Scenario: The team limit for outside buying does not apply to a purchase for the corporation
    Given a purchase is charged to the corporate lines of the board-approved annual budget
    When it is asked whether the team limit for outside buying applies
    Then the team limit does not apply
    And P-39 decides whether the purchase goes to the board

  Scenario: The Management Team's own team purchase is bound by the team limit
    Given the Management Team buys as a team, for its own working needs and from its own team budget
    When the purchase is measured against a limit
    Then the team limit for outside buying applies, as for every team

  Scenario: The Corporate buyer's approval stays beside the capital decision
    Given a capital decision covering the purchase has been recorded
    And the Corporate buyer has not approved the order
    When the order is to be placed
    Then no order is placed
    And the capital decision is not treated as an approval of the order or the supplier

  Scenario: A purchase is payable only after the requester confirms receipt
    Given an order for the corporation has been placed and passed to Payables
    And the subdomain that asked for it has not confirmed that it was received
    When the supplier's invoice is to be paid
    Then nothing is paid yet
    And invoice matching stays in Payables

  Scenario: Something more than one team uses is bought by Procurement
    Given a shared component, an AI model account or a security test is used by more than one team
    And the Technical Team's build-or-buy outcome recommends buying it
    When it is to be bought
    Then the order is placed in Procurement for the corporation
    And Procurement holds the contract

  Scenario: A missing licence for a joiner is bought before set-up continues
    Given joiner and leaver setup finds that a licence in the standard bundle is missing
    When it asks for the licence to be bought
    Then a corporate purchase is started for it
    And the joiner's set-up waits for the purchase

  Scenario: A Product Team's own purchase is not placed in Procurement
    Given a purchase is a Product Team's own, within its limits
    When the purchase is put to Procurement as an order for the corporation
    Then no order is placed in Procurement
    And the Product Team places its own order

  Scenario: The Business Support Team's own purchase is not corporate buying
    Given a purchase is the Business Support Team's own, within its operating budget
    When the purchase is put to Procurement as an order for the corporation
    Then no order is placed in Procurement
    And the Business Support Team places its own order and confirms it against its operating budget

  Scenario: A purchase waits on the vendor checks and carries their clearance to Payables
    Given an order for the corporation has been prepared
    And the supplier has not cleared the security, privacy and sanctions checks
    When the order is to be placed
    Then no order is placed and nothing is passed to Payables
    And once the checks are cleared, the purchase for payment carries their clearance to Payables

  Scenario: Outside providers chosen by Human Resources are engaged in advance
    Given Organizational well-being has chosen a benefits, well-being or outplacement provider
    When the provider is to be engaged
    Then it is sourced and contracted in Procurement, which holds the contract
    And it is engaged in advance, not at the time of a departure

  Scenario: Outside counsel is engaged for Disputes & claims
    Given Disputes & claims instructs outside counsel for a dispute or an inquiry
    When the counsel is to be engaged
    Then the engagement goes through corporate purchasing

  Scenario: Financing counsel is engaged through corporate purchasing with one named instructing subdomain
    Given a financing needs outside counsel
    And Finance & Investor Relations has named one instructing subdomain for the engagement, by the matter
    When the counsel is to be engaged
    Then the engagement goes through corporate purchasing
    And the named subdomain is recorded on the engagement
    And Legal advises and does not instruct
    And Procurement does not choose the legal strategy or see privileged content
    And the engagement stays on Procurement's Suppliers row
    And the instructions to counsel come from the named subdomain on its own link to External legal counsel, not through Procurement

  @proposed
  Scenario: A financing engagement with no named instructing subdomain is not ordered
    Given a financing needs outside counsel
    And no instructing subdomain is named on the engagement
    When the counsel is to be engaged
    Then no order is prepared
    And Finance & Investor Relations is asked to name one subdomain

  Scenario: A financing that becomes a dispute or a regulator inquiry leaves the engagement route
    Given financing counsel is engaged for a financing
    When the financing becomes a dispute
    Then it is handed to Disputes & claims
    When the financing becomes a regulator inquiry
    Then Compliance leads it
    And the instructing subdomain supplies facts and records

  Scenario: The outside auditor Governance chooses is ordered here
    Given Governance has chosen the outside auditor
    When the engagement is to be ordered
    Then the order is placed in corporate purchasing
    And the choice of auditor is not made in Procurement
