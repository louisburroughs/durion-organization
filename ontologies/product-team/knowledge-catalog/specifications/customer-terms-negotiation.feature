# id: pt:catalog/specification/customer-terms-negotiation
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/customer-terms-negotiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Sales & customer contracts; Pricing & subscriptions;
#          Decisions from review, customer credit and non-payment), ontologies/product-team/domain-models/context-map.md
#          (plans & prices), bss:catalog/contract/contract-negotiation-support (guarantees 3 and 5),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2 and 15),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-63),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-41)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: a negotiation that ends without agreement or by withdrawal; the order of negotiation
# and drafting; the limits' figures (not yet set or published).
# See Open questions in capabilities/customer-terms-negotiation.md.
Feature: Customer terms negotiation

  Scenario: Commercial terms are agreed on the plans and prices the team has set
    Given the team has set its plans and prices
    And a customer and the team have terms to agree
    When the Account executive and the customer agree the commercial terms
    Then the agreed terms rest on the plans and prices the team has set
    And the agreed terms are recorded as agreed

  Scenario: Agreed terms bind nobody until the contract is signed
    Given the Account executive and a customer have agreed commercial terms
    When the terms are recorded as agreed
    Then no contract is signed by the negotiation
    And neither Durion nor the customer is bound until the contract is signed under the right authority

  Scenario: The team decides every term
    Given the team has asked Business Support for support in a negotiation
    And a position on the terms in question has been given
    When a term is accepted or refused
    Then the decision is the Account executive's for the team
    And the position remains advice

  Scenario: No customer credit is agreed
    Given a customer asks to pay subscription fees on credit
    When the terms are negotiated
    Then payment is by card on file or prepayment
    And no customer credit is agreed

  Scenario: Negotiation goes on while a trade-screening match is pending
    Given a prospect has been referred for trade screening
    And a match is pending with Compliance
    When the Account executive and the prospect negotiate terms
    Then the negotiation may go on
    And the agreed terms do not go to signature until the result is clear

  Scenario: A blocked screening result ends the negotiation
    Given a blocked result for a prospect has come back from Compliance
    When terms are to be agreed with the prospect
    Then no terms are recorded as agreed
    And the opportunity is closed

  Scenario: A negotiated expansion is one request with any renewal
    Given a customer asks for an expansion that needs negotiated terms, at the same time as a renewal
    When the terms are negotiated
    Then the expansion and the renewal are negotiated as one request
    And the terms are recorded as agreed only once the setup is agreed with them

  Scenario: A discount inside the agreed range is granted by the Account executive
    Given the team has agreed by consensus a plan's prices and the discount range that may be granted on it
    When a customer asks for a discount inside that range
    Then the Account executive may grant it for the team
    And no further consensus is needed

  Scenario: A discount outside the agreed range needs the team's consensus
    Given the team has agreed a discount range for a plan
    When a customer asks for a discount outside that range, or another term outside the set plans and prices
    Then the term is recorded as agreed only once the team's consensus on it is recorded
    And a price beyond the Management Team's pricing limit goes to Governance as a request through Price setting

  Scenario: A customer contract is approved by its terms, not its value, before Signature routing
    Given the Account executive and the customer have agreed terms
    When the contract is approved inside Sales & customer contracts
    Then standard terms at published prices, or within the agreed discount range, are approved by the Account executive alone
    And a discount beyond that range but within the team pricing limit, or a plan exception, is approved only once the team's consensus is recorded
    And a price above the team pricing limit takes the above-limit route
    And a term outside the published standard terms goes to the Management Team to sign, whatever the value
    And the approval is recorded so that Signature routing finds it on record, and nothing is signed here

  Scenario: A discount's value is also capped by the one-purchase dollar figure
    Given a customer asks for a discount inside the range the team agreed
    When its value is measured against the dollar figure that caps one purchase a team makes alone
    Then a discount whose value is above that figure is not agreed by the Account executive alone
    And while no first operating budget has set the figure, no dollar figure is applied and none is invented
