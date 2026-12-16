# id: bss:catalog/specification/profit-participation-calculation
# status: accepted
# version: 1.0.0
# steward: bss:role/profit-participation-calculator
# capability: bss:capability/profit-participation-calculation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Management Team; Product Teams),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the profit participation rules?"),
#          ontologies/product-team/domain-models/domain-map.md (Profit participation allocation),
#          mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027, bss-081, bss-095),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-091),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-01, P-20, P-37, P-42, P-49, bss3-035),
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-23),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-04, P-12, bss4-047, R-05),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-09, P-28)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support,
#        mgmt:catalog/policy/profit-sharing-follows-team-membership,
#        pt:catalog/policy/bonus-structure-within-corporate-rules
# Written for bss:journey/new-product-economics, stage 5, which leaves that journey by the decision of
# 7 December 2026 (Financial Advisory 10). Roles named here are accepted roles (approval round 4a).
# Scenarios cover only what recorded sources settle.
Feature: Profit participation calculation
  Calculates each team's profit participation under the Management Team's profit rules
  and issues the result to the team. Business Support applies the rules and does not decide them.

  Background:
    Given a Product Team whose product has a product-level P&L view

  Scenario: A team's profit participation is calculated under the rules in force
    Given the profit participation rules in force have been received from Accounting & financial reporting
    And the rules in force cover the team's product
    When the Profit participation calculator calculates the team's profit participation
    Then the calculation applies the profit participation rules in force to the product-level P&L view
    And the calculated allocation is returned to Accounting & financial reporting
    And the team is issued its profit participation once it has been confirmed against the books in Accounting & financial reporting
    And the issued profit participation lands in the team's Team budget & P&L

  Scenario: A figure that feeds pay is reviewed and confirmed before issue
    Given the team's profit participation has been calculated
    When the Profit participation calculator has reviewed and accepted the result
    And it has not yet been confirmed against the books in Accounting & financial reporting
    Then nothing is issued to the team

  Scenario: A figure not confirmed in Accounting & financial reporting is not issued
    Given the calculated allocation has been returned to Accounting & financial reporting
    When it is not confirmed against the books in Accounting & financial reporting
    Then nothing is issued to the team
    And the decline comes with a reason saying which team's figure or which total does not agree with the books
    And the profit participation is calculated again from that reason

  Scenario: A disputed figure goes first to Financial Advisory, then to Accounting on the rules
    Given the team has been issued its profit participation
    When the team disputes the figure
    Then the dispute is taken up first in Product economics & profit participation
    And a dispute about the rules goes on to Accounting & financial reporting
    And the Business Support Team supplies no rule of its own

  Scenario: No figure is given for a product with no profit
    Given the team's product runs on a funding envelope and has no profit yet
    When a profit participation is asked for the product
    Then no profit participation figure is calculated or issued for it

  Scenario: A case no rule covers is returned, not decided
    Given a case arises for the team's product that no profit participation rule in force covers
    When the Profit participation calculator calculates the team's profit participation
    Then no profit participation is calculated for that case
    And the case is returned to Accounting & financial reporting as undecided
    And the Business Support Team supplies no rule of its own

  Scenario: Nothing is calculated when no rule is in force
    Given no profit participation rule is in force
    When a profit participation is asked for
    Then no profit participation is calculated
    And nothing is issued to the team

  Scenario: The calculation allocates nothing and pays nothing
    Given the team has been issued its profit participation
    When the team allocates its share to marketing, bonuses or R&D
    Then the allocation is the team's own decision
    And the Business Support Team makes no payment and records nothing in the books

  # Third open register, R-01 (10 December 2026).
  Scenario: Issue is approved by someone other than the calculator
    Given the team's profit participation was calculated by one holder of the Profit participation calculator role
    And the calculated allocation has been confirmed against the books in Accounting & financial reporting
    When the issue to the team is to be approved
    Then it is approved by a different holder of the Profit participation calculator role
    And the person who calculated it cannot approve its issue

  # Third open register, P-20 (10 December 2026).
  Scenario: A credit or refund counts in the period the books record it
    Given a service credit or refund to a customer of the team's product is recorded in the books in a later period
    When the team's profit participation is calculated
    Then the credit or refund counts as a cost, and so lowers profit and participation, only in the period the books record it
    And no closed period is reopened for it
