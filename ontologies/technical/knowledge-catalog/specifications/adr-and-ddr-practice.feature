# id: tech:catalog/specification/adr-and-ddr-practice
# status: accepted
# version: 1.0.0
# steward: tech:role/specification-practice-coach
# capability: tech:capability/adr-and-ddr-practice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; row "specification & contract templates"),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 13),
#          guidelines/product-ontology/03-knowledge-authority.md (Decision records; Decisions while modelling),
#          guidelines/product-ontology/README.md (rules 10 and 12; Status)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057, tech-058)
# Not covered, because undecided:
# which of a product's decisions go into which record; how teams learn of a changed practice; whether a DDR
# names a role or a person. See Open questions in capabilities/adr-and-ddr-practice.md.
Feature: ADR and DDR practice

  Scenario: An approved practice keeps architecture decisions and domain decisions apart
    Given the Specification practice coach has approved the decision record practice
    When a Product Team records the decisions found in its existing product
    Then the practice asks that an architecture decision be kept as an ADR linked to the business decision it implements
    And it asks that a material behavioral choice be recorded as a DDR with its context, options, choice, reasons and approving steward

  Scenario: The practice never presents a DDR as required
    Given DDR adoption is favored but not yet ratified
    When a Product Team reads the decision record practice
    Then DDRs are offered as favored practice
    And nothing in the practice requires the team to record DDRs

  @proposed
  Scenario: A drafted practice is not offered until the coach approves it
    Given an AI agent has drafted a revision of the decision record practice
    And the Specification practice coach has not approved it
    When a Catalog steward reads the practice
    Then the drafted revision is not part of it
    And the practice approved before still stands

  Scenario: The practice records and approves no team's decisions
    Given a Product Team has recorded a decision under the practice
    When the team's steward approves it
    Then the Technical Team has recorded, approved or rejected none of the team's decisions

  Scenario: ADR practice is Architecture decision practice's; the DDR practice links to it
    Given the ADR method and templates are kept in Architecture decision practice (ADRs)
    When the decision record practice is revised in Specification & contract methods
    Then only the DDR practice and its link to ADR practice are revised there
    And no ADR method or template is drafted or offered from Specification & contract methods
