# id: mgmt:catalog/specification/finance-system-configuration
# status: draft
# steward: TBD
# capability: mgmt:capability/finance-system-configuration
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Decisions from
#          review, "Who runs the corporation's HR/payroll and finance systems?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to
#          Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (Allocating capital and funding envelopes
#          across the product portfolio, stage 6; Changing the finance system's configuration),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason of the capability; candidate)
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Covers only a configuration change needed for funding envelopes to be held in the books
# (mgmt:journey/portfolio-capital-allocation, stage 6).
# Not covered, because undecided: testing a change before it is in use; segregating who may change
# configuration from who posts entries; what is configured for an envelope (its content is not defined);
# what a change does while it waits for platform work; notice to teams.
# See Open questions in capabilities/finance-system-configuration.md.
Feature: Finance system configuration

  Scenario: An approved change lets the finance system hold funding envelopes
    Given funding envelopes are to be recorded in the books for products and teams
    And a change to the finance system's configuration that lets it hold them has been prepared
    When the Financial controller approves the change
    Then the finance system can hold a funding envelope against each of those products and teams

  Scenario: A prepared change does not take effect until a role holder approves it
    Given a change to the finance system's configuration has been prepared
    And no role holder has approved it
    When the finance system's configuration is read
    Then the finance system holds the configuration it held before the change was prepared

  Scenario: Configuration does not set or alter a funding envelope
    Given a prepared change would set or alter a funding envelope
    When the change is put forward for approval
    Then the change is not made
    And each funding envelope stays as the capital allocation set it

  Scenario: The data in the finance system is intact after a change
    Given the books hold actuals for a product and team
    When an approved configuration change takes effect
    Then those actuals are as they were before the change

  Scenario: Platform work is not done as configuration
    Given a change to the finance system's accounts, integrations or vendor contact is asked for
    When it is put forward as a configuration change in Accounting & financial reporting
    Then it is not made there
    And it is a matter for platform administration in Workplace technology & support
