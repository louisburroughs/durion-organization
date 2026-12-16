# id: mgmt:catalog/specification/advancement-outcome-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/reward-and-retention-specialist
# capability: mgmt:capability/advancement-outcome-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent retention),
#          ontologies/management/domain-models/context-map.md (Technical Team and Talent retention,
#          advancement and transfer outcomes), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9, Human Resources 10)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: how a Technical Team skills level maps to a published role; the date
# a move takes effect; where the member's agreement is recorded.
# See Open questions in capabilities/advancement-outcome-intake.md.
Feature: Advancement outcome intake

  Scenario: An advancement outcome is taken into pay and reward decisions
    Given the Technical Team has reported that an employee has advanced
    When the outcome is received at intake
    Then the outcome is passed into pay and reward decisions

  Scenario: A transfer outcome is taken into pay and reward decisions
    Given a receiving team has selected a Technical Team member
    And the Technical Team has reported the transfer outcome
    When the outcome is received at intake
    Then the outcome is passed into pay and reward decisions

  Scenario: Intake passes the outcome on and decides nothing
    Given the Technical Team has reported an advancement or transfer outcome
    When the outcome is received at intake
    Then the outcome is passed on as it was reported
    And the advancement or transfer is not decided again
    And no pay and reward decision is made at intake

  Scenario: An outcome about an employee stays inside Human Resources once received
    Given an advancement or transfer outcome about an employee has been received at intake
    When the outcome is passed on
    Then it passes only between Human Resources subdomains

  Scenario Outline: Every agreed move between teams is received at intake
    Given the member has agreed to a <move>
    When the move is reported to Human Resources
    Then the move is received at intake
    And the published role the employee holds after the move is recorded

    Examples:
      | move                                   |
      | Technical Team advancement or transfer |
      | member exchange between teams          |
      | move during a team's rebuild           |
      | move to the Management Team            |

  Scenario: Pay changes only if the role does
    Given an agreed move leaves the employee in the same published role
    When the move is received at intake
    Then no pay change is passed into pay and reward decisions

  Scenario: A move the member has not agreed to is not taken in
    Given a move between teams is reported for an employee
    And the employee has not agreed to the move
    When the move is put to intake
    Then nothing is recorded or passed on for the move

  Scenario: A move withdrawn before it takes effect is not passed on
    Given an agreed move has been received at intake
    And the move is withdrawn before it takes effect
    When the withdrawal is received
    Then the move is not passed on
    And what was passed on for it is withdrawn
