# id: mgmt:catalog/specification/payroll-tax-withholding
# status: draft
# steward: TBD
# capability: mgmt:capability/payroll-tax-withholding
# sources: ontologies/management/domain-models/context-map.md (Compliance to Payroll & benefits),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "How are roles and
#          base pay set?", "Who owns time worked, leave and the record of where people work?"),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment, stage 7),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description and edges)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Scope: the set-up of a new employee's withholding only (mgmt:journey/new-hire-employment, stage 7).
# No payroll tax law is stated: none is in the RAG.
# Not covered, because outside this journey: withholding in a pay run, remitting, annual statements.
# Not covered, because undecided: a state where Durion has no employee yet (registration has no
# capability); rules not yet published by Compliance; a fact the employee does not supply; a person
# who lives and works in different places; a work location outside the US.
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
