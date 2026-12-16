# id: mgmt:catalog/specification/workplace-user-support
# status: accepted
# version: 1.0.0
# steward: mgmt:role/workplace-support-agent
# capability: mgmt:capability/workplace-user-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support;
#          Decisions from review, where granting a new employee's access sits, 4 December 2026; who declares
#          and coordinates an emergency),
#          ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 6; Resolving a
#          workplace support request, trigger, stages and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and the roles' relations),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
# rules: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: first-day support for a new employee (journey mgmt:journey/workplace-joiner-equipping, stage 6).
# The scenarios on what AI resolves and what a person takes follow the graph's mode, a candidate; the
# person's confirmation of an effect that cannot be undone or that reaches outside rests on Shared Operations 15.
# Not covered, because undecided: what limits the approved support offering states; whether support reaches
# out to a new employee unasked; a new employee who cannot reach support; a request the person does not
# confirm; how a suspected security incident is handed over; what is kept about a request.
# See Open questions in capabilities/workplace-user-support.md.
Feature: Workplace user support

  Scenario: A new employee's problem on the first day is resolved
    Given a new employee has a workplace device, accounts and the company software
    When the new employee reports a fault or asks for help with them
    Then the support request is taken up
    And the problem is resolved or the request fulfilled within Business Support's security and access policies
    And the new employee confirms

  @proposed
  Scenario: A request that needs administrative access goes to the Workplace technology administrator
    Given a support request from a new employee cannot be resolved without administrative access
    When the request is worked on
    Then it is passed to the Workplace technology administrator
    And the new employee's request stays open until it is resolved

  @proposed
  Scenario: A person takes a request that is outside the limits set for AI
    Given a support request that cannot be resolved within the limits set for AI
    When the request is worked on
    Then a person holding the Workplace support agent role takes it
    And the outcomes of requests resolved without a person are reviewed afterwards

  Scenario: Support grants no access
    Given a new employee needs access that the accounts do not have
    When the new employee asks support for it
    Then the access is not granted in workplace user support
    And the request for access goes to Identity & access management

  Scenario: A suspected security incident is not handled in support
    Given a support request from which a security incident is suspected
    When the suspicion arises
    Then the matter is handed to Business Support's Security incident response
    And support does not investigate or contain the incident itself

  Scenario: An effect that cannot be undone waits for a person
    Given an AI agent is resolving a support request with no person present
    And the resolution would wipe a device, order a replacement or have another effect that cannot be undone or that reaches outside
    When the effect is about to be made
    Then nothing takes effect until a person holding the Workplace support agent role confirms it
