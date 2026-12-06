# id: tech:catalog/specification/agent-action-trail-tooling
# status: draft
# steward: TBD
# capability: tech:capability/agent-action-trail-tooling
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?"),
#          ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access),
#          ontologies/technical/domain-models/journey-map.md (Providing agent action trail tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: how the tooling reaches a Product Team; how the retention rules for agent logs
# reach this subdomain and what period applies; the split with agent action observability; agents in corporate
# systems; what a complete trail contains beyond action, tool and rule. See Open questions in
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
