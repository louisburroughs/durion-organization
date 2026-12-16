# id: tech:catalog/specification/agent-requirements-drafting
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-requirements-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Decisions from review, "Who approves technical standards?" and
#          "Who owns AI governance for product AI agents?"),
#          ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; relations),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5;
#          Architecture & Standards 4)
# rules: bss:catalog/policy/security-policies-published-once-for-every-team,
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: the cross-domain contract for the row to Technical standards; how the security
# and privacy policies reach Automation & agent tooling. See Open questions in
# capabilities/agent-requirements-drafting.md.
Feature: Agent requirements drafting

  @proposed
  Scenario: A draft no person has confirmed goes nowhere
    Given AI has helped draft AI agent requirements
    And the Agent tooling engineer has not confirmed the draft
    When the requirements to evaluate against are sought
    Then the draft is not offered as AI agent requirements
    And it is not put forward through Technical standards

  Scenario: Drafted AI agent requirements bind no team
    Given the Agent tooling engineer has confirmed a draft of the AI agent requirements
    And Standards has not approved them
    When a Product Team's agent is considered against them
    Then no team is bound by the draft
    And the draft stays advice until Standards approves it

  Scenario: The draft applies the published security and privacy policies as they are
    Given a security or privacy policy is published for every team
    When AI agent requirements are drafted
    Then the draft applies the policy as published
    And the draft keeps no version of the policy of its own and changes nothing in it

  Scenario: The Product Team keeps owning and overseeing its own agent
    Given the Agent tooling engineer has confirmed a draft of the AI agent requirements
    When the draft is made available
    Then it sets no team's autonomy level and judges no team's agent
    And each Product Team owns and oversees its own agent

  Scenario: A confirmed draft is handed on through AI agent standards proposal, not submitted from here
    Given the Agent tooling engineer has confirmed a draft of the AI agent requirements
    When the draft is to go forward for approval
    Then AI agent standards proposal hands the finished draft to Technical standards
    And Technical standards submits it to Standards
    And nothing is submitted to Standards from Agent requirements drafting

  Scenario: A draft is not used as evaluation criteria
    Given the Agent tooling engineer has confirmed a draft of the AI agent requirements
    And Standards has not approved them
    When a Product Team runs agent evaluation tooling on its agent
    Then the draft is not offered as criteria to evaluate against
    And the criteria come from the Product Team's own catalog and approved standards
