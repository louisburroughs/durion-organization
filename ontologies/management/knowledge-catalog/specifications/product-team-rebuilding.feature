# id: mgmt:catalog/specification/product-team-rebuilding
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/product-team-rebuilding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Human Resources;
#          Decisions from review, who forms the first members or rebuilds a team),
#          ontologies/management/domain-models/journey-map.md (Rebuilding a Product Team),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio, pt:catalog/policy/team-selects-its-own-members,
#        mgmt:catalog/invariant/only-management-ends-employment
# Decided in Strategy & Governance 4 and 12 (decisions-steward-survey.md): selection by named hand-over until the team
# can reach consensus; the formed members hold the team's side and TMLUs are agreed before hiring returns.
# Not covered, because undecided: what "lost most of its people" means; whether the remaining members take part
# in or may object to a choice; the context-map row that carries a person chosen; what happens when no
# suitable person is available or a person chosen declines; whether the published conditions of employment
# apply to a person chosen here. See Open questions in capabilities/product-team-rebuilding.md.
# The last scenario rests on the capability's candidate mode (human-only), which is not agreed.
Feature: Product Team rebuilding

  Scenario: A team that has lost most of its people is rebuilt until it hires for itself again
    Given a Product Team has lost most of its people
    When the Portfolio steward chooses members for the team
    Then the team has enough members to run its product
    And the team resumes its own selection and hiring

  Scenario: Once the team hires for itself again, no further member is chosen for it
    Given a Product Team has been rebuilt
    And the team has resumed its own selection and hiring
    When the team needs a further member
    Then the team selects and hires that member itself
    And no member is chosen for the team in Product portfolio management

  Scenario: Members are selected by named hand-over until the team can reach consensus
    Given a Product Team is being rebuilt
    And the team cannot yet reach consensus
    When a member is chosen in Product portfolio management
    Then the chosen person is handed over by name to Talent acquisition
    And the team's TMLUs are agreed before hiring returns to the team

  Scenario: Rebuilding employs nobody and ends nobody's employment
    Given the Portfolio steward has chosen a person who is not yet an employee of Durion
    When the person is to join the team
    Then the person is taken on as an employee in Talent acquisition
    And no employment is created or ended in Product portfolio management

  @proposed
  Scenario: The choice of a member is made by a person
    Given a Product Team is being rebuilt
    When a member is chosen for the team
    Then the choice is made by the holder of a role
    And no AI agent chooses a member
