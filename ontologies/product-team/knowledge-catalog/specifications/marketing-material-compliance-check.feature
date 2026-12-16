# id: pt:catalog/specification/marketing-material-compliance-check
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/marketing-material-compliance-check
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3 and 8),
#          bss:catalog/contract/marketing-compliance-guidance (guarantees 4 and 5),
#          pt:catalog/contract/marketing-materials-production, pt:catalog/contract/campaign-management
# rules: bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not covered, because undecided: which advertising and marketing-consent rules apply by channel and jurisdiction;
#          what happens to material in circulation that fails a re-check.
# See Open questions in capabilities/marketing-material-compliance-check.md.
Feature: Marketing material compliance check
  The team's own check of its marketing material against advertising and marketing-consent rules,
  using Business Support's guidance.

  Scenario: The team checks its own material using Business Support's guidance
    Given a piece of marketing material has been drafted for release or for a campaign
    When the team checks the piece against Business Support's marketing compliance guidance
    Then the check is recorded as passed or not passed for the piece
    And Business Support has checked nothing of the team's material

  Scenario: A piece that has not passed the check is not released or used
    Given a piece of marketing material has not passed the check
    When it is to be released or used in a campaign
    Then it is not released or used

  Scenario: Material made with a flagged method or template is re-checked
    Given a method or template the team used is flagged as carrying a superseded constraint
    When the team is told of the flag
    Then the team re-checks its own material made with that method or template
    And the method stays available while flagged
