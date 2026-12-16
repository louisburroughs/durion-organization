# id: mgmt:catalog/specification/sales-tax-oversight
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/sales-tax-oversight
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Tax & statutory filings; Revenue collection &
#          billing operations; Accounting & financial reporting; Decisions from review, billing service
#          separate from the finance system),
#          ontologies/management/domain-models/context-map.md (Accounting & financial reporting to Tax &
#          statutory filings; Billing service provider),
#          ontologies/management/domain-models/journey-map.md (Setting up a product or plan in central billing;
#          Filing tax returns and statutory financial filings),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles)
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 13)
# Not covered, because undecided: what the check compares and what counts as a difference; what the check
# does at the set-up of a new place; the division of sales tax work with billing provider management.
# See Open questions in capabilities/sales-tax-oversight.md.
Feature: Sales tax oversight

  @proposed
  Scenario: Sales tax handled by the billing provider that agrees with the books is recorded as checked
    Given the billing provider's sales tax figures have been supplied from Revenue collection & billing operations
    And the financial records have been supplied from Accounting & financial reporting
    When the provider's sales tax figures are compared with the books
    And the figures agree
    Then the check is recorded as showing no difference

  Scenario: A difference is flagged for the Financial controller's review
    Given the billing provider's sales tax figures have been supplied from Revenue collection & billing operations
    And the financial records have been supplied from Accounting & financial reporting
    When the provider's sales tax figures are compared with the books
    And the figures do not agree
    Then the difference is flagged for the Financial controller's review
    And the check is not recorded as showing no difference

  Scenario: The check changes neither the books nor the billing service
    Given a difference has been flagged
    When the check ends
    Then nothing in the books has been changed
    And the configuration of the billing service has not been changed
    And nothing has been taken up with the billing provider from Tax & statutory filings

  Scenario: The check files nothing
    Given the billing provider handles sales tax
    When the provider's sales tax figures are compared with the books
    Then no tax return or statutory filing is prepared or filed by the check

  Scenario: The check works in the filing cycle, not at a plan's set-up
    Given a new plan is being set up in the standard billing service
    When its sales tax treatment is to be set
    Then it is set by billing service configuration before the plan goes live
    And sales tax oversight checks the plan's sales tax in the filing cycle

  Scenario: Tax & statutory filings decides each difference before anything is corrected
    Given a difference has been flagged
    When the difference has been decided in Tax & statutory filings
    Then the books or the billing service configuration are corrected as decided
    And nothing is corrected before the decision
