# id: tech:catalog/specification/agent-action-observability
# status: accepted
# version: 1.0.0
# steward: tech:role/observability-tooling-engineer
# capability: tech:capability/agent-action-observability
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; scope decisions
#          "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical
#          standards?", "Who owns AI governance for product AI agents?", "How far do legal holds and the retention
#          schedule reach?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "observability practices & tooling";
#          open host service),
#          ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and
#          access, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7),
#          ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime
#          policies, The Board, 14 December 2026)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what the trail holds; what the capability does for one agent in stage 5 and
# whether Security monitoring takes the export (Business Support's decision); tooling built on
# proposed requirements; a Product Team's need; personal data in the trail; what the approval checks. See Open questions in capabilities/agent-action-observability.md.
Feature: Agent action observability

  @proposed
  Scenario: Agent observability tooling is offered only once the Observability tooling engineer has approved it
    Given agent observability tooling has been built with AI for observing a product AI agent's actions
    When the Observability tooling engineer approves the tooling
    Then the tooling is offered to every Product Team's SRE

  Scenario: Observability is built on the one trail component
    Given Agent action trail tooling has built, demonstrated in a sandbox and released the component that records and reads an agent's trail
    When agent observability tooling is built
    Then it uses that component to read the trail
    And it adds practices, dashboards and alerts on top of it
    And it builds no recorder or reader of its own

  Scenario: Observed agent activity can be exported to Security monitoring
    Given a Product Team observes its agent's actions with the offered tooling
    When the team exports what it observes to Business Support's Security monitoring
    Then the tooling provides the export
    And whether and how Security monitoring takes agent activity is decided by Business Support

  @proposed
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

  # Business Support runtime policies, The Board, 14 December 2026 (C1 to C3; record ids only; fix 5).
  @proposed
  Scenario: Agent logs are deleted by age, each class by its own period
    Given a Product Team runs an AI agent and keeps its logs with the offered tooling
    And Records management & retention has set the period of each log class: decision logs 13 months, allowed request text 30 days, security-incident logs their own period of at least 2 years
    When an AI agent proposes to delete the entries of a class that are past its period and under no legal hold
    And the team's Site reliability engineer approves the disposal
    Then those entries are deleted
    And no entry is deleted before its period has passed or without that approval
    And the tooling sets no period of its own

  Scenario: A legal hold pauses the deletion of agent logs
    Given Records management & retention has placed a legal hold on agent logs a Product Team keeps
    And the team's Site reliability engineer has recorded the hold
    When the entries it covers pass their period
    Then they are not deleted
    And they are deleted by age again only once the team records that the hold is lifted

  @proposed
  Scenario: Each disposal of agent logs is recorded
    Given a disposal of agent logs has been approved and carried out
    When the disposal is recorded
    Then the record gives its date, the log class, the number of entries deleted, the holding team and the holds that kept entries back
    And Records management & retention can read it
    And neither the logs nor the record hold names, contacts or request text, only record ids

  Scenario: Offered tooling binds no team
    Given agent observability tooling is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only AI agent requirements approved in the Management Team's Standards subdomain would bind the team

  # Third open register, tech3-035 (shape of tech3-039); what counts as security-relevant is P-14 (bss3-061), draft.
  Scenario: A security-relevant finding about offered agent observability tooling goes once to Security operations
    Given agent observability tooling is offered
    And a fault is found in it that exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability, or it is not clear whether it does
    When the finding is recorded
    Then it is sent once, from Reliability & observability practices, to Security operations & incident response for vulnerability tracking
    And it is not also sent on the Automation & agent tooling row
    And it carries no personal data and no run-time agent activity
