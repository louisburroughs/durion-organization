# id: tech:catalog/specification/sandbox-provisioning
# status: draft
# steward: TBD
# capability: tech:capability/sandbox-provisioning
# sources: ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; scope decision
#          "Production operations"; Decisions from review, "Lab environments"),
#          ontologies/technical/domain-models/context-map.md (Tools-development sandboxes to Technology
#          research & experiments), ontologies/technical/domain-models/journey-map.md (Providing a
#          tools-development sandbox; Onboarding and assessing a new hire placed in the Technical Team, stage 3),
#          tech:catalog/contract/new-hire-onboarding (precondition 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production
# Not covered, because undecided: how a need for a sandbox reaches the capability; whether public data and
# Durion's own non-personal artifacts may enter a sandbox (point to confirm after P-78); where sandbox
# infrastructure comes from; what a sandbox definition holds; joint experiments with a Product Team or a
# research partner.
# The first scenario rests on The Board's P-78 (open register 3, FINAL-SET.md, 10 December 2026).
# See Open questions in capabilities/sandbox-provisioning.md.
Feature: Sandbox provisioning

  Scenario: Only synthetic or made-up data, the Technical Team's own test accounts, public data and Durion's own non-personal artifacts are placed in a new sandbox
    Given a tools-development sandbox is being set up
    When customer data or personal data is to be placed in it
    Then that data is not placed in the sandbox
    And the sandbox may be set up with synthetic or made-up data, the Technical Team's own test accounts, public data or Durion's own non-personal artifacts

  Scenario: A sandbox is set up from its definition for the Technical Team's tools development
    Given an experiment, a validation or the development of a tool in the Technical Team needs a sandbox
    And a definition for the sandbox exists
    When the sandbox is provisioned
    Then a sandbox is set up from its definition
    And the sandbox is ready for use

  Scenario: A lab environment is ready for a person being onboarded
    Given a person placed in the Technical Team is to be introduced to the lab environment
    And Identity & access management has granted the person access to an existing tools-development sandbox
    When the lab environment is provisioned for the person
    Then a lab environment is ready for the person
    And the Onboarding guide can learn that it is ready

  Scenario: A person being onboarded joins an existing sandbox, with access granted in Identity & access management
    Given a person placed in the Technical Team is to be introduced to the lab environment
    When Sandbox provisioning makes the lab-access request
    Then the request names an existing tools-development sandbox for the person to join
    And the request goes to Identity & access management, which grants the access
    And no new sandbox is set up for the person
    And Sandbox provisioning grants no access itself

  Scenario: A lab environment is not shown as ready before the access is granted
    Given a lab-access request has been made for a person being onboarded
    And Identity & access management has not granted the access
    When the lab environment is to be shown as ready for the person
    Then it is not shown as ready

  Scenario: Nothing that is provisioned is production
    Given a sandbox is needed in the Technical Team
    When the sandbox is provisioned
    Then the sandbox is a non-production environment
    And nothing is set up or run in production

  Scenario: No sandbox is set up here for a Product Team's product development
    Given a Product Team needs an environment for its own product development
    When a tools-development sandbox is asked for to meet that need
    Then no sandbox is set up
    And the Product Team keeps its own sandboxes for product development
