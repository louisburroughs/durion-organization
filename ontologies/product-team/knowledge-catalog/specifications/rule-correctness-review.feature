# id: pt:catalog/specification/rule-correctness-review
# status: draft
# steward: TBD
# capability: pt:capability/rule-correctness-review
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, role edges);
#          ontologies/product-team/domain-models/domain-map.md (Decisions from review, the method for checking that a rule is right);
#          ontologies/product-team/domain-models/journey-map.md (Correcting a wrong catalog entry, stage 2;
#          Reviewing that approved rules are right in practice, outcome); pt:catalog/contract/catalog-error-correction (precondition 2)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog; pt:catalog/policy/domain-agents-propose-stewards-decide
# Not covered, because undecided: which Technical Team method applies at stage 2 of Correcting a wrong catalog entry;
# what selects a rule for review; where a confirmation is recorded; whether the evidence may hold personal data.
# See Open questions in capabilities/rule-correctness-review.md.
Feature: Rule correctness review

  Background:
    Given an approved rule of the product's catalog is under review
    And practitioner evidence and real cases are held to review it against
    And the Technical Team's method for checking that a rule is right is in use

  Scenario: A rule found right in practice is confirmed
    When the Catalog steward judges that the rule is right in practice
    Then the rule is confirmed
    And the approved catalog is unchanged

  Scenario: A rule found wrong in practice is passed to Catalog error correction
    When the Catalog steward judges that the rule is wrong in practice
    Then the rule is passed to Catalog error correction with the evidence that shows it is wrong
    And the review itself corrects nothing in the approved catalog

  Scenario: A rule that cannot be put right without remodeling is passed to remodeling
    When the Catalog steward judges that the rule cannot be put right without remodeling the domain
    Then the rule is passed to remodeling of the domain with the evidence
    And the review itself changes nothing in the domain model or the approved catalog

  Scenario: Consistency with the rest of the catalog is not enough to confirm a rule
    Given the rule is consistent with the rest of the catalog
    When the practitioner evidence and real cases have not been weighed against it
    Then the rule is not confirmed

  Scenario: AI compares the evidence and the Catalog steward judges
    Given AI has gathered the evidence and cases and compared them with the rule
    When the Catalog steward has not judged the rule
    Then no outcome stands
    And the evidence and the comparison are not treated as a rule of the product
