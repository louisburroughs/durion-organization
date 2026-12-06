# id: tech:catalog/specification/domain-modeling-and-context-mapping-method
# status: draft
# steward: TBD
# capability: tech:capability/domain-modeling-and-context-mapping-method
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Ontology engineering methods),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; rows "ontology methods, coaching" and "knowledge-engineering method"),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 7),
#          guidelines/product-ontology/02-lifecycle.md (steps 1 and 2, Established)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# Not covered, because undecided: how teams learn of a revised or retired method; how a change of method
# reaches Domain agent methods. See Open questions in capabilities/domain-modeling-and-context-mapping-method.md.
Feature: Domain modeling and context mapping method

  Scenario: A method set by the Ontology methodologist is available to every Product Team
    Given the Ontology methodologist has set the domain modeling and context mapping method
    When a Product Team draws the domain map of its existing product
    Then the team can take up the method without asking for it
    And the method covers strategic domain modeling, decomposition into subdomains and context mapping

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
