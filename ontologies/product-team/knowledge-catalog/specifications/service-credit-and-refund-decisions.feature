# id: pt:catalog/specification/service-credit-and-refund-decisions
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-success-partner
# capability: pt:capability/service-credit-and-refund-decisions
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Customer success & accounts; Decisions from review:
#          what the team owes a customer after signature, which subdomain decides a credit or refund, no separate
#          limit, where Business Support's advice sits),
#          ontologies/product-team/domain-models/context-map.md (decided credits and refunds out to the Management
#          Team; the two advice rows in),
#          ontologies/product-team/domain-models/journey-map.md (Deciding a service credit or refund; Tracking spend
#          against the budget and acting on variances),
#          mgmt:catalog/contract/refund-and-credit-issuance (guarantees 3 and 4)
# rules: pt:catalog/policy/team-decides-service-credits-and-refunds,
#        pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit,
#        bss:catalog/policy/financial-advice-is-advisory,
#        bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog,
#        pt:catalog/policy/team-keeps-its-customer-contract-register
# decisions: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7);
#            ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7, 10 and 11);
#            ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, P-31, P-64);
#            ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-17);
#            ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-18)
# Not covered, because undecided: a check against a limit whose draft value (one month's fees, P-31; its meaning,
# P-17) is not yet published and whose dollar cap (rule P-03) has no dollar amount until the budgets are approved; whether the decision is one role's or the team's by consensus; a credit or refund due at a
# subscription's ending or a product's wind-down; a refund that is not issued, fails or is returned; how the cost
# reaches the team's budget. See Open questions in capabilities/service-credit-and-refund-decisions.md.
Feature: Service credit and refund decisions

  Scenario: A credit or refund decided within the team pricing limit is passed to central billing to issue
    Given a customer has asked for a credit or refund, or a missed service level or complaint suggests one is owed
    And a credit or refund within the team pricing limit has been recommended for the case
    And the Customer success partner has approved it
    When the decision is made
    Then the decided credit or refund is passed to Revenue collection & billing operations to be issued through central billing
    And the team issues nothing itself

  @proposed
  Scenario: Nothing is passed on until a person has approved the decision
    Given a credit or refund has been recommended for a case
    And the Customer success partner has not approved it
    When the credit or refund is to be passed to central billing
    Then nothing is passed on
    And nothing changes for the customer

  Scenario: A decision to give no credit or refund passes nothing to central billing
    Given a case for a credit or refund
    When the Customer success partner approves the decision that none is given
    Then the decision is recorded for the case
    And nothing is passed to Revenue collection & billing operations

  Scenario: Business Support's advice does not decide
    Given a case for a credit or refund
    And advice on what the contract obliges or on the financial effect has been asked for from Business Support
    When the advice arrives, or does not arrive
    Then the decision stays with the team in Customer success & accounts
    And the advice is not treated as an approval or a refusal

  Scenario: Credits and refunds fall under the team pricing limit and no other
    Given a case for a credit or refund
    When a separate limit for credits and refunds is asked for
    Then none is applied
    And the team pricing limit that Governance sets and Business Support publishes is the one the decision falls under

  Scenario: A credit or refund above the team pricing limit goes to the Management Team
    Given a case for a credit or refund
    And the credit or refund is above the team pricing limit, by the one limit check against the value published in the service catalog
    When the team plans it
    Then the Management Team decides it, as for signature
    And nothing above the limit is passed to Revenue collection & billing operations on the team's decision

  # Open register 3, pt3-025 and mgmt3-047 (ROUND-2-OUTCOME 2.1): the request command, the one answer event,
  # and the exception travelling with the credit or refund on the existing contract.
  @proposed
  Scenario: Governance's recorded exception travels with the above-limit credit or refund to central billing
    Given the team has sent a planned credit or refund above the team pricing limit to Governance as a request
    When Governance's answer arrives as a recorded exception
    Then the Customer success partner approves the decision
    And the decided credit or refund goes to Revenue collection & billing operations together with the recorded exception
    And nothing goes from Governance straight to central billing

  Scenario: A credit or refund Governance declines is not passed on
    Given the team has sent a planned credit or refund above the team pricing limit to Governance as a request
    When Governance's answer arrives as a decline
    Then nothing is passed to Revenue collection & billing operations
    And the team pricing limit is unchanged

  # Open register 3, P-64 (The Board, 10 December 2026; draft): the measure against the limit.
  Scenario: A credit or refund is measured with the customer's other discretionary credits and refunds of the last 12 months
    Given a customer has received discretionary credits or refunds in the last 12 months
    And a further credit or refund is considered for the same customer
    When it is measured against the team pricing limit
    Then the amount counted is the new amount plus every discretionary credit or refund to that customer in the last 12 months
    And credits promised in the signed contract are not counted

  # Open register 4, P-17 (The Board, 11 December 2026; draft): what "one month's fees" means. The dollar cap
  # (P-03) applies on top, but its dollar amount is not known until the budgets are approved, so no scenario checks it.
  Scenario: One month's fees is the current monthly fee for the product concerned
    Given a credit or refund is considered for a customer
    When "one month's fees" is worked out for the team pricing limit
    Then it is the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes
    And for a yearly plan it is one twelfth of the yearly fee for the current plan year
    And only the fee for the product the credit or refund concerns counts
    And one-off fees for setup, migration or training are left out

  Scenario: A service credit after a breach is decided here within the team pricing limit
    Given a breach has affected a customer and a service credit, including one in a settlement, is asked for
    When the credit is within the team pricing limit
    Then it is decided in Customer success & accounts by this capability, and no other capability decides it
    And a credit above the limit is decided by the Management Team

  Scenario: A decision commits no spend the agreed budget does not hold
    Given a credit or refund has been decided
    When it is passed on
    Then it commits no spend outside the team's agreed budget
    And its cost reaches the team from the books once issued, as a cost that reduces net subscription profit

  Scenario: At a wind-down, refunds of unused prepayments are not decided here
    Given a product is being wound down under a retirement decision
    When unused prepayments are to be refunded
    Then they are refunded by rule under the retirement decision and not decided here
    And a discretionary credit is still decided in Customer success & accounts until the team is gone, and by Product portfolio management after that

  # Open register 5, P-18 (The Board, 11 December 2026; draft). The dollar cap applies to the whole credit,
  # but its dollar amount is not known until the budgets are approved, so no scenario checks it.
  Scenario: A credit that concerns several products is split by product
    Given a credit or refund is considered that concerns more than one product
    And the team states in its request how the credit is split by product
    When it is measured against the team pricing limit
    Then each part is tested against the current monthly fee of the product it concerns
