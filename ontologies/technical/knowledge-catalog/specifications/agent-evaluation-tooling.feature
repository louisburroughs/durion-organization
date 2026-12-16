# id: tech:catalog/specification/agent-evaluation-tooling
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-evaluation-tooling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "Who owns AI governance
#          for product AI agents?"),
#          ontologies/product-team/domain-models/journey-map.md (Adapting the product to an AI model change),
#          ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason; contributing role),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 5 and 8),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: how a Product Team's request reaches this subdomain; whether tooling must be
# revised for a replacement model. See Open questions in capabilities/agent-evaluation-tooling.md.
Feature: Agent evaluation tooling

  Scenario: Approved tooling reaches Product engineering and SRE
    Given the Agent tooling engineer has approved evaluation tooling
    When the tooling is offered to a Product Team
    Then it reaches the team's Product engineering and SRE on the tooling's own context-map row
    And for a model change with no fitting tooling offered, the team uses its own tests and records the gap

  Scenario: Evaluation tooling is not relied on until the Agent tooling engineer approves it
    Given evaluation tooling has been built with AI in a tools-development sandbox
    And the Agent tooling engineer has not approved it
    When a Product Team asks for it to evaluate its agent
    Then the tooling is not available to the team
    And no team relies on it to judge its agent

  Scenario: Tooling the Agent tooling engineer declines does not stand
    Given the Agent tooling engineer has declined built evaluation tooling
    When the decline is recorded
    Then the tooling is not available to any team
    And evaluation tooling approved earlier is unchanged

  Scenario: The Product Team runs approved tooling and judges its own agent
    Given the Agent tooling engineer has approved evaluation tooling
    And a Product Team is choosing a replacement model after a model change notice
    When the team evaluates its agent's actions with the tooling
    Then the team judges whether its agent behaves as its catalog says
    And the Technical Team runs nothing on the product and approves no release

  Scenario: The tooling evaluates only against stated criteria
    Given evaluation tooling is being built
    When no ontology rule or AI agent requirement states what a correct action is
    Then the tooling adds no criterion of its own

  Scenario: The Product Team supplies the criteria from its catalog and approved standards
    Given the Agent tooling engineer has approved evaluation tooling
    And AI agent requirements have been drafted but not approved by Standards
    When a Product Team runs the tooling on its agent
    Then the team supplies the criteria from its own catalog and from approved standards
    And the drafted requirements are not used as criteria

  Scenario: A failed validation or packaging withdraws the approval
    Given the Agent tooling engineer has approved evaluation tooling
    When a later validation or packaging of it fails
    Then the approval is withdrawn
    And the tooling is not available as released to any team

  Scenario: A released version is entered in the one register
    Given the Agent tooling engineer has approved the release of evaluation tooling
    When it is released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it

  Scenario: Approved tooling binds no team
    Given the Agent tooling engineer has approved evaluation tooling
    When the approval is recorded
    Then the tooling is available for Product Teams to run themselves
    And no Product Team is required to adopt it
