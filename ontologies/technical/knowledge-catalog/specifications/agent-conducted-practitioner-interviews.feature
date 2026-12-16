# id: tech:catalog/specification/agent-conducted-practitioner-interviews
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-methods-engineer
# capability: tech:capability/agent-conducted-practitioner-interviews
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research, stage 2),
#          ontologies/technical/domain-models/journey-map.md (Adapting practitioner interviews for agents),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; rows "interview & observation agents" and "domain agent methods"),
#          guidelines/product-ontology/04-practitioner-research.md (last paragraph),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 8)
# rules: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention (points 1 to 6; Proposed safeguards);
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies;
#        pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Not covered, because undecided: whether an agent may conduct a session with no person present; at what point in an
# agent-run session the agent asks for the separate yes to an AI agent taking part (P-60 settles consent before any
# session); which US states' or Canadian law applies. See Open questions in capabilities/agent-conducted-practitioner-interviews.md.
Feature: Agent-conducted practitioner interviews

  Scenario: A completed agent-conducted method carries the practitioner research safeguards
    Given the Practitioner research methodologist has set the practitioner research safeguards
    And the Agent methods engineer has completed a version of the agent-conducted interview method built on them
    When a Product Team's Practitioner researcher reads the method to choose how to gather evidence
    Then the method states which practitioner research safeguards it carries
    And it states no privacy requirement, retention period or jurisdiction of its own

  Scenario: A version drafted with AI help is not offered until the Agent methods engineer completes it
    Given an AI agent has drafted a revised version of the agent-conducted interview method
    And the Agent methods engineer has not completed it
    When a Product Team's Practitioner researcher chooses a research method
    Then the drafted version is not among the methods offered
    And the version completed before still stands

  @proposed
  Scenario: No version is adapted before the safeguards are set
    Given no practitioner research safeguards have been set
    When the Agent methods engineer is asked to adapt the interview and observation methods for agent-run sessions
    Then no version of the agent-conducted interview method is completed
    And the need for safeguards is put to Practitioner research methods

  Scenario: A new version is piloted before it is offered
    Given the Agent methods engineer has completed a new version of the agent-conducted interview method
    And its pilot has not been judged against success criteria written before the pilot started
    When the version is to be offered to Product Teams
    Then it is not offered
    And a version offered earlier still stands
    And the pilot runs inside a willing Product Team's research and its judgement is recorded in Practitioner research methods

  Scenario: A Product Team chooses the method and runs its research itself
    Given a research question has been framed in a Product Team
    And a version of the agent-conducted interview method has been published to Product Teams
    When the team's Practitioner researcher chooses whether to use it
    Then the choice is the team's and needs no approval from the Technical Team
    And the team runs its own sessions, oversees its own agent and holds its research records
    And the relationship with practitioners stays with the team's Practitioner researcher
