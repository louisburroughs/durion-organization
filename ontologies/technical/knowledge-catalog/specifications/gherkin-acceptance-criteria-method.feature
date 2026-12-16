# id: tech:catalog/specification/gherkin-acceptance-criteria-method
# status: accepted
# version: 1.0.0
# steward: tech:role/specification-practice-coach
# capability: tech:capability/gherkin-acceptance-criteria-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; row "specification & contract templates"),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 12),
#          guidelines/product-ontology/02-lifecycle.md (step 3, Established),
#          guidelines/product-ontology/08-how-to-build.md (step 15, item 3)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# Not covered, because undecided: how teams learn of a changed practice; which Product Team subdomain
# receives it; where the .feature files sit. See Open questions in capabilities/gherkin-acceptance-criteria-method.md.
Feature: Gherkin acceptance criteria method

  Scenario: An approved practice is available to every Product Team with the specification and contract templates
    Given the Specification practice coach has approved the Gherkin acceptance criteria practice and its templates
    When a Product Team writes the acceptance criteria of its capabilities
    Then the team can take up the practice without asking for it
    And the practice asks that each scenario state a business outcome, not a click path

  @proposed
  Scenario: A drafted practice is not offered until the coach approves it
    Given an AI agent has drafted a revision of the practice
    And the Specification practice coach has not approved it
    When a Contract and tool curator reads the practice
    Then the drafted revision is not part of it
    And the practice approved before still stands

  @proposed
  Scenario: A declined draft does not stand
    Given an AI agent has drafted a revision of the practice
    When the Specification practice coach declines it
    Then the revision is offered to no team
    And the practice approved before is unchanged

  Scenario: The practice writes and approves no team's acceptance criteria
    Given a Product Team has written acceptance criteria for its capabilities
    When the team approves its specifications
    Then the Technical Team has written, approved or rejected none of them
    And nothing is required of the team on the practice's own authority
