# id: mgmt:catalog/specification/bonus-payout
# status: draft
# steward: TBD
# capability: mgmt:capability/bonus-payout
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Payroll & benefits; Decisions
#          from review, "How can team members earn more than base pay?"),
#          ontologies/management/domain-models/context-map.md (Product Teams to Payroll & benefits;
#          Payroll & benefits to Accounting & financial reporting),
#          ontologies/product-team/domain-models/domain-map.md (Profit participation allocation),
#          ontologies/product-team/domain-models/journey-map.md (bonus-structure-and-payout, stage 4),
#          ontologies/management/knowledge-graph/graph.yaml (mgmt:capability/bonus-payout, mode reason)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Scope: paying the bonus allocations a Product Team passes on (pt:journey/bonus-structure-and-payout, stage 4).
# Not covered, because outside this journey: allocations from the Business Support, Technical and
# Management Teams; the pay run, its approval and the posting to the books.
# Not covered, because undecided: what is checked before paying and what follows a failed check; the
# corporate rules a bonus structure must fit; an allocation above the bonus portion; a person who is not on
# payroll or has left; a withdrawn or changed allocation; the pay cycle; every tax and wage rule.
# See Open questions in capabilities/bonus-payout.md.
Feature: Bonus payout

  Scenario: The bonuses a team allocates are paid through payroll
    Given a Product Team has agreed bonus allocations from its profit participation by consensus
    And the team has passed the bonus allocations to Payroll & benefits
    And each person the allocations name is on payroll
    When the bonus allocations are taken into payroll
    Then each allocated bonus is paid through payroll to the person it names
    And each bonus paid is the amount the team allocated, before withholding
    And withholding on the bonuses follows payroll tax withholding

  Scenario: Paying a bonus does not decide or approve the team's allocation
    Given a Product Team has passed bonus allocations to Payroll & benefits
    When the bonuses are paid
    Then the payout has set or changed no allocation and no bonus structure
    And the allocation remains the team's own decision

  Scenario: A bonus leaves base pay unchanged
    Given an employee is paid the published rate for the employee's published role
    When a bonus allocated by the employee's team is paid to the employee
    Then the employee's base pay is still the published rate for the role

  Scenario: The cost of a team's bonuses can be recorded in that team's books
    Given a Product Team has passed bonus allocations to Payroll & benefits
    When the bonuses are paid
    Then the payout states which team allocated them
    And the cost of the bonuses can be recorded in that team's books
