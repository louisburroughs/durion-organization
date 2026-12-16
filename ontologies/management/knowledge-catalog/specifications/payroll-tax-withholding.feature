# id: mgmt:catalog/specification/payroll-tax-withholding
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/payroll-tax-withholding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/context-map.md (Compliance to Payroll & benefits),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "How are roles and
#          base pay set?", "Who owns time worked, leave and the record of where people work?"),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment, stage 7),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description and edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee
# Scope: the set-up of a new employee's withholding, payroll tax registration and state new-hire
# reporting (mgmt:journey/new-hire-employment, stage 7). No state payroll tax law is stated: none is
# in the RAG, and which states apply is not known.
# Not covered, because outside this journey: withholding in a pay run, remitting, annual statements.
# Not covered, because undecided: rules not yet published by Compliance; a fact other than the
# certificate that the employee does not supply; a person who lives and works in different places;
# a work location outside the US.
# See Open questions in capabilities/payroll-tax-withholding.md.
Feature: Payroll tax withholding

  Scenario: A new employee's withholding is set up under the rules published for where the person works
    Given a new employee's employment record is open and states where the person works
    And Compliance has published the payroll tax and employment rules that apply there
    When the Payroll and benefits administrator sets up the employee's tax withholding
    Then the withholding is set up under those published rules

  Scenario: The pay benchmark does not decide where tax is withheld
    Given a new employee holds a published role whose base pay is based on the South Carolina market
    And the employee's employment record states where the person works
    When the employee's tax withholding is set up
    Then the work location in the employment record is the one used
    And the pay benchmark is not used as the work location

  Scenario: Setting up withholding applies the published rules and does not decide them
    Given a new employee's tax withholding is being set up
    When the set-up is complete
    Then no payroll tax or employment rule has been decided or changed by the set-up
    And the rules applied are the ones published in Compliance

  Scenario: Payroll tax registration in a new state is done in Payroll & benefits
    Given a new employee works in a US state where Durion has no payroll tax accounts yet
    And Compliance has published the obligations for that state
    When the employee's payroll is set up
    Then registration for that state's withholding and unemployment accounts is done in Payroll & benefits
    And no other tax registration is done here

  Scenario: A new employee is reported to the state as Compliance has published
    Given a new employee's employment record states where the person works
    And Compliance has published a new-hire reporting obligation for that state
    When the employee is set up on payroll
    Then the new hire is reported to the state from Payroll & benefits

  Scenario: Without a withholding certificate the federal default is applied
    Given a new employee in the US has given no federal withholding certificate
    When the employee's withholding is set up
    Then the federal default withholding is applied
