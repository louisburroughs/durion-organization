# id: mgmt:catalog/specification/bonus-payout
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/bonus-payout
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Payroll & benefits; Decisions
#          from review, "How can team members earn more than base pay?"),
#          ontologies/management/domain-models/context-map.md (Product Teams to Payroll & benefits;
#          Payroll & benefits to Accounting & financial reporting),
#          ontologies/product-team/domain-models/domain-map.md (Profit participation allocation),
#          ontologies/product-team/domain-models/journey-map.md (bonus-structure-and-payout, stage 4),
#          ontologies/management/knowledge-graph/graph.yaml (mgmt:capability/bonus-payout, mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3, 4),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-049; P-47; P-59),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-044; P-08)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, mgmt:catalog/policy/tax-withholding-on-a-bonus
# Scope: paying the bonus allocations a team passes on (written from pt:journey/bonus-structure-and-payout,
# stage 4; every team's allocation takes the same route, steward survey Human Resources 13).
# Not covered: the pay run, its approval and the posting to the books.
# Not covered, because undecided: where the bonus portion comes from; the pay
# cycle; whether a paid bonus may ever be recovered (P-47: decide later); state and provincial tax,
# wage and overtime rules.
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

  Scenario Outline: Every team's allocation is paid by one route
    Given the <team> has passed a recorded bonus allocation to Payroll & benefits
    When the allocation arrives
    Then it is paid by the same route and on the same terms as every other team's
    And it is paid as it arrives, without waiting for other teams' allocations

    Examples:
      | team                  |
      | Product Team          |
      | Business Support Team |
      | Technical Team        |
      | Management Team       |

  Scenario: The Management Team's allocation is paid only under board-approved profit rules
    Given the Management Team has passed a bonus allocation to Payroll & benefits
    And the board has not approved the profit rules it is made under
    When the allocation is to be paid
    Then nothing is paid on it

  Scenario: Payroll checks the recorded decision, payroll status and total
    Given a team has passed a bonus allocation to Payroll & benefits
    When the allocation is checked before money moves
    Then payroll checks that the team's decision is recorded
    And payroll checks that each person named is a member of the team during the allocation period, on the payroll record
    And a leaver is paid pro rata (P-58, K-15)
    And payroll checks that the total is within the team's bonus portion
    And nothing else in the team's decision is weighed
    And no role approves the team's choice

  Scenario: Only a failing item is returned, with reasons
    Given a team has passed bonus allocations to Payroll & benefits
    And one allocation names a person who is not a member of the team during the allocation period, on the payroll record
    When the allocations are checked before money moves
    Then that allocation is not paid
    And it is returned to the team with the reasons it failed
    And the allocations that pass are paid

  Scenario: Nothing allocated is accepted and a correction before payment replaces the allocation
    Given a team has reported "nothing allocated" for a period
    When the report reaches Payroll & benefits
    Then nothing is paid and the share is held
    And a correction the team sends before payment replaces the allocation it corrects

  Scenario: Nothing is paid while the team's consensus fails
    Given a team has not reached consensus on its bonus allocation
    And the Management Team has made no binding decision on it
    When an allocation from the team reaches Payroll & benefits
    Then nothing is paid on it

  Scenario: An allocation set by a binding Management Team decision is paid by the same route
    Given a team and Business Support's facilitation have both failed to settle the team's bonus allocation
    And the Management Team's binding decision on the allocation is recorded by the team's Consensus facilitator
    And the allocation passed to Payroll & benefits states its basis as "Management Team decision, K-03, K-06"
    And each person the allocation names is on payroll
    When the allocation is checked before money moves
    Then the decision is accepted as recorded
    And each allocated bonus is paid through payroll by the same route as a team's consensus allocation

  Scenario: A leaver's part is counted in calendar days in the team
    Given a person was employed and a member of the allocating team for part of the bonus period
    And the person has left before the bonuses are paid
    When the person's bonus is worked out before money moves
    Then the person is paid the allocated bonus times the days the person was both employed and a member of the team in the period, divided by the days in the period
    And days on paid leave count as days employed
    And the part is paid in the normal pay run, with withholding
    And the unpaid rest stays in the team's share

  Scenario: An allocation already in a pay run is revised by a new record, never edited
    Given a team's bonus allocation has been taken into a pay run
    And the team has agreed a revision by consensus in Profit participation allocation
    When the revision reaches Payroll & benefits
    Then the allocation in the pay run is not edited
    And the revision is recorded as a new record that names the allocation it corrects
    And an increase is paid in the next pay run

  Scenario: A paid bonus is not recovered while the recovery rule is undecided
    Given a team's bonus has been paid to a person
    And the team has agreed a revision that lowers the bonus
    When the revision reaches Payroll & benefits
    Then the difference is recorded as "difference not recovered"
    And nothing is recovered from the person

  Scenario: A corporate bonus counts toward the overtime rate of an hourly employee
    Given an hourly employee who is not exempt from overtime under US federal law is paid a corporate bonus
    And the plan has not been shown to be a bona fide profit-sharing plan
    When payroll works out the employee's overtime pay for the period the bonus covers
    Then the bonus is treated as nondiscretionary pay
    And it is included in the employee's regular rate for overtime
