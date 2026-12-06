# id: tech:catalog/specification/ai-agent-standards-proposal
# status: draft
# steward: TBD
# capability: tech:capability/ai-agent-standards-proposal
# sources: ontologies/technical/domain-models/domain-map.md and ontologies/management/domain-models/domain-map.md
#          (Decisions from review, AI governance for product AI agents; "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (row "AI agent and backup-and-recovery requirements
#          proposed for approval"), ontologies/technical/knowledge-graph/graph.yaml (description, mode reason),
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: the hand-off with Agent requirements drafting; how agent tooling and method
# knowledge reaches Technical standards; what the requirements hold; consultation before submission; what
# follows a return. See Open questions in capabilities/ai-agent-standards-proposal.md.
Feature: AI agent standards proposal

  Scenario: Approved AI agent requirements are submitted to Standards
    Given AI agent requirements for behaviour, autonomy and checks have been drafted with AI help
    When the Standards proposer approves them as the Technical Team's proposal
    Then the proposed AI agent requirements are submitted to Standards
    And the Standards steward has them for a decision

  Scenario: Requirements the Standards proposer has not approved are not submitted
    Given AI agent requirements have been drafted with AI help
    When the Standards proposer has not approved them
    Then nothing is submitted to Standards

  Scenario: Declined requirements are not submitted
    Given drafted AI agent requirements are awaiting the Standards proposer
    When the Standards proposer declines them
    Then nothing is submitted to Standards
    And the approved AI standards in force are unchanged

  Scenario: Proposed requirements bind no team and oversee no agent
    Given proposed AI agent requirements have been submitted to Standards
    When Standards has not approved them
    Then they bind no team and stay advice
    And each Product Team still owns and oversees its own agent
