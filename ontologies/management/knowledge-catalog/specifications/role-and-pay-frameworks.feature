# id: mgmt:catalog/specification/role-and-pay-frameworks
# status: draft
# steward: TBD
# capability: mgmt:capability/role-and-pay-frameworks
# sources: ontologies/management/domain-models/domain-map.md (Human Resources hiring and pay model;
#          Decisions from review: roles and base pay, earning more than base pay, other countries, South Carolina rates)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: adjustment bands for high-wage US areas, the inflation measure,
# the pay data sources, a request for an unpublished role, and whether a rate is a figure or a range.
# See Open questions in capabilities/role-and-pay-frameworks.md.
Feature: Role and pay frameworks

  Scenario: A team finds the role and its base pay when it opens a vacancy
    Given the Management Team has determined the roles and their base pay rates
    And they are published on the company intranet
    When a Product Team opens a vacancy for a published role
    Then the team can see the base pay rate for that role
    And the vacancy carries the published rate for the role

  Scenario: A US role is benchmarked to the South Carolina market wherever the person works
    Given a role is published for the US
    When its base pay rate is determined
    Then the rate is based on the South Carolina market
    And the benchmark does not say where the person hired into the role works

  Scenario: A role in another country is benchmarked to the corporate headquarters' market there
    Given Durion has a corporate headquarters in another country or region
    When the base pay rate for a role in that country or region is determined
    Then the rate is based on the market of the corporate headquarters in that country or region
    And the South Carolina rates do not carry over

  Scenario: Base pay stays the published rate and extra earnings come from profit sharing
    Given a team member holds a published role
    When the member's team allocates part of its profit participation to bonuses
    Then the member's base pay stays the published rate for the role
    And the extra earnings are profit sharing, not a change to base pay

  Scenario: The published rates carry the yearly inflation adjustment
    Given the yearly inflation adjustment has been decided in Talent retention
    When the adjusted rates are published on the company intranet
    Then every role still has a known, published base pay rate
    And teams hire within the adjusted rates from then on
