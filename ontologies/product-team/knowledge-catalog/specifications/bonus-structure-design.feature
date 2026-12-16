# id: pt:catalog/specification/bonus-structure-design
# status: accepted
# version: 1.0.0
# steward: pt:role/profit-participation-steward
# capability: pt:capability/bonus-structure-design
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: mgmt:rag/organizational-operating-model; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/domain-map.md; pt:catalog/policy/bonus-structure-within-corporate-rules; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4); ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18); ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts, percentages, periods or dates are stated because none is recorded.
# Not specified because undecided: what the corporate rules require (Governance sets them; content not recorded);
#          the time limit after which a held portion lapses to the company (P-28); what the structure says for a membership change beyond the calendar-day share (P-08).
# Decided 7 December 2026 (steward survey, Finance 1 to 4): a standing structure agreed by consensus, allocations by rule from it;
#          only a stake particular to one member counts; Governance sets the corporate bonus rules and Payroll checks facts only;
#          per-member allocations are kept in Profit participation allocation's own record and sent from there.
Feature: Bonus structure design
  Setting the team's bonus structure within corporate rules and sending the
  resulting bonus allocations to be paid.

  # Rules: pt policies/bonus-structure-within-corporate-rules; pt invariants/consensus-not-voting; mgmt policies/published-roles-and-base-pay (point 6)
  # Journey: pt:journey/bonus-structure-and-payout, stages 2 and 3. Decision: Finance 1.
  Scenario: The team sets a standing bonus structure by consensus within corporate rules
    Given the Profit participation steward has drafted a bonus structure with the members of the Product Team
    And the draft stays within the corporate rules set in Governance
    When the Product Team reaches consensus on the draft
    Then the draft is the team's standing bonus structure
    And the bonus structure is available to Responsibilities & TMLUs
    And the published base pay of every role is unchanged

  # Rules: pt invariants/consensus-not-voting
  Scenario: Without consensus there is no new bonus structure
    Given the Profit participation steward has drafted a bonus structure with the members of the Product Team
    And the members of the Product Team do not reach consensus on the draft
    Then the draft is not the team's bonus structure
    And it is not settled by a majority vote or a tie-breaker
    And an earlier agreed structure, if there is one, stands
    And the matter goes to Business Support's facilitation, then the Consensus facilitator sends it to the Management Team for a decision, which binds the team once the team and facilitation have both failed

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 1). What the rules require is not recorded.
  Scenario: A structure outside corporate rules is not set
    Given a draft bonus structure does not stay within the corporate rules
    When the members of the Product Team agree to it
    Then the draft is not the team's bonus structure

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 3). Decision: Finance 1.
  Scenario: Only members of the team take part in defining its bonus structure
    Given a person who is not a member of the Product Team
    When the Product Team defines its bonus structure
    Then that person takes no part in the team's decision on the structure

  # Decision: Finance 2.
  Scenario: A stake every member shares does not stop the bonus decision
    Given every member of the Product Team has a stake in the bonus structure
    And the stake is declared
    When the Product Team seeks consensus on the structure
    Then the shared stake does not stop the decision

  # Decisions: Finance 2; Management other 18.
  Scenario: A stake particular to one member counts under the conflict-of-interest rule
    Given a member has a stake in the bonus decision that the other members do not share
    When the Product Team seeks consensus on the structure
    Then the member declares the stake and stands aside
    And the rest of the team decides the structure

  # Rules: pt policies/bonus-structure-within-corporate-rules (point 5). Journey: stage 4. Decisions: Finance 1 and 4.
  Scenario: Allocations follow by rule from the standing structure and are sent to Payroll & benefits
    Given the Product Team has agreed the bonus portion of its profit share for the period
    And the Product Team has a standing bonus structure agreed by consensus
    When the per-member bonus allocations are worked out from the structure and the bonus portion
    Then the allocations need no consensus decision of their own
    And the allocations are kept in Profit participation allocation's own record
    And the Profit participation steward sends them to the Payroll and benefits administrator of the Management Team
    And the team decision record holds no member's allocation
    And the Product Team pays no bonus itself

  # Decision: Finance 1.
  Scenario: A rebuilt team keeps the existing structure until it agrees a new one
    Given the Product Team has been rebuilt
    And it had a standing bonus structure before it was rebuilt
    When allocations are worked out for a period before the team agrees a new structure
    Then the existing structure applies

  # Decision: Finance 4.
  Scenario: Nothing allocated for the period
    Given no bonus allocation results for the period
    When the allocations are sent to Payroll & benefits
    Then "nothing allocated" is reported
    And the bonus portion is held

  # Decision: Finance 4.
  Scenario: A correction before payment that changes the split returns to consensus
    Given bonus allocations have been sent to Payroll & benefits and not yet paid
    And a correction would change the split of the profit share between marketing, bonuses and R&D
    When the correction is to be sent
    Then it is brought to the Product Team's consensus decision first

  # Decision: Finance 4.
  Scenario: A correction before payment that leaves the split unchanged is sent without a new consensus
    Given bonus allocations have been sent to Payroll & benefits and not yet paid
    And a correction or withdrawal leaves the split of the profit share unchanged
    When the correction is to be sent
    Then the corrected allocations are sent to Payroll & benefits without a new consensus decision

  # Decisions: Finance 3; Human Resources 13 (Management).
  Scenario: Payroll & benefits returns only a failing item, with reasons
    Given the Product Team has sent its bonus allocations
    And one allocation is for a person who is not a current employee or not a member of the team, or the total is above the bonus portion
    When Payroll & benefits checks the allocations
    Then only the failing item is returned to Profit participation allocation, with reasons
    And no role approves or changes the team's choice

  # Decision: Human Resources 13 (Management).
  Scenario: Allocations go to Bonus payout only on a recorded consensus decision
    Given the Product Team's consensus on its bonus structure or on the period's split has failed or is not recorded
    When the bonus allocations for the period are to be sent
    Then nothing is sent to Payroll & benefits
    And when allocations are sent they carry the ids of the recorded consensus decisions they rest on

  # Decision: P-08 option A (fourth open register, The Board, 11 December 2026)
  Scenario: A member for part of the period gets a share counted in calendar days
    Given a person was employed and a member of the team for only part of the period
    When the bonus allocations for the period are worked out
    Then the person's allocation is the allocated bonus times the days they were both employed and a member, divided by the days in the period
    And the unpaid rest stays in the team's share

  # Decision: P-28 option A (fifth open register, The Board, 11 December 2026)
  Scenario: A held bonus portion is not allocated to members here
    Given a bonus portion was held because nothing was allocated, or as a leaver's unpaid rest
    When the bonus allocations for the next period are worked out
    Then the held portion is not allocated in Bonus structure design
    And it is carried into the team's next split of its profit share
