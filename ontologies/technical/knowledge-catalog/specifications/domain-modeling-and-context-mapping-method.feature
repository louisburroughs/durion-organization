# id: tech:catalog/specification/domain-modeling-and-context-mapping-method
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/domain-modeling-and-context-mapping-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Ontology engineering methods),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; rows "ontology methods, coaching" and "knowledge-engineering method"),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 7),
#          guidelines/product-ontology/02-lifecycle.md (steps 1 and 2, Established),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1, 11 and 12),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# decisions: Knowledge Engineering 11 (a "method revised" message on the row "knowledge-engineering method"),
#            Knowledge Engineering 12 (the method is used at stage 8, drawing of the context map),
#            Q-126, second confirmation cycle, 10 December 2026 (teams learn of a revised or withdrawn method
#            from the method event on the existing row; the notice binds no team)
# See Open questions in capabilities/domain-modeling-and-context-mapping-method.md.
Feature: Domain modeling and context mapping method

  Scenario: A method set by the Ontology methodologist is available to every Product Team
    Given the Ontology methodologist has set the domain modeling and context mapping method
    When a Product Team draws the domain map of its existing product
    Then the team can take up the method without asking for it
    And the method covers strategic domain modeling, decomposition into subdomains and context mapping

  @proposed
  Scenario: A method drafted with AI help is not the method until the methodologist sets it
    Given an AI agent has drafted a revision of the method and compared it with the method in use
    And the Ontology methodologist has not set the revision
    When a Domain modeler reads the method
    Then the drafted revision is not part of it
    And the method set before still stands

  Scenario: The method decides nothing in a team's model
    Given a Product Team has drawn its domain map with the method
    When the team agrees its domain map
    Then the Technical Team has approved or changed nothing in the team's domain map or context map
    And the team stays accountable for its own ontology

  Scenario: The method binds no team on its own authority
    Given a Product Team draws its domain map in a way the method does not describe
    When the method is asked to be required of the team
    Then nothing is required of the team
    And a requirement on every team can come only from a standard approved in Standards

  Scenario: A method that should become a rule goes on as a proposal
    Given the Ontology methodologist finds that part of the method should bind every product ontology
    When the method is set
    Then that part is offered as a method
    And a revision of the product ontology guidelines is proposed for Standards to approve

  Scenario: A revised method reaches Domain agent methods as a message
    Given the Ontology methodologist has set a revision of the method
    When the revision is handed to Domain agent methods
    Then it crosses as a "method revised" message on the row "knowledge-engineering method"
    And no other hand-off step or capability is used

  @proposed
  Scenario: A revision not yet set is not sent to Domain agent methods
    Given an AI agent has drafted a revision of the method
    And the Ontology methodologist has not set the revision
    When the revision is to be sent to Domain agent methods
    Then no "method revised" message is sent
    And the method set before still stands

  Scenario: The method is used to draw the context map
    Given a Product Team has drawn the domain map of its existing product
    When the team draws its context map
    Then the team can take up the method for context mapping without asking for it
    And the Technical Team approves or changes nothing in the team's context map

  Scenario: Teams learn of a revised or withdrawn method from the method event
    Given the Ontology methodologist has set a new version of the method, or a version that withdraws it
    When the version is made available
    Then Product Teams learn of it from the method event on the row "ontology methods, coaching"
    And no other notice is sent
    And the notice requires nothing of any team
