# id: bss:catalog/specification/budget-planning-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/pricing-and-budget-advisor
# capability: bss:capability/budget-planning-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Service Management; scope decisions),
#          ontologies/business-support/domain-models/context-map.md (Financial Advisory -> Product Teams),
#          mgmt:rag/organizational-operating-model (section 09; evidence, a working draft),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 16),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-19),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 8)
# rules: bss:catalog/policy/financial-advice-is-advisory, pt:catalog/invariant/consensus-not-voting,
#        mgmt:catalog/policy/hiring-within-corporate-procedures
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle;
# see the capability entry's open questions for the rest.
Feature: Budget planning advice
  Helps a team draft and review its budget against its actual product results.
  The team decides; advice never becomes approval.

  Background:
    Given a Product Team that has identified, by consensus, a need for a new member
    And the Team finance steward holds the team's draft operating budget with the planned hire in it

  Scenario: A planned hire is reviewed against the team's actual product results
    Given the team has shared its product results with its advisor
    When the team asks the Business Support Team for budget planning advice
    Then the Pricing and budget advisor reviews the draft operating budget against the actual product results
    And the team receives advice on whether the planned hire fits its operating budget
    And the decision on the operating budget stays with the team

  # Reworded for the third open register, P-19 (10 December 2026): the team's own budget check binds.
  Scenario: The team decides, whatever the advice says
    Given the team has received advice that the planned hire does not fit its operating budget
    When the team decides its budget by consensus, for example by changing other lines so that the hire fits
    Then the team's decision stands
    And no approval from the Business Support Team is needed for the decision
    And the vacancy is opened only if the hire fits the team's agreed operating budget by the team's own check

  Scenario: A hire that does not fit leads to options, not a refusal
    Given the review shows that the planned hire does not fit the team's operating budget
    When the Pricing and budget advisor gives the advice
    Then the advice states that the planned hire does not fit
    And the team is offered funding, phasing or cost alternatives
    And the choice among them stays with the team

  Scenario: The team is not charged for the advice
    When the team receives budget planning advice
    Then no charge for the advice is made to the team

  Scenario: Without product results or a forecast, partial advice still goes out
    Given the team has no product results or no forecast to share
    When the team asks the Business Support Team for budget planning advice
    Then the team receives partial advice on the effect on its budget alone
    And the advice names the inputs that were missing

  Scenario: The advisor works from what the team shares
    When the team asks the Business Support Team for budget planning advice
    Then the advice rests on the product results, forecast and recorded spend the team shared with its request
    And the Business Support Team reads no forecast or spend report of the team directly

  Scenario: The advice is reviewed before the team receives it
    Given budget planning advice has been prepared for the team
    When the Pricing and budget advisor has not yet reviewed it
    Then the advice is not given to the team

  Scenario: The advice comes on the team's draft, before its consensus
    Given the team has drafted its operating budget in Team budget & P&L
    And the team has not yet agreed the budget by consensus
    When the team asks the Business Support Team for budget planning advice
    Then the advice is given on the draft
    And the team agrees its budget by consensus only after it has the advice

  # Third open register, P-19 (10 December 2026).
  Scenario: A hire is advised on against the team's own budget at full cost
    When the team asks the Business Support Team whether the planned hire fits
    Then the Pricing and budget advisor checks the hire against the team's own agreed operating budget
    And the hire is counted at full cost, meaning published base pay, employer taxes and benefits, for the rest of the budget period
    And no corporate approval is asked for or given
    And the advice decides nothing about whether the vacancy is opened
