# id: tech:catalog/specification/generator-fault-notification
# status: draft
# steward: TBD
# capability: tech:capability/generator-fault-notification
# sources: ontologies/technical/domain-models/domain-map.md (MCP tool generation; purpose rules "Practices and tooling,
#          not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and
#          "Production operations"),
#          ontologies/technical/domain-models/journey-map.md (Correcting a faulty MCP generator, stages 1 and 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 2, 3 and 8)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: the row the referral to Business Support takes; how a fault report arrives; the
# warning's route; adopters the register does not show; what happens to the faulty version. See Open questions in
# capabilities/generator-fault-notification.md.
Feature: Generator fault notification

  Scenario: Nothing reaches a team until the MCP generator maintainer confirms the fault and approves the warning
    Given a team or a pipeline check reports that a released MCP generator produced a wrong MCP tool catalog or permission mapping
    And a warning and a fix have been drafted with AI
    And the MCP generator maintainer has not confirmed the fault or approved the draft
    When the warning is to be sent to the adopting teams
    Then no team receives the warning

  Scenario: A fault the MCP generator maintainer does not confirm is not notified
    Given a suspected generator fault has been reported
    When the MCP generator maintainer does not confirm the fault
    Then nothing is sent to any team
    And the released generator version stands as it was

  Scenario: An approved warning reaches every team the register shows as having adopted the generator
    Given the MCP generator maintainer has confirmed the fault and approved the warning
    And the recommendation and adoption register shows the teams that adopted the generator
    When the warning is sent
    Then every one of those adopting teams receives the warning
    And the warning names teams, never a person

  Scenario: The warning goes at once with the risk and a workaround, before the corrected version
    Given the MCP generator maintainer has confirmed the fault and approved the warning
    And no corrected generator version has been released yet
    When the warning is sent
    Then the adopting teams receive it at once, with the risk and a workaround
    And the corrected version follows through MCP tool catalog generation

  Scenario: The fix is built in a sandbox and each team regenerates its own catalog
    Given the MCP generator maintainer has confirmed a generator fault
    When the fix is built and tested
    Then it is built and tested only in a tools-development sandbox
    And the Technical Team regenerates, changes or holds no product's MCP tool catalog
    And each adopting team is advised, not required, to regenerate

  Scenario: A mapping that grants more than permissions.yaml allows is referred to Business Support
    Given the MCP generator maintainer has confirmed that a released generator produced a permission mapping granting more than the team's permissions.yaml allows
    When the fault is handled
    Then it is referred to Business Support's Data Management & Security
    And whether it is a security incident is left to Business Support
    And the warning to the adopting teams is not held back for the referral

  Scenario: A wrong catalog that comes from a team's own files is not a generator fault
    Given a Product Team's MCP tool catalog is wrong because of its own OpenAPI.yaml or permissions.yaml
    When a generator fault warning is asked for
    Then no warning is drafted
    And the correction stays with the team that owns the files and the catalog
