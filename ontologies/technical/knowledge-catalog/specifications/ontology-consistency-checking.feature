# id: tech:catalog/specification/ontology-consistency-checking
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-quality-toolsmith
# capability: tech:capability/ontology-consistency-checking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Supporting a Product Team's technology transfer, stage 5),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; scope decision "Production operations";
#          Decisions from review "Where does the method for checking that an ontology rule is right, not only consistent, come from?"),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; Knowledge Engineering → Product Teams, open host service),
#          guidelines/product-ontology/06-quality.md (Consistency; "the Product Team runs it"), guidelines rules 3 and 5
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1); tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 4, 9 and 12; Experimentation & Innovation 4 and 9); open-register/FINAL-SET.md (tech-053); open-register-2/FINAL-SET.md (tech2-010, tech2-041); open-register-3/FINAL-SET.md (P-83)
# "Consistency report", "finding" and "contradiction flag" are proposed names.
# Not covered, because undecided: what the quality criteria are; whether results reach Technology portability & migration methods; the limits of unattended
# flagging; the node and edge types of a product graph. See Open questions in capabilities/ontology-consistency-checking.md.
Feature: Ontology consistency checking

  Scenario: A broken reference is found by rule and reported where it is
    Given a Product Team has released its move to another technology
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

  Scenario: After a transfer the check runs with coverage once the transfer is released
    Given a Product Team is moving its product to another technology
    And the transfer has not yet been released
    When the check of the product ontology after the transfer is asked for
    Then the check waits for the transfer to be released
    And once it is released consistency is checked together with coverage measurement

  Scenario: Results reach the Technical Team only when the team shares them
    Given a Product Team has a consistency report on its own ontology
    When the team has not chosen to share it
    Then nothing of the report reaches the Technical Team
    And the team may share it on "ontology validation tooling" when it chooses
