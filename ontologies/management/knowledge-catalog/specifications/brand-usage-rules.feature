# id: mgmt:catalog/specification/brand-usage-rules
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/brand-usage-rules
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/marketing-method-lifecycle, stage 4),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-brand-change, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate description and mode reason)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Decided in Strategy & Governance 10 and Marketing & Analytics Enablement 9 (decisions-steward-survey.md of the
# Management and Business Support teams): the approver, the consequence of a finding, how methods carry the rules.
# Not covered, because undecided: what the rules say;
# material that names both the corporation and a product.
# See Open questions in capabilities/brand-usage-rules.md.
Feature: Brand usage rules

  @proposed
  Scenario: A use of the corporate brand is checked against the current usage rules
    Given the corporate brand usage rules are current
    And a drafted marketing method or template uses the corporate brand
    When the use is checked against the usage rules
    Then a brand use finding is recorded in Brand & corporate communications
    And the Brand and communications steward can review the finding after it is recorded

  Scenario: The usage rules are not applied to a product brand
    Given material uses a product brand and not the corporate brand
    When it is brought to Brand & corporate communications to be checked
    Then no corporate brand usage rule is applied to it
    And the product brand stays with its Product Team

  Scenario: A change to the usage rules that has not been approved does not become a rule
    Given a change to the corporate brand usage rules has been drafted
    And the change has not been approved
    When the change is asked to take effect
    Then the current usage rules stay as they were

  Scenario: An approved change to the usage rules becomes current
    Given a change to the corporate brand usage rules has been drafted
    When the change is approved
    Then the updated usage rules are current
    And later checks apply the updated usage rules

  Scenario: A brand refresh is approved by the brand role and a new brand element by consensus
    Given a change to the corporate brand has been drafted
    When the change is a refresh of an existing brand element
    Then the brand role approves it
    When the change is a new brand element
    Then the Management Team approves it by consensus

  Scenario: A finding of non-conformity is advice unless the rule is an approved standard
    Given a use of the corporate brand does not conform to a usage rule
    When the rule has not been approved as a standard
    Then the finding is advice
    And nothing is held back on it

  Scenario: Other teams' methods and design systems point to the brand rules
    Given a shared method or a design system uses the corporate brand
    When it is published
    Then it points to the brand rules in Brand and corporate communications
    And it does not restate them

  Scenario: Business Support sets none of the usage rules
    Given the Marketing methods steward is aligning a shared marketing method with the corporate brand
    When the method is aligned
    Then the usage rules stay in Brand & corporate communications
    And Business Support sets and holds none of the corporate brand
