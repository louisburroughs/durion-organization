# id: tech:catalog/specification/adr-method-and-templates
# status: draft
# steward: TBD
# capability: tech:capability/adr-method-and-templates
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason, roles; candidate),
#          ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); scope decision "Architecture & platform services"),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2),
#          ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stage 3),
#          guidelines/product-ontology/03-knowledge-authority.md (Decision records: ADRs Established)
# Not covered, because undecided: where ADR practice sits (overlap with Specification & contract methods);
# how the method reaches Product Teams; how teams learn of a changed method. See Open questions in
# capabilities/adr-method-and-templates.md.
Feature: ADR method and templates

  Scenario: An adopted method links each architecture decision to the business decision it implements
    Given the Reference architect has adopted the ADR method and templates
    When a team records an architecture decision with them
    Then the method asks that the decision be kept as an architecture decision record
    And that the record be linked to the business decision it implements

  Scenario: A drafted method is not offered until the Reference architect adopts it
    Given an AI agent has helped draft a revision of the ADR method and templates
    And the Reference architect has not adopted it
    When a team reads the ADR method
    Then the drafted revision is not part of it
    And the method adopted before still stands

  Scenario: A draft the Reference architect sets aside does not stand
    Given a drafted revision of the ADR method and templates
    When the Reference architect sets it aside
    Then the drafted revision is not offered
    And the method adopted before still stands

  Scenario: The method records and approves no team's architecture decisions
    Given a team has recorded an architecture decision with the ADR method
    When the team decides it
    Then the Technical Team has recorded, approved or rejected none of the team's decisions
    And nothing the method adds binds the team unless a standard approved in Standards says so
