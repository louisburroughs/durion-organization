# id: tech:catalog/specification/customer-off-boarding-automation-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/off-boarding-automation-engineer
# capability: tech:capability/customer-off-boarding-automation-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; scope decision
#          "Production operations"; Decisions from review, "Who owns the end of a customer subscription
#          (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "Tools that automate customer
#          off-boarding"; Business Support Team, "The customer off-boarding process the tools automate"),
#          ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation),
#          ontologies/business-support/domain-models/journey-map.md (Settling a customer's data when a
#          subscription ends or a product is retired),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 8, 11 and 12),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what a Technical Team role does when a customer's data is returned; which
# steps are automated and which stay with a person; how a fault report comes back; what a team does
# while no tools exist; evidence of return or deletion.
# See Open questions in capabilities/customer-off-boarding-automation-tooling.md.
Feature: Customer off-boarding automation tooling

  Scenario: Tools built to the published off-boarding process become available to Product Teams once approved
    Given Contract support has supplied the customer off-boarding process
    And off-boarding tools have been built to that process and tested in a tools-development sandbox
    When the Off-boarding automation engineer approves the built tools
    Then the off-boarding tools are available to the Product Teams, in Customer success & accounts
    And each Product Team can run them on its own product

  Scenario: Built tools have no effect until the Off-boarding automation engineer has approved them
    Given off-boarding tools have been built
    When the Off-boarding automation engineer has not approved them
    Then the tools are not available to any Product Team
    And no customer's off-boarding rests on them

  @proposed
  Scenario: No tools are built to a process Business Support has not supplied
    Given Contract support has not supplied the customer off-boarding process
    When off-boarding tools are asked for
    Then no tools are built to an assumed process
    And the request is taken to Contract support, in the Business Support Team

  Scenario: The Technical Team does not run the tools on any product
    Given approved off-boarding tools are available to a Product Team
    When a customer's subscription ends
    Then the Product Team runs the tools on its own product
    And the Technical Team returns, keeps or deletes no customer's data

  Scenario: The tools are developed and tested outside production
    Given off-boarding tools are being built
    When the tools are tested
    Then the testing takes place in a tools-development sandbox of the Technical Team
    And nothing is run in a Product Team's production environment by the Technical Team

  Scenario: Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) are used to test the tools
    Given off-boarding tools are being tested in a tools-development sandbox
    When test data is chosen
    Then only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used
    And no customer or personal data goes into the sandbox

  Scenario: Tools tested in a sandbox that held forbidden data are retested
    Given off-boarding tools were tested in a tools-development sandbox
    And the sandbox was found to hold data Business Support's policy does not allow
    When the breach is known
    Then the tools tested there are tested again before they are approved or stay approved

  Scenario: Approved tools follow the full innovation path
    Given the Off-boarding automation engineer has approved the built tools
    When they go on towards adoption
    Then they are validated in use beyond their origin team, in at least one product
    And they pass reuse readiness, a licence check, component intake and adoption documentation
    And adopting teams are helped through Component adoption support

  Scenario: A failed validation or packaging withdraws the approval
    Given the Off-boarding automation engineer has approved the built tools
    When their validation or their packaging fails
    Then the approval is withdrawn
    And the tools return to be changed and are available to no Product Team as released

  Scenario: A released version is entered in the one register
    Given the Off-boarding automation engineer has approved the release of the tools
    When they are released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it

  Scenario: The data steps wait for approved rules; the other steps do not
    Given Contract support has supplied the customer off-boarding process
    And the data rules carried inside the process are not yet approved
    When the off-boarding tools are built
    Then the steps that return, keep or delete data are not built on an assumed rule
    And the other steps of the process are built without waiting for the rules
    And the data rules and the privacy check are taken only as they arrive inside Contract support's process
