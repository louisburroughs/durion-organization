# id: mgmt:catalog/specification/brand-usage-rules
# status: draft
# steward: TBD
# capability: mgmt:capability/brand-usage-rules
# sources: ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/marketing-method-lifecycle, stage 4),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-brand-change, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate description and mode reason)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not covered, because undecided: how far a shared method or template carries the usage rules;
# what a finding of non-conformity leads to; who approves a change to the rules; what the rules say;
# material that names both the corporation and a product.
# See Open questions in capabilities/brand-usage-rules.md.
Feature: Brand usage rules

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

  Scenario: Business Support sets none of the usage rules
    Given the Marketing methods steward is aligning a shared marketing method with the corporate brand
    When the method is aligned
    Then the usage rules stay in Brand & corporate communications
    And Business Support sets and holds none of the corporate brand
