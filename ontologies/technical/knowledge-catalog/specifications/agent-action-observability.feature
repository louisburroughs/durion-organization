# id: tech:catalog/specification/agent-action-observability
# status: draft
# steward: TBD
# capability: tech:capability/agent-action-observability
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; scope decisions
#          "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical
#          standards?", "Who owns AI governance for product AI agents?", "How far do legal holds and the retention
#          schedule reach?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "observability practices & tooling";
#          open host service),
#          ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and
#          access, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: the line with Agent action trail tooling (what the trail holds); what the
# capability does for one agent in stage 5 and whether Security monitoring draws on it; tooling built on
# proposed requirements; a Product Team's need; personal data in the trail; the line with Monitoring tooling
# provision; what the approval checks. See Open questions in capabilities/agent-action-observability.md.
Feature: Agent action observability

  Scenario: Agent observability tooling is offered only once the Observability tooling engineer has approved it
    Given agent observability tooling has been built with AI for observing a product AI agent's actions
    When the Observability tooling engineer approves the tooling
    Then the tooling is offered to every Product Team's SRE

  Scenario: Built tooling that is not approved, or is declined, is offered to no team
    Given agent observability tooling has been built
    When the Observability tooling engineer has not approved it, or declines it
    Then the tooling is offered to no Product Team
    And the agent observability tooling already offered is unchanged

  Scenario: The Product Team keeps and observes its agent's trail; the Technical Team runs nothing
    Given agent observability tooling is offered
    When a Product Team's AI agent is in production
    Then the team's Site reliability engineer operates the tooling and oversees the agent
    And the Technical Team keeps no agent's trail, observes no agent and halts or restricts no agent

  Scenario: The team holding an agent's logs carries out the retention schedule and legal holds
    Given a Product Team keeps its agent's action trail with the offered tooling
    When the retention schedule or a legal hold reaches the agent's logs
    Then the Product Team holding the logs carries out the rules that Records management & retention sets
    And the Technical Team sets no retention period and disposes of no agent log

  Scenario: Offered tooling binds no team
    Given agent observability tooling is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only AI agent requirements approved in the Management Team's Standards subdomain would bind the team
