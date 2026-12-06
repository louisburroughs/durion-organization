# id: tech:catalog/specification/ontology-consistency-checking
# status: draft
# steward: TBD
# capability: tech:capability/ontology-consistency-checking
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Supporting a Product Team's technology transfer, stage 5),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; scope decision "Production operations";
#          Decisions from review "Where does the method for checking that an ontology rule is right, not only consistent, come from?"),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; Knowledge Engineering → Product Teams, open host service),
#          guidelines/product-ontology/06-quality.md (Consistency; "the Product Team runs it"), guidelines rules 3 and 5
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# "Consistency report", "finding" and "contradiction flag" are proposed names.
# Not covered, because undecided: what the quality criteria are; what "with its ontology intact" is measured against
# after a transfer; whether and how a team's results reach the Technical Team; the limits of unattended flagging; the
# node and edge types of a product graph. See Open questions in capabilities/ontology-consistency-checking.md.
Feature: Ontology consistency checking

  Scenario: A broken reference is found by rule and reported where it is
    Given a Product Team has completed its move to another technology
    And a catalog entry of the product's ontology refers to a knowledge graph node that does not exist
    When the Catalog steward runs the consistency checks on the product's ontology
    Then the consistency report names the broken reference as a finding, with the entry it is in
    And nothing in the product's ontology is changed by the check

  Scenario: A contradiction an AI agent flags is not a decision of meaning
    Given an AI agent has flagged two approved catalog entries as possibly contradicting each other
    When the Catalog steward reads the consistency report
    Then the contradiction is shown as a flag for the Catalog steward to judge
    And neither entry is changed or shown as wrong because of the flag

  Scenario: A consistency report approves, stops and requires nothing of the team
    Given the consistency report on a product's ontology holds findings
    When the Product Team reads it
    Then the Technical Team has approved, stopped or required nothing of the team because of it
    And what is corrected, and when, is decided in the team's own catalog change control

  Scenario: The consistency checks are tooling the Product Team runs itself
    Given the Ontology quality toolsmith has made a release of the consistency checks available to Product Teams
    When a Product Team checks its ontology
    Then the team runs the checks on its own ontology
    And the Technical Team runs nothing in production and holds no copy of the team's ontology

  Scenario: A consistent rule is not shown as a right rule
    Given the consistency report holds no finding and no flag for a rule in the product's catalog
    When the Catalog steward reads the report
    Then the rule is not shown as right
    And whether it is right is checked with the rule correctness review method in the team's catalog stewardship
