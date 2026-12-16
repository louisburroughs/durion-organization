# id: tech:catalog/specification/agent-confirmation-and-halt-controls
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-confirmation-and-halt-controls
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?"),
#          ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access),
#          ontologies/technical/domain-models/journey-map.md (Providing agent confirmation and halt controls),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason; relations),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: how the controls reach the Management or Business Support Team for their corporate
# agents, and how a team's request comes in; which wrong actions halt an agent automatically; which autonomy levels exist. See Open questions in
# capabilities/agent-confirmation-and-halt-controls.md.
Feature: Agent confirmation and halt controls

  Scenario: Controls are not relied on until the Agent tooling engineer verifies them
    Given confirmation and halt controls have been designed with AI help in a tools-development sandbox
    And the Agent tooling engineer has not verified them
    When a Product Team asks for them for its agent
    Then the controls are not available to the team
    And no team relies on them as a safeguard over its agent

  Scenario: Controls the Agent tooling engineer declines do not stand
    Given the Agent tooling engineer has declined built controls
    When the decline is recorded
    Then the controls are not available to any team
    And controls verified earlier are unchanged

  Scenario: The Product Team applies and operates verified controls on its own agent
    Given the Agent tooling engineer has verified confirmation and halt controls
    When a Product Team deploys an agent that needs to act on Durion systems or data
    Then the team can set its agent's autonomy level, require human confirmation before an action and halt its agent
    And the Technical Team operates no control on any team's agent

  Scenario: The controls fix no autonomy rule of their own
    Given confirmation and halt controls are being built
    When no approved AI agent requirement sets an autonomy level or a check
    Then the controls fix no autonomy level, confirmation requirement or automatic halt on a team's behalf

  Scenario: Halting an agent is not retiring its identity
    Given a Product Team has halted its agent with verified controls
    When the halt takes effect
    Then the agent's identity and access are unchanged by the controls
    And retiring the identity or revoking the access stays with Identity and access management

  Scenario: In an incident the owning team halts first and restores only once the Security incident responder agrees
    Given a Product Team's agent is acting wrongly in a suspected security incident
    When the team uses its verified halt control
    Then the agent stops without waiting for Identity and access management
    And Identity and access management suspends the agent's identity once triage confirms an incident
    And the team restores the agent only once the Security incident responder agrees

  Scenario: Confirmation needs are read from permissions.yaml
    Given a tool's entry in permissions.yaml declares that an action needs human confirmation
    When the verified controls are applied to the tools an agent may call
    Then the controls require confirmation for that action
    And they add no confirmation need of their own

  Scenario: Corporate agents get the same controls
    Given the Management Team or the Business Support Team runs an AI agent in corporate systems
    When it asks for confirmation and halt controls for that agent
    Then the same verified controls are offered as to a Product Team
