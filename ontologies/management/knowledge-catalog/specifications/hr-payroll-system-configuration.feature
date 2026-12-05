# id: mgmt:catalog/specification/hr-payroll-system-configuration
# status: draft
# steward: TBD
# capability: mgmt:capability/hr-payroll-system-configuration
# sources: ontologies/management/domain-models/domain-map.md (Payroll & benefits; Decisions from review,
#          "Who runs the corporation's HR/payroll and finance systems?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to
#          Payroll & benefits; Talent retention to Payroll & benefits),
#          ontologies/management/domain-models/journey-map.md (Defining and publishing roles and base pay, stage 7),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason of the capability; candidate)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Covers only the loading of published base pay rates (mgmt:journey/role-and-pay-framework-publication, stage 7).
# Not covered, because undecided: whether a current employee's pay moves when a changed rate is loaded;
# testing a change before it pays anyone; the form of a rate (figure or range, yearly or hourly);
# what a load does while it waits for platform work; adjustment bands for high-wage areas of the US.
# See Open questions in capabilities/hr-payroll-system-configuration.md.
Feature: HR/payroll system configuration

  Scenario: The published base pay rates are loaded into the HR/payroll system
    Given the roles and their base pay rates are published on the company intranet
    And a change that loads those rates has been prepared
    When the Payroll and benefits administrator approves the change
    Then the HR/payroll system holds the published base pay rate for each published role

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
