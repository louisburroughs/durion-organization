# id: tech:catalog/specification/ai-agent-standards-proposal
# status: accepted
# version: 1.0.0
# steward: tech:role/standards-proposer
# capability: tech:capability/ai-agent-standards-proposal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md and ontologies/management/domain-models/domain-map.md
#          (Decisions from review, AI governance for product AI agents; "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (row "AI agent and backup-and-recovery requirements
#          proposed for approval"), ontologies/technical/knowledge-graph/graph.yaml (description, mode reason),
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4; AI & Agent Engineering 5),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046)
# Not covered, because undecided: how agent method knowledge reaches the draft; what the requirements hold;
# which Management node is Standards' one approval capability. See Open questions in
# capabilities/ai-agent-standards-proposal.md. Not covered, because it sits elsewhere: hearing the teams the
# requirements would bind, in Standards proposal drafting (Q-004, 10 December 2026; tech2-034).
Feature: AI agent standards proposal

  Scenario: Approved AI agent requirements are submitted to Standards
    Given Agent requirements drafting has handed over a finished draft of AI agent requirements for behaviour, autonomy and checks
    When the Standards proposer approves it as the Technical Team's proposal
    Then the proposed AI agent requirements are submitted to Standards
    And the Standards steward has them for a decision in Standards' one approval capability

  Scenario: AI agent requirements are not drafted here
    Given no finished draft has come from Agent requirements drafting
    When AI agent requirements are asked to be proposed
    Then nothing is drafted in this capability
    And nothing is submitted to Standards

  Scenario: AI agent requirements reach Standards only through Technical standards
    Given a finished draft of AI agent requirements exists in Agent requirements drafting
    When it is to reach Standards
    Then it is submitted by this capability in Technical standards
    And it is not submitted to Standards by any other route

  @proposed
  Scenario: Requirements the Standards proposer has not approved are not submitted
    Given a finished draft of AI agent requirements has been handed over
    When the Standards proposer has not approved them
    Then nothing is submitted to Standards

  @proposed
  Scenario: Declined requirements are not submitted
    Given a handed-over draft of AI agent requirements is awaiting the Standards proposer
    When the Standards proposer declines them
    Then nothing is submitted to Standards
    And the approved AI standards in force are unchanged

  Scenario: Proposed requirements bind no team and oversee no agent
    Given proposed AI agent requirements have been submitted to Standards
    When they have not been approved in Standards
    Then they bind no team and stay advice
    And each Product Team still owns and oversees its own agent
