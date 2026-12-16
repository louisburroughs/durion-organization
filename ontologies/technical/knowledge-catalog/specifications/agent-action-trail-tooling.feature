# id: tech:catalog/specification/agent-action-trail-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-action-trail-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?"),
#          ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access),
#          ontologies/technical/domain-models/journey-map.md (Providing agent action trail tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 6 and 8)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: how the tooling reaches a Product Team; how the retention rules for agent logs
# reach this subdomain and what period applies; what Business Support decides reaches Security monitoring; agents in
# corporate systems; what a complete trail contains beyond action, tool and rule. See Open questions in
# capabilities/agent-action-trail-tooling.md.
Feature: Agent action trail tooling

  Scenario: Trail tooling is not relied on until the Agent tooling engineer approves its completeness
    Given trail tooling has been built with AI in a tools-development sandbox
    And the Agent tooling engineer has not approved it as complete
    When a Product Team asks for it to trace its agent's actions
    Then the tooling is not available to the team
    And no team relies on it as the trail of its agent

  Scenario: Tooling the Agent tooling engineer declines does not stand
    Given the Agent tooling engineer has declined built trail tooling
    When the decline is recorded
    Then the tooling is not available to any team
    And trail tooling approved earlier is unchanged

  Scenario: Approved tooling records the action, the tool and the ontology rule
    Given the Agent tooling engineer has approved trail tooling
    When a Product Team's agent acts with the tooling in place
    Then each recorded action names the tool the agent used and the ontology rule it acted on
    And the trail is kept in the team's product, not by the Technical Team

  Scenario: The tooling leaves retention and legal holds to the rules and their holder
    Given trail tooling is being built
    When the trail it records would reach the end of a retention period or fall under a legal hold
    Then the tooling sets no retention period of its own
    And it disposes of no trail entry itself

  Scenario: The tooling decides nothing about the agent
    Given the Agent tooling engineer has approved trail tooling
    When a trail shows an agent acting wrongly
    Then the tooling grants or revokes no identity or access and halts no agent
    And the Product Team reviews the trail and oversees its own agent

  Scenario: The trail and its reader reach the monitoring tooling only after sandbox demonstration and release
    Given the Agent tooling engineer has approved trail tooling and its reader
    And they have not yet been demonstrated in a tools-development sandbox and released
    When Reliability & observability practices asks to fit them into the monitoring tooling
    Then they are not offered for fitting
    And once demonstrated and released, the fitting is done by Reliability & observability practices, not here

  Scenario: Agent activity reaches Security monitoring only as Business Support decides
    Given a Product Team keeps the trail of its agent with released trail tooling
    When agent activity is to go to Business Support's Security monitoring
    Then what goes and how is as Business Support decides
    And the trail tooling decides nothing about it

  Scenario: A failed validation or packaging withdraws the approval
    Given the Agent tooling engineer has approved trail tooling
    When a later validation or packaging of it fails
    Then the approval is withdrawn
    And the tooling is not available as released to any team

  Scenario: A released version is entered in the one register
    Given the Agent tooling engineer has approved the release of trail tooling
    When it is released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it
