# id: tech:catalog/specification/rule-correctness-review-method
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-quality-toolsmith
# capability: tech:capability/rule-correctness-review-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md and ontologies/product-team/domain-models/domain-map.md
#          (Decisions from review, the method for checking that a rule is right; purpose, "Demonstrate, don't police"),
#          ontologies/product-team/domain-models/journey-map.md (Reviewing that approved rules are right in practice, stage 3, outcome),
#          ontologies/technical/domain-models/journey-map.md (Learning from a rule found wrong, stage 2 gap),
#          pt:catalog/contract/rule-correctness-review (guarantees 2 and 3),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 20)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3);
#        pt:catalog/policy/domain-agents-propose-stewards-decide (point 2);
#        pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided:
# how a team learns of a new version;
# how a shared case reaches the Technical Team.
# See Open questions in capabilities/rule-correctness-review-method.md.
Feature: Rule correctness review method

  Scenario: A set method is available to Product Teams
    Given AI has helped draft a version of the method for checking that a rule is right
    When the Ontology quality toolsmith sets the version as the method
    Then the method is available to Product Teams
    And no team is required to follow it

  @proposed
  Scenario: A draft is not offered as the method
    Given a drafted version of the method has not been set by the Ontology quality toolsmith
    When a Catalog steward asks for the method for checking that a rule is right
    Then the Catalog steward is given the last set version of the method
    And the draft is not shown as the method

  Scenario: The method does not let a rule pass on consistency alone
    Given a Catalog steward applies the method to an approved rule that is consistent with the rest of the catalog
    When the practitioner evidence and real cases have not been weighed against the rule
    Then the method gives no outcome for the rule

  Scenario: The method leaves the judgement with the team
    Given a Product Team has taken up the method for an approved rule under review
    When AI has gathered and compared the evidence and cases
    Then the method has the Catalog steward judge whether the rule is right
    And the Technical Team has judged, confirmed, corrected or changed nothing in the team's ontology

  Scenario: A team's case reaches the method only by the team's choice
    Given a Catalog steward has found an approved rule wrong that the method did not help catch
    And the team has not chosen to share the case
    When the method is next revised
    Then nothing of the case has reached the Technical Team
    And no revision is drafted from it

  Scenario: A team may review a rule without the method
    Given a Product Team has decided to review an approved rule
    And the team does not take up the method for checking that a rule is right
    When the team reviews the rule
    Then the review goes ahead without the method
    And the team records that it reviewed without the method

  Scenario: The method is used at confirmation when a team corrects a catalog error
    Given a Product Team has a catalog entry reported as wrong
    When the team confirms whether the rule is wrong
    Then the method for checking that a rule is right is the method used to confirm it
    And the ontology rule correction method is used afterwards for the correction and tracing
    And the Product Team stays accountable for its catalog
