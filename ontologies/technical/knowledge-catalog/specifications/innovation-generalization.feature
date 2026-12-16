# id: tech:catalog/specification/innovation-generalization
# status: accepted
# version: 1.0.0
# steward: tech:role/innovation-generalizer
# capability: tech:capability/innovation-generalization
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Generalization & validation; purpose),
#          ontologies/technical/domain-models/context-map.md (design principle 3; rows "promising results" and
#          "validated innovations"; section 2, "ACL in Experimentation & Innovation"),
#          ontologies/product-team/domain-models/journey-map.md (Sharing a local innovation with the Technical Team, stage 5), ontologies/technical/domain-models/journey-map.md (Generalizing and validating an innovation, stage 1),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; role relations),
#          tech:catalog/contract/product-team-innovation-intake (guarantees 1, 5 and 10),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Not covered, because undecided: generalizing with no Technical Team experiment; waiting for the recording of intellectual property; how personal data in the material is masked; withdrawal by the origin team;
# shared semantic models.
# See Open questions in capabilities/innovation-generalization.md.
Feature: Innovation generalization

  Scenario: An approved general form becomes a generalized innovation
    Given a Product Team has shared an innovation and the Technical Team has recorded it as received, in the origin team's own terms
    And a draft generalization restates it in general terms
    When the Innovation generalizer approves the draft as keeping the original meaning
    Then the innovation stands as a generalized innovation, naming its origin team
    And it is available for cross-context validation

  @proposed
  Scenario: A draft generalization is not a generalization until the Innovation generalizer approves it
    Given a draft generalization has been prepared
    When the Innovation generalizer has not approved it, or declines it because it does not keep the original meaning
    Then no generalized innovation stands on that draft
    And nothing passes to cross-context validation on it

  Scenario: A generalized innovation is offered to no team until it is validated
    Given an innovation stands as a generalized innovation
    When another team asks to reuse it
    Then nothing is offered for reuse from Generalization & validation
    And only a validated innovation passes to Packaging & dissemination

  Scenario: Generalizing changes nothing in the origin team's product and assigns no intellectual property
    Given an innovation is being generalized
    When the generalization is approved or declined
    Then the origin team's use of the innovation in its own product is neither approved, changed nor stopped
    And nothing is run in production
    And no intellectual property is assigned

  Scenario: The origin team's answer on meaning is advice and the approval does not wait
    Given the Innovation generalizer has asked the origin team about the meaning of its innovation through Product Team innovation intake
    When the origin team has not answered, or answers
    Then the Innovation generalizer may approve or decline the draft without waiting
    And any answer is recorded as advice
    And the advice does not bind the origin team to adopt the generalized result
