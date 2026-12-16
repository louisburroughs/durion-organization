# id: tech:catalog/specification/research-partnership-coordination
# status: accepted
# version: 1.0.0
# steward: tech:role/technology-researcher
# capability: tech:capability/research-partnership-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; "Practices and
#          tooling, not execution"; scope decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md (External parties, "research partnerships";
#          section 3, anti-corruption layer; subdomain link "promising results"),
#          ontologies/technical/domain-models/journey-map.md (Running a research partnership),
#          ontologies/business-support/domain-models/domain-map.md (Contract support; scope decision
#          "Contract signature"),
#          ontologies/technical/knowledge-graph/graph.yaml (mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 11;
#          Talent Development 11),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-084: Strategy agrees, a research agreement goes to Contract support),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-052: the request's
#          wording; R-10, R-11; P-14: what a research agreement settles; tech4-019: the two contracts)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# Not covered, because undecided: a partner's people in the Technical Team's sandboxes; who on Durion's side
# decides publication of shared results (the agreement's terms cover it, P-14 point 5); closing, renewing and a
# partner's withdrawal. See Open questions in capabilities/research-partnership-coordination.md.
# The fourth scenario rests on the graph's candidate mode (human-only), not on a recorded decision.
Feature: Research partnership coordination

  Scenario: A shared research question is taken up with a research partner
    Given a research question would benefit from an outside research partner, or a research partner has approached Durion
    When the Technology researcher works with the research partner on the question
    Then the research partnership and its shared research question are recorded
    And what the research partner brought is recorded in Durion's own terms

  Scenario: Coordinating a partnership makes no agreement
    Given the Technology researcher is working with a research partner
    When a contract with the research partner is wanted
    Then research partnership coordination has drafted, negotiated and signed nothing
    And the contract is left to Contract support and to the rules for contract signature

  Scenario: Joint work with a research partner runs nothing in production
    Given a research partnership has a shared research question
    When a joint experiment is run
    Then nothing of the joint experiment runs in production

  @proposed
  Scenario: Prepared material reaches a research partner only through a person
    Given material for a research partner has been prepared with the help of an AI agent
    When the material has not been sent by a person holding the Technology researcher role
    Then the research partner has received nothing

  Scenario: Shared results are recorded when the joint research is completed
    Given joint experiments with a research partner have produced results
    When the joint research is completed
    Then the shared results are recorded
    And promising results are available for generalization and validation

  Scenario: A university graduates are hired from is not a research partner on that ground
    Given Durion has hired graduates from a university
    And no research partnership with that university is recorded
    When the university is to be told, or asks, how its graduates have fared
    Then nothing about a graduate is taken in or told by research partnership coordination
    And the request goes to Talent Development, where a university graduates are hired from is handled

  Scenario: Nothing is shared before the partnership is agreed
    Given a research partnership is recorded
    And the Management Team has not agreed to it, or no research agreement with the partner exists
    When something is to be shared with the research partner
    Then nothing is shared with the research partner
    And the Management Team's agreement and the research agreement are asked for first

  Scenario: The Management Team's agreement and a research agreement are asked for before anything is shared
    Given a research partnership with a named partner organisation is recorded
    When the Technology researcher asks for the Management Team's agreement
    Then Strategy receives a request that names the partner as an organisation only, with the research question, why a partner is needed, what would be shared and that nothing runs in production
    And the request names no person at the partner
    And when the Technology researcher asks Contract support for a research agreement, Contract counsel receives the research question, the partner and what would be shared
    And neither request is itself an agreement

  Scenario: A refusal by the Management Team stops the sharing
    Given the Technology researcher has asked for the Management Team's agreement to a research partnership
    When the Management Team refuses it with its reason
    Then nothing is shared with the research partner
    And the refusal and its reason are recorded with the partnership
