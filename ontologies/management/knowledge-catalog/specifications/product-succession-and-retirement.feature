# id: mgmt:catalog/specification/product-succession-and-retirement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/product-succession-and-retirement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from review,
#          "Who carries out a product retirement ...?", "Who owns employment termination?"),
#          ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance to Human Resources),
#          mgmt:rag/organizational-operating-model ("Product evolution and succession"),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 12),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-139)
# rules: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team, mgmt:catalog/invariant/only-management-ends-employment
# Decided in Strategy & Governance 11 and other 20, Finance & Investor Relations 7 (decisions-steward-survey.md):
# consensus; end date to the money side; per-customer steps in customer off-boarding.
# Not covered, because undecided: what the decision is judged on; where the members of a retired product's team go next;
# a team that contests the decision. See Open questions in capabilities/product-succession-and-retirement.md.
Feature: Product succession and retirement

  Scenario: A retirement is decided by the Management Team and carried out by the Product Team
    Given a succession case for a product is before the Management Team
    When the Management Team decides that the product is retired
    Then the decision is recorded in Product portfolio management
    And the decision comes back to the product's team
    And the product's team carries out the retirement

  Scenario: A succession case the team has agreed may propose retirement
    Given a Product Team has agreed a succession case for its product
    When the case proposes retirement
    Then the proposal goes to the Management Team
    And the Management Team decides by consensus

  Scenario: The retirement decision reaches the money side with its end date
    Given the Management Team has decided that a product is retired
    When the decision is recorded
    Then the decision and its end date are passed to Revenue collection and billing operations and to Accounting and financial reporting

  Scenario: Per-customer steps of a retirement sit in customer off-boarding
    Given the Management Team has decided that a product is retired
    When a customer's steps are needed
    Then those steps are carried out in customer off-boarding, not in this capability
    And an unanswered customer's data follows the data rules after a set period

  Scenario: A Product Team's own agreement is not the decision
    Given a Product Team has agreed among its members that its product should be retired
    And the Management Team has not decided the retirement
    When the retirement is to be carried out
    Then the product is not retired on the team's agreement
    And the matter goes to the Management Team for decision

  Scenario: Analysis and a transition plan are not the decision
    Given analysis and a transition plan for a product have been prepared
    And the Management Team has not decided
    When the decision on the product is asked for
    Then no succession, transfer or retirement is shown as decided

  Scenario: The decision ends nobody's employment
    Given the Management Team has decided that a product is retired
    When members of the product's team will leave as a result
    Then the decision itself ends nobody's employment
    And each ending of employment is a termination decision in Employment & separation

  Scenario: The signal of the change names no person
    Given the Management Team has decided that a product is retired or transferred
    When the change is signalled to Employment & separation
    Then the signal says which product and which decision
    And the signal names no person

  # Business Support Legal 12; open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-139)
  Scenario: A retirement is confirmed complete in Product portfolio management
    Given a product's team has carried out a decided retirement
    And some of the product's data is kept under a legal hold or the retention schedule
    When the team reports that the retirement is complete
    Then the confirmation that the retirement is complete is recorded in Product portfolio management
    And the data kept under the hold or the schedule counts as done
    And the confirmation goes back to the team, whose retirement record takes it
