# id: tech:catalog/specification/non-production-isolation
# status: accepted
# version: 1.0.0
# steward: tech:role/sandbox-steward
# capability: tech:capability/non-production-isolation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Tools-development sandboxes; scope decision
#          "Production operations"; Decisions from review, "Lab environments"),
#          ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation, stage 3;
#          Providing a tools-development sandbox, stage 4; Restoring a breached sandbox isolation, stage 1),
#          tech:catalog/contract/sandbox-provisioning (output "The provisioned sandbox, for isolation and upkeep"),
#          tech:catalog/contract/customer-off-boarding-automation-tooling (guarantee 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78: no customer or personal
#          data in a sandbox)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Public data and Durion's own non-personal artifacts were confirmed by The Board (K-21); the data scenarios
# are in sandbox-provisioning.feature (open register 4, tech4-033, P-21, C-05).
# Not covered, because undecided: what the isolation rules hold; whether work stops while a breach is open;
# how a breach is reported to Business Support; how a breach is found.
# See Open questions in capabilities/non-production-isolation.md.
Feature: Non-production isolation

  Scenario: A provisioned sandbox is kept separate from production and from Product Teams' sandboxes
    Given a tools-development sandbox has been provisioned
    When the Sandbox steward's isolation rules are applied to it
    Then the sandbox reaches no production system
    And the sandbox reaches no Product Team's product-development sandbox

  Scenario: Off-boarding tools are tested only in an isolated sandbox
    Given off-boarding tools are to be tested in a tools-development sandbox
    When the sandbox is kept separate
    Then the tools under test reach no production system of any product
    And nothing is run in a Product Team's production environment by the Technical Team

  Scenario: A sandbox is not connected to production or to a Product Team's sandbox on request
    Given a tools-development sandbox exists
    When it is asked to be connected to a production system or to a Product Team's product-development sandbox
    Then the connection is not made
    And the sandbox stays separate

  Scenario: A sandbox found reaching production is recorded as a breach
    Given a tools-development sandbox is found to reach a production system or a Product Team's sandbox
    When the finding is recorded
    Then the breach of isolation is recorded against that sandbox
    And the Sandbox steward knows of the breach

  Scenario: A sandbox found holding data it may not hold is recorded as a breach
    Given a tools-development sandbox is found holding customer or personal data
    When the finding is recorded
    Then a breach is recorded against that sandbox
    And the Sandbox steward knows of the breach

  Scenario: Tools tested in a breached sandbox are to be tested again
    Given a breach has been recorded against a tools-development sandbox
    And tools were tested in that sandbox
    When the breach is recorded
    Then the roles that tested the tools are told that the tools must be tested again
    And the earlier tests in that sandbox are not relied on
