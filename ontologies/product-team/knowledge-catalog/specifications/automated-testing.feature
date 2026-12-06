# id: pt:catalog/specification/automated-testing
# status: draft
# steward: TBD
# capability: pt:capability/automated-testing
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/knowledge-catalog/glossary.md (Release); guidelines/product-ontology/README.md (rules 2 and 3, Established); mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
# Roles are candidates from the Product Team graph. No coverage levels, times or thresholds are stated because none is recorded.
# The Product engineer's approval of a drafted test rests on the graph's candidate secondary mode (AI-led and human-approved).
# Not specified because undecided: whether a change may be released over a failed test, and by whom; whether tests may use
#          customer or production data; whether the Technical Team's tooling for a mandatory change carries tests the team
#          must run, or shows the change done.
Feature: Automated testing
  Testing the product against its contracts and catalog rules before release.

  # Graph description; Product Team glossary, Release ("built and verified in the pipeline").
  Scenario: A built change is tested against the product's contracts before release
    Given a change to the product has been built
    When the tests run in the pipeline
    Then each test checks the product against an approved contract or catalog rule
    And the result is recorded for the change

  # Product Team glossary, Release; context map, "Product engineering | DevOps | releases".
  Scenario: A change whose tests fail is not released
    Given the tests for a built change have failed
    When the change is considered for release
    Then it is not passed to DevOps as a release
    And the change returns to Product engineering

  # Graph mode reason: "AI writes new tests, which a role approves".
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
