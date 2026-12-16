# id: pt:catalog/specification/profit-share-allocation
# status: accepted
# version: 1.0.0
# steward: pt:role/profit-participation-steward
# capability: pt:capability/profit-share-allocation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/journey-map.md; pt:catalog/policy/team-allocates-its-own-profit-participation; pt:catalog/policy/bonus-structure-within-corporate-rules; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4); ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18); ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13); ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2); ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
# Roles are from the graphs, accepted in approval round 4a. No percentages or amounts are stated because none is recorded.
# Not specified because undecided: uses other than marketing, bonuses and R&D; carry-over of unspent marketing or R&D funds;
#          the time limit after which a held share lapses to the company (P-28); changing an agreed split after payment or after funds are committed.
# Decided 7 December 2026 (steward survey, Finance 1, 2 and 4): the split is agreed by consensus each period; a shared stake
#          does not stop it; the team decision record holds the split; a correction before payment that changes it returns here.
Feature: Profit share allocation
  Deciding how the team's share of net subscription profits is split between
  marketing, bonuses and R&D.

  # Journey: mgmt:journey/profit-share-bonus-payout, stage 2; Product Team journey "Allocating the team's profit share"
  Scenario: The team agrees the split of its profit share by consensus
    Given the Business Support Team has calculated the Product Team's profit participation for the period under the Management Team's rules
    And the Profit participation steward has put a proposed split between marketing, bonuses and R&D to the team
    When the Product Team agrees the split by consensus
    Then the agreed split is recorded in the team decision record
    And the bonus portion of the profit share is known for the team's bonus structure
    And the marketing and R&D portions are known

  # Rule: pt invariants/consensus-not-voting
  Scenario: A proposed split is not the allocation until the team has agreed it
    Given a split of the profit share has been proposed
    And the Product Team has not agreed it by consensus
    When the bonus portion of the profit share is asked for
    Then the proposed split is not given as the team's allocation
    And a majority vote or a tie-breaker does not make it the allocation

  # Rule: mgmt policies/profit-participation-rules-set-by-management-applied-by-business-support
  Scenario: There is nothing to split before the profit participation is calculated
    Given the team's profit participation for the period has not been calculated
    When a split of the profit share is to be agreed
    Then no split is agreed for the period

  # Rule: pt policies/team-allocates-its-own-profit-participation; bss policies/financial-advice-is-advisory
  Scenario: The allocation is the team's own decision
    Given the Business Support Team has explained the team's results and its calculated profit participation
    Then neither the Business Support Team nor the Management Team decides the split
    And the split changes only by the Product Team's consensus

  # Rule: pt policies/bonus-structure-within-corporate-rules, point 5
  Scenario: Agreeing the split pays nobody
    Given the Product Team has agreed the bonus portion of its profit share
    Then no bonus is paid on the agreed split alone
    And bonuses are paid only on bonus allocations the team sends to Payroll & benefits of the Management Team

  # Decision: Finance 2.
  Scenario: A stake every member shares does not stop the split
    Given every member of the Product Team has a stake in the bonus portion
    And the stake is declared
    When the Product Team seeks consensus on the split
    Then the shared stake does not stop the decision

  # Decision: Finance 4.
  Scenario: A correction to sent bonus allocations that changes the split needs the team's consensus
    Given the Product Team has sent bonus allocations to Payroll & benefits that are not yet paid
    And a correction would change the split between marketing, bonuses and R&D
    When the changed split is put to the Product Team
    Then the correction is sent only once the Product Team agrees the changed split by consensus
    And until then the agreed split stays as it is

  # Decisions: Human Resources 13 (Management); Team Management 2 (Technical); escalation path E-0 to E-3
  # (open-register-3/REVISIT.md, The Board, 10 December 2026)
  Scenario: Nothing goes toward Bonus payout while the team's consensus on the split fails
    Given the Product Team has not reached consensus on the split for the period
    When the team's bonus allocations are looked for
    Then nothing is sent toward Bonus payout for the period
    And the matter follows the common route: Business Support's facilitation, then the Consensus facilitator sends it to the Management Team for a decision
    And the Management Team's decision binds the team only because the team and facilitation have both failed to agree
    And an allocation the team agrees needs no outside approval

  # Decision: Management other 18
  Scenario: A member with a stake particular to them stands aside
    Given a member of the Product Team has a stake in the split that is particular to them
    When the Product Team seeks consensus on the split
    Then the member declares the stake and stands aside
    And the rest of the team decides the split

  # Decision: pt4-049 (fourth open register); P-37 (third open register)
  Scenario: No split for a wound-down product's last period before its participation is final
    Given the product has been wound down
    And the window for late supplier invoices for its last period has not ended
    When the team is to agree the split for that period
    Then no split is agreed
    And the team waits until Period close has finalised the period

  # Decision: P-28 option A (fifth open register, The Board, 11 December 2026)
  Scenario: A held portion is carried into the team's next allocation
    Given a portion of the team's profit share was held in a period
    When the team splits its next profit share
    Then the held portion is part of what the team splits by consensus
    And the held portion is not recalculated and does not change that period's participation
