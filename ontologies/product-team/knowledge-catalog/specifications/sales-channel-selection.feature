# id: pt:catalog/specification/sales-channel-selection
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/sales-channel-selection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason),
#          ontologies/product-team/domain-models/journey-map.md (Choosing and reviewing sales channels, stages 1 to 4 and the stage 2 gap),
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, sales partners),
#          pt:catalog/invariant/consensus-not-voting,
#          pt:catalog/contract/channel-performance-analysis (guarantee 4),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8 and 14),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
# Not covered, because undecided: what counts as a sales channel; how often channels are reviewed; whether the agreed
# channels are entered in the team decision record.
# See Open questions in capabilities/sales-channel-selection.md.
Feature: Sales channel selection

  Scenario: Sales channels are proposed for the team to agree
    Given the team is reviewing its sales channels
    And channel findings have been recorded
    When the Account executive proposes the sales channels, weighing the channel findings
    Then a channel proposal is recorded
    And it is marked as a proposal the team has not agreed

  Scenario: The sales channels become the team's only by consensus
    Given a channel proposal has been recorded
    When the team reaches consensus on the proposal
    Then the proposed channels stand as the team's sales channels
    And the Product marketer can align marketing to them

  Scenario: Without consensus there are no newly agreed sales channels
    Given a channel proposal has been recorded
    When the team does not reach consensus on it
    Then the proposal stays a proposal
    And no vote or tie-breaker makes it the team's sales channels

  @proposed
  Scenario: Findings and options from AI are not the choice of channels
    Given channel findings and options supplied by AI are available
    When the channel proposal is recorded
    Then only the channels the Account executive has chosen are in the proposal
    And no finding or option is a sales channel of the team until the team has agreed it

  @proposed
  Scenario: A sales-partner channel is not selected while sales partners are out of scope
    Given sales partners are out of scope for now
    When a reseller, referral partner or marketplace is put forward as a sales channel
    Then it is not put in the channel proposal
    And the question is raised for the team's open questions

  Scenario: A new product's channels rest on market evidence and baselines
    Given the product is new and has no channel history
    When sales channels are proposed
    Then the proposal rests on the market evidence and baselines recorded at stage 1

  Scenario: Existing customers keep their terms until renewal when a channel changes
    Given existing customers bought through a channel the team has changed or dropped
    When the team's new sales channels stand
    Then those customers keep their terms until renewal
    And Customer success & accounts is notified to tell them and move them at renewal
