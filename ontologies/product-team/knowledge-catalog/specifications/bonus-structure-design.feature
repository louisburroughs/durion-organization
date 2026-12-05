# id: pt:catalog/specification/bonus-structure-design
# status: draft
# steward: TBD
# capability: pt:capability/bonus-structure-design
# sources: mgmt:rag/organizational-operating-model; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/domain-map.md; pt:catalog/policy/bonus-structure-within-corporate-rules
# Roles are candidates from the Product Team graph. No amounts, percentages, periods or dates are stated because none is recorded.
# Not specified because undecided: what the corporate rules require; how a member's own interest in an allocation is handled;
#          what the allocations must add up to; who the structure covers when membership changes within a period;
#          whether allocations under an agreed structure need a consensus of their own each time (the journey's stage 3 is followed).
Feature: Bonus structure design
  Setting the team's bonus structure within corporate rules and sending the
  resulting bonus allocations to be paid.

  # Rules: pt policies/bonus-structure-within-corporate-rules; pt invariants/consensus-not-voting; mgmt policies/published-roles-and-base-pay (point 6)
  # Journey: pt:journey/bonus-structure-and-payout, stages 2 and 3
  Scenario: The team sets its bonus structure by consensus within corporate rules
    Given the Profit participation steward has drafted a bonus structure with the members of the Product Team
    And the draft stays within the corporate rules
    When the Product Team reaches consensus on the draft
    Then the draft is the team's bonus structure
    And the bonus structure is available to Responsibilities & TMLUs
    And the published base pay of every role is unchanged

  # Rules: pt invariants/consensus-not-voting
  Scenario: Without consensus there is no bonus structure and nothing is sent to be paid
    Given the Profit participation steward has drafted a bonus structure with the members of the Product Team
    And the members of the Product Team do not reach consensus on the draft
    Then the draft is not the team's bonus structure
    And it is not settled by a majority vote or a tie-breaker
    And no bonus allocations are sent to be paid under it
    And the Product Team may ask the Business Support Team to coach and advise it

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 1). What the rules require is not recorded.
  Scenario: A structure outside corporate rules is not set
    Given a draft bonus structure does not stay within the corporate rules
    When the members of the Product Team agree to it
    Then the draft is not the team's bonus structure

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 3). Rests on the operating model (evidence, working draft).
  Scenario: Only members of the team take part in defining its bonus structure
    Given a person who is not a member of the Product Team
    When the Product Team defines its bonus structure
    Then that person takes no part in the team's decision on the structure

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 5)
  # Journey: pt:journey/bonus-structure-and-payout, stages 3 and 4
  Scenario: Agreed bonus allocations are sent to Payroll & benefits to be paid
    Given the Product Team has agreed the bonus portion of its profit share
    And the Product Team has a bonus structure agreed by consensus
    And the bonus allocations that result from them have been agreed by the Product Team by consensus
    When the Profit participation steward sends the bonus allocations to be paid
    Then the Payroll and benefits administrator of the Management Team receives the bonus allocations
    And the Product Team pays no bonus itself
