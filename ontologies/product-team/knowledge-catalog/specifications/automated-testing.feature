# id: pt:catalog/specification/automated-testing
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/automated-testing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/knowledge-catalog/glossary.md (Release); guidelines/product-ontology/README.md (rules 2 and 3, Established); mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5, 7, 8, 15)
# Roles are from the Product Team graph (accepted, approval round 4a). No coverage levels, times or thresholds are stated because none is recorded.
# The Product engineer's approval of a drafted test rests on the graph's candidate secondary mode (AI-led and human-approved).
# Settled: the check result is accepted as evidence, or the team declares the change with its own proof; use of the
#          Technical Team's tooling is optional (Product Development 3; open register 2 confirmation 16).
Feature: Automated testing
  Testing the product against its contracts and catalog rules before release.

  # Graph description; Product Team glossary, Release ("built and verified in the pipeline").
  Scenario: A built change is tested against the product's contracts before release
    Given a change to the product has been built
    When the tests run in the pipeline
    Then each test checks the product against an approved contract or catalog rule
    And the result is recorded for the change

  # Product Team glossary, Release; context map, "Product engineering | DevOps | releases";
  # Product Team decisions-steward-survey.md, Product Development 7 ("a failing change is never released").
  Scenario: A change whose tests fail is not released
    Given the tests for a built change have failed
    When the change is considered for release
    Then it is not passed to DevOps as a release
    And no one may release it over the failed tests
    And the change returns to Product engineering

  # Product Team decisions-steward-survey.md, Product Development 7.
  Scenario: A change passes to DevOps only once the Product engineer has approved it and its tests pass
    Given a built change has been approved by the Product engineer
    When its automated tests pass
    Then it is passed to DevOps as a release

  # Product Team decisions-steward-survey.md, Product Development 7 ("a broken test is fixed as its own change").
  Scenario: A broken test is fixed as a change of its own
    Given a change fails because a test itself is wrong
    When the test is to be fixed
    Then the fix to the test is made as a change of its own, approved and tested like any other
    And the failing change is not released until its tests pass

  # Product Team decisions-steward-survey.md, Product Development 15 (synthetic or masked data in development stores).
  Scenario: Tests run on synthetic or masked data
    Given tests are to be run for a change
    When their test data is chosen
    Then it is synthetic or masked
    And customer or production personal data is used only under an exception granted in Security policy & risk

  # Product Team decisions-steward-survey.md, Product Development 5.
  Scenario: A model change is tested with fitting evaluation tooling when offered, otherwise with the team's own tests
    Given a model the product's AI depends on changes
    When the change to the product is tested
    Then evaluation tooling fit for the new model is used if the Technical Team offers it
    And otherwise the team's own tests are used and the missing evaluation is recorded as a gap

  # Graph mode reason: "AI writes new tests, which a role approves".
  @proposed
  Scenario: A drafted test is used only once the Product engineer has approved it
    Given a new test has been drafted by AI
    And the Product engineer has not approved it
    Then the test is not run as one of the product's tests
    When the Product engineer approves the test
    Then it runs with the product's other tests

  # Guidelines rule 2 (Established); domain map, Product engineering.
  Scenario: Tests are written to approved contracts, not drafts
    Given a contract change has been drafted and not approved
    When tests are written for it
    Then no test of the product is made to check the drafted contract

  # pt:journey/mandatory-change-implementation, stage 4; Management policy, point 3.
  Scenario: A mandatory change is tested in the team's own product like any other change
    Given the team has built a declared mandatory change in its own product
    When the change is to be released
    Then it is tested against the product's contracts before release
