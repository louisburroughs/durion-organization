# id: pt:catalog/specification/catalog-error-correction
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/catalog-error-correction
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, role edges);
#          ontologies/product-team/domain-models/journey-map.md (Halting and correcting the product's AI agent, stages 4 and 5;
#          Correcting a wrong catalog entry, stages 2, 3, 5 and 6); pt:catalog/contract/catalog-version-history (guarantee 3);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1, 12 and 13)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes; pt:catalog/policy/domain-agents-propose-stewards-decide; pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Decided 7 December 2026: the Catalog steward approves under the team's decision rights (Product Ontology 1); the
# Technical rule correction method is optional coaching (Product Ontology 12); a correction takes Data governance's
# approved assessment as input, the notice crosses on "grounded answers", Support request handling tells affected
# customers, and a rule needing remodeling goes in as a scope change through Product roadmap & improvement
# (Product Ontology 13).
# Decided 7 December 2026 (Product Evolution 16): a version is in force from release, so "since when" is the release
# that carried the wrong version.
# Not covered, because undecided: when a catalog error is reported as risk.
# See Open questions in capabilities/catalog-error-correction.md.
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

  Scenario: A correction rests on Data governance's approved assessment
    Given no assessment of the wrong entry has been approved in Data governance
    When a correction is asked for
    Then no correction is drafted

  Scenario: The notice crosses on grounded answers and Support tells the customers
    Given the Catalog steward has approved the correction and its notice
    When the notice is issued to Customer support
    Then it crosses on the "grounded answers" row
    And the customers given a wrong answer are told through Support request handling, not by this capability

  Scenario: A rule needing remodeling goes in as a scope change
    Given the wrong entry is a rule that cannot be corrected without changing the model
    When the correction is considered
    Then the rule is put in as a scope change through Product roadmap & improvement
    And it is not remodeled here

  Scenario: A correction does not wait for the Technical correction method
    Given the team has not asked for the Technical Team's rule correction method
    When an entry found wrong is corrected
    Then the correction goes ahead without it
