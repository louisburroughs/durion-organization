# id: mgmt:catalog/specification/hr-payroll-system-configuration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/hr-payroll-system-configuration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review,
#          "Who runs the corporation's HR/payroll and finance systems?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to
#          Payroll & benefits; Talent retention to Payroll & benefits),
#          ontologies/management/domain-models/journey-map.md (Defining and publishing roles and base pay, stage 7),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason of the capability; candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-067)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Covers only the loading of published base pay rates (mgmt:journey/role-and-pay-framework-publication, stage 7).
# Not covered, because undecided: the form of a rate (figure or range, yearly or hourly);
# what a load does while it waits for platform work; adjustment bands for high-wage areas of the US.
# See Open questions in capabilities/hr-payroll-system-configuration.md.
Feature: HR/payroll system configuration

  Scenario: The published base pay rates are loaded into the HR/payroll system
    Given the roles and their base pay rates are published on the company intranet
    And a change that loads those rates has been prepared
    When the Payroll and benefits administrator approves the change
    Then the HR/payroll system holds the published base pay rate for each published role

  @proposed
  Scenario: A prepared change does not take effect until a role holder approves it
    Given a change that loads the published base pay rates has been prepared
    And no role holder has approved it
    When the rates in the HR/payroll system are read
    Then the HR/payroll system holds the rates it held before the change was prepared

  Scenario: Only a published rate is loaded
    Given a prepared change holds a rate for a published role that differs from the published pay rate
    When the change is put forward for approval
    Then the change is not loaded
    And the published pay rate stays as the Management Team determined it

  Scenario: Roles and rates that are not published are not loaded
    Given roles and base pay rates exist only as a draft that is not published
    When a load of those rates into the HR/payroll system is asked for
    Then nothing is loaded

  Scenario: Platform work is not done as configuration
    Given a change to the HR/payroll system's accounts, integrations or vendor contact is asked for
    When it is put forward as a configuration change in Payroll & benefits
    Then it is not made there
    And it is a matter for platform administration in Workplace technology & support

  Scenario: Pay moves when a loaded rate takes effect
    Given employees hold a published role whose rate has changed
    And the changed rate has been loaded and tested
    When the loaded rate takes effect
    Then the pay of each employee who holds the role moves to the new rate
    And no pay and reward decision is asked for any one of them

  Scenario: A loaded rate takes effect only after the change is tested
    Given a changed rate has been loaded into the HR/payroll system
    And the change has not been tested
    When the rate is to take effect
    Then the rate does not take effect
    And the system pays the rate it paid before
