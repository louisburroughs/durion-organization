# id: bss:catalog/specification/budget-and-limit-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/sourcing-advisor
# capability: bss:capability/budget-and-limit-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement", "Funding",
#          "Buying services from outside"; Decisions from review, "Who sets the limits ..." and "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (rows "team budgets" and "sourcing and vendor advice"),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-054),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5; Finance other 16),
#          ontologies/management/domain-models/decisions-steward-survey.md (D-07, R-31: the route above a limit),
#          ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-020)
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/financial-advice-is-advisory,
#        bss:catalog/policy/alternatives-when-a-plan-does-not-fit, pt:catalog/invariant/consensus-not-voting
# Scenarios cover only what recorded sources settle.
# No scenario covers what follows when the review finds guidance wrong: it is an open question in the capability entry.
Feature: Budget and limit guidance
  Advises a team on how to buy within its budget and the outside-buying limits the Management Team sets.
  The team buys; guidance never becomes approval.

  Background:
    Given a Product Team that has stated what it plans to buy from outside

  Scenario: A team is shown how its planned buying fits within its budget and the published limits
    Given the outside-buying limits set by the Management Team are published in the service catalog
    And the team has shared the budget line and amount for its planned buying with its request
    When the team asks the Business Support Team for budget and limit guidance
    Then the team receives guidance on how its planned buying fits within its budget
    And the team receives guidance on how its planned buying fits within the published outside-buying limits
    And the decision on what to buy stays with the team

  Scenario: The team buys; the guidance approves nothing and orders nothing
    Given the team has received budget and limit guidance
    When the team decides to buy within its limits
    Then the team places its own order
    And no approval from the Business Support Team is needed for the purchase
    And no order or payment is made by the Business Support Team
    And no charge for the guidance is made to the team

  Scenario: Guidance states the limits as published and changes none
    Given the outside-buying limits set by the Management Team are published in the service catalog
    When budget and limit guidance is given
    Then each outside-buying limit is stated as the service catalog publishes it
    And no limit is set, changed or waived by the guidance

  Scenario: Planned buying that does not fit the budget leads to alternatives, not a refusal
    Given the planned buying does not fit the team's budget
    When budget and limit guidance is given
    Then the guidance states that the planned buying does not fit the budget
    And the team is pointed to the funding, phasing or cost alternatives that Financial Advisory sets out
    And the choice among them stays with the team

  Scenario: Limits with no values are recorded as not given and the journey goes on
    Given the outside-buying limits have no published values
    When the team asks the Business Support Team for budget and limit guidance
    Then the guidance on the limits is recorded as "not given, values missing"
    And no planned buying is presented as within or above a limit
    And the team's journey goes on without waiting for the limits

  Scenario: No budget to guide within is recorded as not given and the journey goes on
    Given no budget exists for the team's planned buying
    When the team asks the Business Support Team for budget and limit guidance
    Then the guidance on the budget is recorded as "not given, values missing"
    And no fit within a budget is stated
    And the team's journey goes on without waiting for a budget

  Scenario: The guidance is reviewed by a person before the team receives it
    Given budget and limit guidance has been prepared for the team
    When the Sourcing advisor has not yet reviewed it
    Then the guidance is not given to the team
    And the review is of the guidance and not of the team's purchase, order or budget

  Scenario: Planned buying above a limit is pointed to the above-limit route
    Given the outside-buying limits set by the Management Team are published in the service catalog
    And the planned buying is above a published outside-buying limit
    When budget and limit guidance is given
    Then the guidance states that the planned buying is above that limit
    And the team is pointed to the Management Team's above-limit purchase decision, where the CEO decides the one case and the Corporate secretary records it and returns it to the team
    And nothing is sent to the Management Team by the guidance
    And the purchase is not presented as approved or refused
    And no limit is set, changed or waived by the guidance
