# id: tech:catalog/specification/pipeline-automation
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/pipeline-automation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (purpose rules "Practices and tooling, not execution" and
#          "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"),
#          ontologies/technical/domain-models/context-map.md (row "Automation & agent tooling | CI/CD practices &
#          pipeline tooling | automation"),
#          ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; relations)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: the route from CI/CD practices & pipeline tooling to a Product Team; how a team's
# request comes in. See Open questions in capabilities/pipeline-automation.md.
# A failed step is a result reported to the Product Team, which sets stop or continue (fifth open register, tech5-061).
Feature: Pipeline automation

  Scenario: A release of the automation goes on only once the Agent tooling engineer approves it
    Given automation has been built with AI in a tools-development sandbox
    And the Agent tooling engineer has not approved the release
    When CI/CD practices & pipeline tooling asks for it
    Then the release is not handed over
    And no team relies on it

  Scenario: A release the Agent tooling engineer declines does not stand
    Given the Agent tooling engineer has declined a release of the automation
    When the decline is recorded
    Then the release is not handed over
    And releases approved earlier are unchanged

  Scenario: Only approved evaluation tooling is automated
    Given evaluation tooling has been built
    And the Agent tooling engineer has not approved the evaluation tooling
    When automation to run it in pipelines is to be built
    Then no automation of it is built or handed over

  Scenario: Approved automation is handed to pipeline tooling and the Technical Team runs it nowhere
    Given the Agent tooling engineer has approved a release of the automation
    When the release is handed over on the row "automation"
    Then CI/CD practices & pipeline tooling receives it to host in pipeline tooling
    And the Technical Team runs it in no team's pipeline and on no product

  Scenario: Approved automation binds no team
    Given the Agent tooling engineer has approved a release of the automation
    When the approval is recorded
    Then no Product Team is required to adopt it

  Scenario: A failed automation step is a result for the Product Team to act on
    Given a Product Team runs approved automation in its own pipeline
    When a step of the automation fails
    Then the failure is reported to the Product Team as a result
    And the Product Team sets whether the failure stops its own pipeline or release
    And the Technical Team sets no default that binds and approves or blocks nothing
