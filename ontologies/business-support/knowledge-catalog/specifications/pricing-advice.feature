# id: bss:catalog/specification/pricing-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/pricing-and-budget-advisor
# capability: bss:capability/pricing-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; scope decisions; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Financial Advisory -> Product Teams),
#          ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          mgmt:rag/organizational-operating-model (section 09; evidence, a working draft),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 7),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-027, bss3-029, bss3-032, P-31, R-31),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, bss4-048, pt4-050, pt4-051)
# rules: bss:catalog/policy/financial-advice-is-advisory,
#        mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team,
#        pt:catalog/invariant/consensus-not-voting
# Written for bss:journey/new-product-economics, stage 1. Roles named here are accepted roles (approval round 4a).
# Scenarios cover only what recorded sources settle. No scenario is written for a pricing limit not yet published in the service catalog (values set, P-31 and P-03; no dollar amount for the cap);
# see the capability entry's open questions.
Feature: Pricing advice
  Advises a team on pricing options within the published pricing limits.
  The pricing decision stays with the team; advice never becomes approval.

  Background:
    Given a Venture proposer who is costing the business model of a proposed product
    And the team pricing limit set by the Management Team is published in the service catalog

  Scenario: Pricing options are set out within the published pricing limits
    When the Venture proposer asks the Business Support Team for pricing advice
    Then the Pricing and budget advisor sets out pricing options and the effect of each
    And every option is within the published team pricing limit as it would apply to the proposed product
    And the options are given as advice

  Scenario: Pricing advice for a proposed product rests on cost estimates and comparable products
    Given the proposed product has no product results
    When the Venture proposer asks the Business Support Team for pricing advice
    Then the pricing options are grounded in cost estimates and comparable products
    And no profit participation figure is given for the proposed product

  Scenario: The pricing decision stays with those who asked
    Given pricing options have been given as advice
    When those who asked settle on a price within the published team pricing limit that is not one of the options
    Then their decision stands
    And no approval from the Business Support Team is needed for the decision

  Scenario: A preferred price outside the limit goes to Governance as a request
    Given pricing options have been given as advice
    When those who asked prefer a price outside the published team pricing limit
    Then no option outside the limit is given as advice
    And the price goes from Price setting to Governance as a request
    And the Business Support Team does not make the request on their behalf

  Scenario: Pricing advice does not authorize the proposed product
    Given pricing options have been given for the proposed product
    When the proposal goes to the Management Team
    Then the decision on whether the proposal becomes a new venture stays with the Management Team
    And the pricing advice is not presented as that decision

  Scenario: The advice is not charged
    When pricing advice is given
    Then no charge for the advice is made to those who asked

  # Third open register, pt3-027 (10 December 2026).
  Scenario: The effect of a pricing option is given as advice, not as revenue expectations
    Given an existing product's team considers a pricing option that it has not agreed
    When Revenue expectation forecasting asks the Business Support Team for the effect of that option
    Then the effect is calculated as part of the advice request, with no Business Support approval of the request
    And the effect is labelled "effect of a pricing option", never "revenue expectations"
    And it goes back only to the advice request, never to Operating budget planning or the forecast
    And the advice states that it rests on an option not yet agreed
