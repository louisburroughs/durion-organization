# id: bss:catalog/specification/budget-planning-advice
# status: draft
# steward: TBD
# capability: bss:capability/budget-planning-advice
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Service Management; scope decisions),
#          ontologies/business-support/domain-models/context-map.md (Financial Advisory -> Product Teams),
#          mgmt:rag/organizational-operating-model (section 09; evidence, a working draft)
# rules: bss:catalog/policy/financial-advice-is-advisory, pt:catalog/invariant/consensus-not-voting
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle;
# see the capability entry's open questions for the rest.
Feature: Budget planning advice
  Helps a team draft and review its budget against its actual product results.
  The team decides; advice never becomes approval.

  Background:
    Given a Product Team that has identified, by consensus, a need for a new member
    And the Team finance steward holds the team's draft operating budget with the planned hire in it

  Scenario: A planned hire is reviewed against the team's actual product results
    Given the product results for the team's product are available from Product economics & profit participation
    When the team asks the Business Support Team for budget planning advice
    Then the Pricing and budget advisor reviews the draft operating budget against the actual product results
    And the team receives advice on whether the planned hire fits its operating budget
    And the decision on the operating budget stays with the team

  Scenario: The team decides, whatever the advice says
    Given the team has received advice that the planned hire does not fit its operating budget
    When the team decides by consensus to go ahead with the hire
    Then the team's decision stands
    And no approval from the Business Support Team is needed for the decision

  Scenario: A hire that does not fit leads to options, not a refusal
    Given the review shows that the planned hire does not fit the team's operating budget
    When the Pricing and budget advisor gives the advice
    Then the advice states that the planned hire does not fit
    And the team is offered funding, phasing or cost alternatives
    And the choice among them stays with the team

  Scenario: The team is not charged for the advice
    When the team receives budget planning advice
    Then no charge for the advice is made to the team
