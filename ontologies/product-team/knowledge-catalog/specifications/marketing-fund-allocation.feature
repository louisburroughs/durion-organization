# id: pt:catalog/specification/marketing-fund-allocation
# status: draft
# steward: TBD
# capability: pt:capability/marketing-fund-allocation
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/policy/team-allocates-its-own-profit-participation; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/profit-share-allocation; pt:catalog/contract/campaign-management; pt:catalog/contract/operating-budget-planning
# Roles are candidates from the graph. No amounts or percentages are stated because none is recorded.
# Not specified because undecided: funding a campaign when there is no profit share yet; carry-over of unspent
#          marketing funds; a commitment larger than the marketing portion; whether goals come first;
#          changing a commitment once made.
Feature: Marketing fund allocation
  Committing part of the team's profit share to the team's own marketing.

  # Journeys: pt:journey/marketing-campaign, stage 1; pt:journey/profit-funded-marketing-and-r-d, stage 1
  # Rule: pt policies/team-allocates-its-own-profit-participation, points 3 and 4 (point 3 awaits the steward)
  Scenario: The team commits its marketing portion to named marketing work
    Given the Product Team has agreed by consensus the split of its profit share, with a marketing portion
    And the Product marketer has proposed uses of the marketing portion
    And the Profit participation steward has put to the team a proposed commitment of the marketing portion to named marketing work
    When the Product Team agrees the commitment by consensus
    Then the marketing fund is recorded as committed to that work
    And the marketing fund is available to Marketing

  # Rule: pt contracts/profit-share-allocation, precondition 2
  Scenario: There is no marketing fund before the team has agreed the marketing portion
    Given the Product Team has not agreed a split of its profit share for the period
    When a marketing fund is to be committed for the period
    Then nothing is committed as the marketing fund

  # Rules: pt invariants/consensus-not-voting; pt policies/team-allocates-its-own-profit-participation, points 1 and 2
  Scenario: A proposed commitment is not the marketing fund until the team has agreed it
    Given a commitment of the marketing portion has been proposed
    And the Product Team has not agreed it by consensus
    When the marketing fund is asked for
    Then the proposed commitment is not given as the marketing fund
    And a majority vote, a tie-breaker or an option modelled by an AI agent does not make it the marketing fund
    And neither the Business Support Team nor the Management Team commits it for the team

  # Journey: pt:journey/marketing-campaign, stages 1 and 2; pt contracts/campaign-management, guarantees 1 and 2
  Scenario: Committing the marketing fund approves no campaign and spends nothing
    Given the Product Team has committed a marketing fund
    When a campaign is planned in Marketing
    Then the committed marketing fund is one of the inputs to the campaign plan
    And no campaign runs and nothing is spent until the Product marketer has approved the campaign plan and its spend

  # Glossary: Profit participation ("on top of its operating budget"); pt contracts/operating-budget-planning, guarantee 4
  Scenario: Committing the marketing fund does not change the operating budget
    Given the Product Team has committed a marketing fund
    Then the team's operating budget is unchanged
    And the operating budget changes only by the team's consensus on the budget
