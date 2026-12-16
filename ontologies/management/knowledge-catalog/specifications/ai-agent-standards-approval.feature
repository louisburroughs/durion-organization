# id: mgmt:catalog/specification/ai-agent-standards-approval
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/ai-agent-standards-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, AI governance),
#          ontologies/management/domain-models/journey-map.md (Approving a technical standard: trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, candidate mode and roles),
#          pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1, Shared Operations 2)
# Decided (Shared Operations 1): this capability is a review step; the decision on AI agent requirements is taken
# in Technical standards approval, by Management Team consensus with the CTO's agreement, and recorded with its reasons.
# Decided (Shared Operations 2): the check against security policies and obligations comes before the decision;
# there is no consultation of Standards' own.
# Decided (third open register, tech3-046): a returned proposal may be put forward again as a new version answering each recorded reason.
# Not covered, because undecided: what the requirements hold; whether a check of
# something against approved requirements sits here.
# See Open questions in capabilities/ai-agent-standards-approval.md.
Feature: AI agent standards approval

  Scenario: Proposed AI agent requirements are reviewed and passed to the decision
    Given the Technical Team has proposed AI agent requirements through Technical standards
    When the review of the proposal has been prepared
    Then the review passes to Technical standards approval for the decision
    And nothing is approved or returned in this review

  Scenario: Approved AI agent requirements pass to publication
    Given proposed AI agent requirements have been reviewed
    When the Management Team approves them by consensus with the CTO's agreement in Technical standards approval
    Then they are approved AI agent requirements
    And they pass to Standards publication and versioning, to bind every Product Team's agent

  Scenario: The review includes the check against security policies and obligations
    Given proposed AI agent requirements are being reviewed
    When the review is prepared
    Then it records the check against Business Support's security policies and Compliance's obligations
    And it records the Product Teams' comments the proposal carries
    And Standards runs no consultation of its own

  Scenario: Proposed requirements bind no team before approval
    Given AI agent requirements have been proposed and not approved
    When a Product Team oversees its own AI agent
    Then the team is not held to the proposed requirements

  Scenario: Approval sets the requirements and leaves each team's agent with the team
    Given AI agent requirements have been approved
    When a Product Team's agent is in production
    Then the Product Team still owns and oversees its own agent within the approved requirements
    And Standards does not oversee the agent

  Scenario: AI supports the review and the decision is the Management Team's
    Given AI has prepared a review of proposed AI agent requirements
    When the Management Team has not decided in Technical standards approval
    Then the requirements are neither approved nor returned
