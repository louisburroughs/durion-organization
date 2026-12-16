# id: tech:catalog/specification/ontology-rule-correction-method
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/ontology-rule-correction-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Correcting a wrong catalog entry, stages 2, 3 and 5),
#          ontologies/technical/domain-models/journey-map.md (Learning from a rule found wrong, stage 2 gap),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; purpose; Decisions from review),
#          guidelines guide 3 (Change control, Established), guide 8 step 21, pt:catalog/contract/catalog-version-history
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3); pt:catalog/policy/catalog-updated-before-behavior-changes; pt:catalog/policy/domain-agents-propose-stewards-decide
# decisions: ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 20); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12); survey-knock-on/conflicts/OUTCOME.md (conflict 18); open-register/FINAL-SET.md (pt-007); open-register-3/FINAL-SET.md (tech3-036)
# Not covered, because undecided: whether customers given a wrong
# answer are told; how a shared case reaches the Technical Team. How a team learns of a revised method is settled
# (Q-126, second confirmation cycle, 10 December 2026; row and event from tech3-036).
# See Open questions in capabilities/ontology-rule-correction-method.md.
Feature: Ontology rule correction method

  Scenario: An approved correction method is available to Product Teams
    Given an AI agent has drafted a method revision saying how to correct an accepted entry found wrong and trace what was built on it
    When the Ontology methodologist approves the revision
    Then the revised method is available to Product Teams
    And no team is required to follow it

  @proposed
  Scenario: A drafted revision is not offered until it is approved
    Given an AI agent has drafted a method revision
    And the Ontology methodologist has not approved it
    When a Catalog steward asks for the current correction method
    Then the Catalog steward is given the last approved method version
    And the drafted revision is not shown as the method

  @proposed
  Scenario: The method has a wrong entry corrected by a new version and its impact traced
    Given a Catalog steward has an approved catalog entry that the team has confirmed wrong against evidence
    When the Catalog steward applies the approved correction method
    Then the method has the team correct the entry by a new version and keep the wrong version in the catalog history
    And it has the team trace through its knowledge graph what was built on the entry before specifications, contracts, code and tool metadata follow

  Scenario: The method corrects nothing in a team's catalog
    Given a Product Team has taken up the correction method for an entry found wrong
    When the team confirms, approves and records the correction in its own catalog stewardship
    Then the Technical Team has confirmed, approved, written or changed nothing in the team's ontology

  Scenario: A team's case reaches the method only by the team's choice
    Given a Catalog steward has corrected an entry that the method did not help catch
    And the team has not chosen to share the case
    When the methods are next revised
    Then nothing of the case has reached the Technical Team
    And no method revision is drafted from it
