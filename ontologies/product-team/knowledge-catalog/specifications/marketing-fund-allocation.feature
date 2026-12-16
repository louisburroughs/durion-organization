# id: pt:catalog/specification/marketing-fund-allocation
# status: accepted
# version: 1.0.0
# steward: pt:role/profit-participation-steward
# capability: pt:capability/marketing-fund-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/policy/team-allocates-its-own-profit-participation; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/profit-share-allocation; pt:catalog/contract/campaign-management; pt:catalog/contract/operating-budget-planning; ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13); ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
# Roles are from the graph, accepted in approval round 4a. No amounts or percentages are stated because none is recorded.
# Not specified because undecided: carry-over of unspent marketing funds; a commitment larger than the
#          marketing portion; whether goals come first.
# Decided 7 December 2026 (steward survey, Go-to-Market 13 and Management 7): agreeing the split by consensus commits
#          the fund; before a profit share the operating budget may fund campaigns; a purchase from the fund is checked
#          against it; a commitment is reopened only by consensus.
Feature: Marketing fund allocation
  Committing part of the team's profit share to the team's own marketing.

  # Journeys: pt:journey/marketing-campaign, stage 1; pt:journey/profit-funded-marketing-and-r-d, stage 1
  # Rule: pt policies/team-allocates-its-own-profit-participation, points 3 and 4. Decision: Go-to-Market 13.
  Scenario: The team commits its marketing portion to named marketing work
    Given the Product marketer has proposed uses of the marketing portion
    And the Profit participation steward has put to the team a proposed split of its profit share whose marketing portion is committed to named marketing work
    When the Product Team agrees the split by consensus
    Then the marketing fund is recorded as committed to that work
    And no consensus of its own is needed for the commitment
    And the marketing fund is available to Marketing

  # Rule: pt contracts/profit-share-allocation, precondition 2
  Scenario: There is no marketing fund before the team has agreed the marketing portion
    Given the Product Team has not agreed a split of its profit share for the period
    When a marketing fund is to be committed for the period
    Then nothing is committed as the marketing fund

  # Rules: pt invariants/consensus-not-voting; pt policies/team-allocates-its-own-profit-participation, points 1 and 2
  Scenario: A proposed commitment is not the marketing fund until the team has agreed the split
    Given a commitment of the marketing portion has been proposed
    And the Product Team has not agreed by consensus the split that holds it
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

  # Decision: Go-to-Market 13.
  Scenario: A purchase paid from the marketing fund is checked against the fund
    Given the Product Team has committed a marketing fund
    When a purchase is to be paid from the marketing fund
    Then the purchase is checked against the committed fund

  # Decision: Go-to-Market 13.
  Scenario: Before a profit share exists, campaigns may be funded from the operating budget
    Given the Product Team has no profit share yet
    When a campaign is to be funded
    Then nothing is committed as the marketing fund
    And the campaign may be funded from the team's agreed operating budget

  # Decision: Management 7.
  Scenario: A commitment changes only by the team's consensus
    Given the Product Team has committed a marketing fund
    When the commitment is to be changed or withdrawn
    Then it stays as it is until the Product Team agrees the changed split by consensus
