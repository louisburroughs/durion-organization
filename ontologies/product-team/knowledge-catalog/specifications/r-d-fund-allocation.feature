# id: pt:catalog/specification/r-d-fund-allocation
# status: accepted
# version: 1.0.0
# steward: pt:role/profit-participation-steward
# capability: pt:capability/r-d-fund-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/policy/team-allocates-its-own-profit-participation; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/profit-share-allocation; pt:catalog/contract/roadmap-prioritization; pt:catalog/contract/operating-budget-planning; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6); ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
# Roles are from the graph, accepted in approval round 4a. No amounts or percentages are stated because none is recorded.
# Not specified because undecided: carry-over of unspent R&D funds; a commitment larger than the R&D portion.
# Decided 7 December 2026 (steward survey, Product Evolution 6 and Management 7): agreeing the split by consensus commits
#          the fund; trials come from the operating budget until a profit share exists; a commitment is reopened only by consensus.
Feature: R&D fund allocation
  Committing part of the team's profit share to research and development
  for the product.

  # Journeys: pt:journey/profit-funded-marketing-and-r-d, stage 2; pt:journey/roadmap-cycle, stage 5
  # Rule: pt policies/team-allocates-its-own-profit-participation, points 3 and 4. Decision: Product Evolution 6.
  Scenario: The team commits its R&D portion to named R&D work
    Given the Profit participation steward has put to the team a proposed split of its profit share whose R&D portion is committed to named R&D work
    When the Product Team agrees the split by consensus
    Then the R&D fund is recorded as committed to that work
    And no consensus of its own is needed for the commitment
    And the R&D fund is available to Product roadmap & improvement

  # Rule: pt contracts/profit-share-allocation, precondition 2
  Scenario: There is no R&D fund before the team has agreed the R&D portion
    Given the Product Team has not agreed a split of its profit share for the period
    When an R&D fund is to be committed for the period
    Then nothing is committed as the R&D fund

  # Rules: pt invariants/consensus-not-voting; pt policies/team-allocates-its-own-profit-participation, points 1 and 2
  Scenario: A proposed commitment is not the R&D fund until the team has agreed the split
    Given a commitment of the R&D portion has been proposed
    And the Product Team has not agreed by consensus the split that holds it
    When the R&D fund is asked for
    Then the proposed commitment is not given as the R&D fund
    And a majority vote, a tie-breaker or an option modelled by an AI agent does not make it the R&D fund
    And neither the Business Support Team nor the Management Team commits it for the team

  # Journey: pt:journey/roadmap-cycle, stages 5 and 6; pt contracts/roadmap-prioritization, guarantee 2
  Scenario: The R&D fund informs the roadmap and does not order it
    Given the Product Team has committed an R&D fund
    When the Roadmap steward prepares the prioritization proposal
    Then the committed R&D fund is one of the inputs to the proposal
    And the order of the roadmap is set only by the team's own consensus on the roadmap

  # Glossary: Profit participation ("on top of its operating budget"); pt contracts/operating-budget-planning, guarantee 4
  Scenario: Committing the R&D fund does not change the operating budget
    Given the Product Team has committed an R&D fund
    Then the team's operating budget is unchanged
    And the operating budget changes only by the team's consensus on the budget

  # Journey: pt:journey/local-innovation-sharing, stage 2. Decision: Product Evolution 6.
  Scenario: Before a profit share exists, trials come from the operating budget
    Given the Product Team has no profit share yet
    When an innovation trial is to be funded
    Then nothing is committed to the trial as R&D fund
    And the trial may be funded from the team's agreed operating budget

  # Decision: Management 7.
  Scenario: A commitment changes only by the team's consensus
    Given the Product Team has committed an R&D fund
    When the commitment is to be changed or withdrawn
    Then it stays as it is until the Product Team agrees the changed split by consensus
