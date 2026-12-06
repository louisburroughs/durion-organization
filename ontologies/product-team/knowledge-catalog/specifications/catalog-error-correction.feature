# id: pt:catalog/specification/catalog-error-correction
# status: draft
# steward: TBD
# capability: pt:capability/catalog-error-correction
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, role edges);
#          ontologies/product-team/domain-models/journey-map.md (Halting and correcting the product's AI agent, stages 4 and 5;
#          Correcting a wrong catalog entry, stages 2, 3, 5 and 6); pt:catalog/contract/catalog-version-history (guarantee 3)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes; pt:catalog/policy/domain-agents-propose-stewards-decide
# Not covered, because undecided: whether the corrected meaning also needs Meaning approval and who gives it;
# which moment counts as "in force"; whether and how customers given a wrong answer are told; when a catalog
# error is reported as risk. See Open questions in capabilities/catalog-error-correction.md.
Feature: Catalog error correction

  Background:
    Given an approved catalog entry has been found wrong

  Scenario: A correction stands only once the Catalog steward has approved it
    Given a correction of the entry has been drafted
    When the Catalog steward has not approved it
    Then the correction does not stand
    And the approved catalog is unchanged

  Scenario: The wrong version stays in the catalog history
    When the Catalog steward approves the correction
    Then the corrected entry is a new version in the approved catalog
    And the wrong version stays in the history as it was approved, with when it ceased to be in force

  Scenario: What relies on the entry is told what was wrong and since when
    Given the Catalog steward has approved the correction
    When the notice of the correction is issued
    Then the Contract and tool curator, Customer support, Customer onboarding & education and Product engineering are told what was wrong and since when
    And nobody is told before the Catalog steward has approved the notice

  Scenario: The catalog is corrected before contracts, tools and code follow it
    Given the product's AI agent acted wrongly on the entry
    When the cause is corrected
    Then the corrected entry stands in the catalog before contracts, the agent's tools and code are changed to follow it

  Scenario: The correction changes nothing that relies on the entry
    When the correction is made
    Then no contract, tool, support answer, help content or product code is changed by it
    And the product's AI agent is neither halted nor restored by it
