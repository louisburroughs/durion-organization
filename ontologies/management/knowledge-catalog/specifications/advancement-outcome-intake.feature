# id: mgmt:catalog/specification/advancement-outcome-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/advancement-outcome-intake
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent retention),
#          ontologies/management/domain-models/context-map.md (Technical Team and Talent retention,
#          advancement and transfer outcomes), ontologies/management/knowledge-graph/graph.yaml
# rules: mgmt:catalog/policy/published-roles-and-base-pay, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: a member exchange or another move between teams that is not a
# Technical Team outcome; an outcome that does not say which published role the employee holds after it;
# an outcome that arrives only as an aggregate report; the date an outcome takes effect.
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
