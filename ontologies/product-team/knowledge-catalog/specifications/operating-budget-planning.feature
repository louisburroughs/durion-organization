# id: pt:catalog/specification/operating-budget-planning
# status: draft
# steward: TBD
# capability: pt:capability/operating-budget-planning
# sources: mgmt:rag/organizational-operating-model; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md
# Roles are candidates from the Product Team graph. No amounts, periods or thresholds are stated because none is recorded.
Feature: Operating budget planning
  Drafting and agreeing the team's operating budget for the product, by consensus,
  with Business Support's budget advice.

  # Rules: pt invariants/consensus-not-voting
  Scenario: The team agrees its operating budget by consensus
    Given the Team finance steward has drafted the operating budget for the product
    And the draft includes the expected subscription revenue from the Pricing steward
    And the draft includes the cost of planned hires from the Membership coordinator
    And the draft includes the planned outside spend from the Team purchasing coordinator
    And the Pricing and budget advisor of the Business Support Team has given budget advice on the draft
    When the Product Team reaches consensus on the draft
    Then the operating budget is agreed
    And the team records the decision

  # Rules: pt invariants/consensus-not-voting; mgmt policies/hiring-within-corporate-procedures
  # Journey: pt:journey/member-hiring, stage 2
  Scenario: The cost of a planned hire is set against the team's operating budget
    Given the Product Team has identified, by consensus, a need for a new member
    And the Membership coordinator has supplied the cost of the planned hire
    When the Team finance steward sets that cost against the team's operating budget
    Then the Product Team knows whether the planned hire fits its operating budget
    And the Product Team has the result before the vacancy is opened

  # Rules: none recorded in the catalog yet. Rests on the operating model, section 09 (evidence, working draft).
  Scenario: A planned hire does not fit the budget and Business Support helps find a path
    Given the cost of a planned hire does not fit the team's operating budget
    When the Product Team asks the Business Support Team for budget advice
    Then the Pricing and budget advisor sets out funding, phasing, pricing or cost alternatives
    And the Business Support Team neither approves nor refuses the hire
    And the Product Team decides which alternative, if any, to take

  # Rules: pt invariants/consensus-not-voting
  Scenario: The team cannot reach consensus on the budget
    Given the Team finance steward has drafted the operating budget for the product
    And the members of the Product Team do not reach consensus on the draft
    Then the budget is not agreed
    And the budget is not settled by a majority vote or a tie-breaker
    And the Product Team may ask the Business Support Team to coach and advise it
    And an issue that stays unresolved goes to the Management Team
