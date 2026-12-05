# id: pt:catalog/specification/product-retirement-execution
# status: draft
# steward: TBD
# capability: pt:capability/product-retirement-execution
# rules: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance,
#        mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: "Who carries out a product
#          retirement (customer notice, data return or deletion, ending contracts, switching off)?"; "How far do legal
#          holds and the retention schedule reach?"; "What the team decides, and what is reserved");
#          ontologies/product-team/domain-models/journey-map.md ("Retiring a product");
#          ontologies/business-support/domain-models/journey-map.md ("Ending and transfer of contracts on product
#          retirement, sale or spin-off", stage 6);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode)
# The step "an accountable person gives the notice" rests on the graph's candidate mode and its reason.
# Not specified because undecided: what a customer notice holds and when it is given; which steps are done here and
#          which in Customer off-boarding, Customer environment closure, Pricing & subscriptions and DevOps; what shows
#          that the retirement is complete and who confirms it; a customer who disputes the ending; what happens to the
#          team afterwards; a retirement decision changed after execution has begun.
Feature: Product retirement execution
  Carrying out a retirement the Management Team has decided: giving customers notice, returning or deleting their
  data, ending contracts and switching the product off.

  Scenario: A retirement the Management Team has decided is carried out
    Given the Management Team has decided to retire the product
    And the customer contracts to be ended are listed in the customer contract register
    When the Retirement coordinator carries out the retirement
    Then an accountable person gives the product's customers notice
    And each customer's data is returned or deleted under the data rules from Records management & retention
    And the product's customer contracts are ended
    And the product is switched off

  Scenario: Nothing is carried out without the Management Team's decision
    Given the Management Team has not decided to retire the product
    When a retirement of the product is asked for
    Then no customer is given notice, no data is deleted, no contract is ended and the product stays on
    And the retirement remains a decision of the Management Team

  Scenario: Customer data under a legal hold is not deleted
    Given the Management Team has decided to retire the product
    And a legal hold covers some of a customer's data
    When the customer's data is to be deleted
    Then the data the legal hold covers is kept
    And the retirement is not recorded as complete on the ground that the data was deleted

  Scenario: The retirement signs nothing above the delegated limit and ends nobody's employment
    Given the Management Team has decided to retire the product
    And a termination needs a signature above the delegated limit
    When the retirement is carried out
    Then the termination is signed by the Management Team, not by the retirement
    And the retirement has ended nobody's employment
