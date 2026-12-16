# id: bss:catalog/specification/expense-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/pricing-and-budget-advisor
# capability: bss:capability/expense-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; scope decision "Funding"; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Financial Advisory -> Product Teams; row "product results"),
#          mgmt:rag/organizational-operating-model (section 09; evidence, a working draft),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-034),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-080)
# rules: bss:catalog/policy/financial-advice-is-advisory, bss:catalog/policy/alternatives-when-a-plan-does-not-fit,
#        pt:catalog/invariant/consensus-not-voting
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle.
Feature: Expense advice
  Advises a team on planned and recurring expenses and how they affect its product economics and budget.
  The team decides; advice never becomes approval.

  Background:
    Given a Product Team that is drafting or revising its operating budget
    And the team has stated a planned or recurring expense
    And the Team finance steward holds the team's draft operating budget

  Scenario: A team is shown how an expense affects its product economics and its budget
    Given the team has shared its product results with its advisor
    When the team asks the Business Support Team for expense advice
    Then the team receives advice on how the expense affects its product economics
    And the team receives advice on how the expense affects its operating budget
    And the decision on the expense stays with the team

  Scenario: The team decides, whatever the advice says
    Given the team has received advice that the expense does not fit its operating budget
    When the team decides by consensus to go ahead with the expense
    Then the team's decision stands
    And no approval from the Business Support Team is needed for the decision

  Scenario: An expense that does not fit leads to alternatives, not a refusal
    Given the expense does not fit the team's operating budget
    When the expense advice is given
    Then the advice states that the expense does not fit
    And the team is offered funding, phasing or cost alternatives
    And the choice among them stays with the team

  Scenario: Advice pays nothing and records nothing in the books
    When the team receives expense advice
    Then no payment, reimbursement or entry in the books is made by the Business Support Team
    And no charge for the advice is made to the team

  Scenario: Without product results or a forecast, partial advice still goes out
    Given the team has no product results or no forecast to share
    When the team asks the Business Support Team for expense advice
    Then the team receives partial advice on how the expense affects its budget alone
    And the advice names the inputs that were missing

  Scenario: The advisor works from what the team shares
    When the team asks the Business Support Team for expense advice
    Then the advice rests on the product results, forecast and recorded spend the team shared with its request
    And the Business Support Team reads no forecast or spend report of the team directly

  Scenario: The advice is reviewed before the team receives it
    Given expense advice has been prepared for the team
    When the Pricing and budget advisor has not yet reviewed it
    Then the advice is not given to the team

  # Third open register, bss3-034 (10 December 2026).
  Scenario: Only what the team shares of its budget reaches sourcing advice
    Given the team asks for sourcing advice on a purchase
    And the team shares a budget line and an amount with its request
    When sourcing advice is prepared for the team
    Then Sourcing & purchasing advice receives only that budget line and amount
    And nothing else of the team's budget passes to it automatically
