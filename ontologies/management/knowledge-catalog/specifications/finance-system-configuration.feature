# id: mgmt:catalog/specification/finance-system-configuration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/finance-system-configuration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Decisions from
#          review, "Who runs the corporation's HR/payroll and finance systems?"),
#          ontologies/management/domain-models/context-map.md (Workplace technology & support to
#          Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (Allocating capital and funding envelopes
#          across the product portfolio, stage 6; Changing the finance system's configuration),
#          ontologies/management/knowledge-graph/graph.yaml (mode reason of the capability; candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 3),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 5),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-028; C-06)
# rules: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Covers a configuration change needed for funding envelopes to be held in the books
# (mgmt:journey/portfolio-capital-allocation, stage 6), and preserving the records Compliance names
# under a legal hold on the outside fraud investigation (the Financial controller, or the Records manager where Accounting may be implicated: R-27, 10 December 2026;
# the Compliance officer judges it, R-01, and where the Records manager places the hold the instruction goes to
# Records management & retention, C-06: fourth open register, 11 December 2026).
# Not covered, because undecided: what is configured for an envelope (its content is not defined);
# what a change does while it waits for platform work; notice to teams; how a test is run and recorded.
# See Open questions in capabilities/finance-system-configuration.md.
Feature: Finance system configuration

  Scenario: An approved change lets the finance system hold funding envelopes
    Given the capital allocation has been approved
    And an approved funding envelope needs accounts or a form the finance system does not yet hold
    And a change to the finance system's configuration that lets it hold them has been prepared and tested
    When the Financial controller approves the change
    Then the finance system can hold a funding envelope against each of those products and teams

  Scenario: No change is made for an allocation that is not approved
    Given a capital allocation has not been approved
    When a change for its funding envelopes is put forward
    Then no change is made to the finance system's configuration

  Scenario: No change is made when the envelope fits the accounts and forms already held
    Given the capital allocation has been approved
    And the finance system already holds the accounts and form each approved envelope needs
    When the funding envelopes are recorded in the books
    Then no change is made to the finance system's configuration

  Scenario: An untested change does not take effect
    Given a change to the finance system's configuration has been prepared
    When it has not been tested
    Then it does not take effect

  Scenario: A change in effect can be reversed
    Given a change to the finance system's configuration has taken effect
    When it is to be undone
    Then the finance system can be returned to the configuration it held before the change

  Scenario: Whoever configures does not post entries
    Given a role holder prepares or makes a change to the finance system's configuration
    When entries are posted in the books
    Then that role holder does not post them

  @proposed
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

  Scenario: Records Compliance names are preserved
    Given a legal hold on the outside fraud investigation has been requested from Compliance
    And the records in the finance system to be preserved have been named from Compliance
    When the instruction is recorded in Accounting & financial reporting
    Then those records are kept from change and disposal while the hold lasts
    And a disposal of any record still checks the legal hold when it takes effect

  Scenario: Only which records to preserve is taken in from Compliance
    Given an instruction on the outside fraud investigation is sent from Compliance
    When the instruction would carry the hold notice or say who is implicated
    Then only which records to preserve is taken in
    And the hold notice stays with Compliance

  Scenario: Preservation is not taken in here where Accounting may be implicated
    Given Compliance has requested a legal hold on finance records
    And the hold request does not record the Compliance officer's judgement that Accounting is not implicated
    When the instruction on what to preserve is sent to Accounting & financial reporting
    Then nothing is taken in or preserved there
    And the Records manager places the hold
    And the instruction goes to Records management & retention instead
