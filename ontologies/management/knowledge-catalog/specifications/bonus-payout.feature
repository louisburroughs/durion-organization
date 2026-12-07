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
#          ontologies/management/knowledge-graph/graph.yaml (mgmt:capability/bonus-payout, mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, mgmt:catalog/policy/tax-withholding-on-a-bonus
# Scope: paying the bonus allocations a team passes on (written from pt:journey/bonus-structure-and-payout,
# stage 4; every team's allocation takes the same route, steward survey Human Resources 13).
# Not covered: the pay run, its approval and the posting to the books.
# Not covered, because undecided: what follows a failed check; what the total is checked against; the
# corporate rules a bonus structure must fit; a person who is not on payroll or has left; a withdrawn or
# changed allocation; the pay cycle; state and provincial tax and wage rules.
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
    And payroll checks the payroll status of each person named
    And payroll checks the total
    And nothing else in the team's decision is weighed

  Scenario: Nothing is paid while the team's consensus fails
    Given a team has not reached consensus on its bonus allocation
    When an allocation from the team reaches Payroll & benefits
    Then nothing is paid on it
