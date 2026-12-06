# id: mgmt:catalog/specification/ai-agent-standards-approval
# status: draft
# steward: TBD
# capability: mgmt:capability/ai-agent-standards-approval
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, AI governance),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard: trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, candidate mode and roles),
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: how a proposal is reviewed and who is consulted; whether the security and
# obligations check is a step of approval; whether approval is a consensus or a CEO/CTO decision; whether the
# decision is taken here or in Technical standards approval; what follows a return.
# See Open questions in capabilities/ai-agent-standards-approval.md.
Feature: AI agent standards approval

  Scenario: Proposed AI agent requirements are approved and pass to publication
    Given the Technical Team has proposed AI agent requirements through Technical standards
    When the Standards steward approves them
    Then they are approved AI agent requirements
    And they pass to Standards publication and versioning, to bind every Product Team's agent

  Scenario: A proposal that is not approved is returned with reasons
    Given the Technical Team has proposed AI agent requirements through Technical standards
    When the Standards steward does not approve them
    Then the proposal is returned to the Technical Team with reasons
    And nothing passes to publication

  Scenario: Proposed requirements bind no team before approval
    Given AI agent requirements have been proposed and not approved
    When a Product Team oversees its own AI agent
    Then the team is not held to the proposed requirements

  Scenario: Approval sets the requirements and leaves each team's agent with the team
    Given AI agent requirements have been approved
    When a Product Team's agent is in production
    Then the Product Team still owns and oversees its own agent within the approved requirements
    And Standards does not oversee the agent

  Scenario: AI supports the review and a person decides
    Given AI has prepared a review of proposed AI agent requirements
    When no decision has been made by the Standards steward
    Then the requirements are neither approved nor returned
