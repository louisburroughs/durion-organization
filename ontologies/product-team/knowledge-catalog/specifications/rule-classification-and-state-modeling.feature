# id: pt:catalog/specification/rule-classification-and-state-modeling
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/rule-classification-and-state-modeling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/rules-classified-by-kind; pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog; pt:catalog/policy/catalog-updated-before-behavior-changes; tech:catalog/policy/engineering-principles-domain-modelling (EP-DOM-06, EP-DOM-08, EP-DOM-09, EP-DOM-10, EP-DOM-13, EP-DOM-14)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/existing-product-ontology-build, stages 13 and 14);
#          guidelines/product-ontology/03-knowledge-authority.md ("Four kinds of rule", Established);
#          guidelines/product-ontology/08-how-to-build.md (step 16); mgmt:rag/organizational-operating-model;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1 and 3)
# Decided 7 December 2026: the drafts' meaning is approved under the team's decision rights, the first model by team
#          consensus (Product Ontology 1); each rule's decision is a Domain Decision Record in Model decision record, and
#          technical choices go to Product engineering's ADR set, linked both ways (Product Ontology 3).
# Decided 10 December 2026 (second confirmation cycle, Q-057): a technical choice set apart passes to Model decision
#          record and reaches Product engineering on the existing Domain Decision Record and ADR row; no scenario changes.
# Decided 10 December 2026 (third open register, pt3-043.6 and pt3-045): conflicting versions of a rule are listed as
#          gaps and none is chosen on an assumption; a rule that depends on the US state or the country is one rule with
#          a variant per jurisdiction, no state assumed.
Feature: Rule classification and state modeling
  Classifying each rule found by its kind, separating business meaning from technical choice, and drafting the
  product's policies, invariants and state models for approval.

  Scenario: A rule found is classified by its kind and drafted for approval
    Given a rule has been found in the product's existing knowledge
    When it is classified as an application policy and drafted
    And the Catalog steward accepts the draft
    Then the draft policy goes forward for approval of meaning
    And it is not a rule of the product until its meaning is approved

  Scenario: An external constraint without a cited source is not drafted as one
    Given a rule found is classified as an external constraint
    And no source the team holds supports it
    When the drafts are prepared
    Then the rule is not drafted as an external constraint
    And it is listed as needing evidence

  Scenario: An external constraint names the jurisdiction it applies in
    Given a rule found is classified as an external constraint
    And a source the team holds supports it
    When it is drafted
    Then the draft names the jurisdiction the constraint applies in
    And the draft does not present it as applying in every jurisdiction

  Scenario: A technical choice is kept apart from business meaning
    Given a rule found states how the software is built rather than what the business means
    When the rules are classified
    Then it is not drafted as a policy or an invariant
    And it is set apart as a technical choice for an architecture decision, linked to the business decision it implements

  Scenario: A state model is drafted for an important lifecycle
    Given the domain model shows an important lifecycle of the product
    When its state model is drafted and the Catalog steward accepts the draft
    Then the draft state model names the states, the allowed transitions, their guards and what triggers each transition
    And it describes the business meaning, not how the software stores the state

  Scenario: A rule's decision is recorded as a Domain Decision Record
    Given a business rule has been classified and drafted
    When the decision behind it is recorded
    Then it is recorded in Model decision record as a Domain Decision Record
    And a technical choice the rule was set apart from is recorded in Product engineering's ADR set, linked both ways

  # Basis: third open register, pt3-043.6 and pt3-045 (FINAL-SET.md, 10 December 2026); steward survey, Product Ontology 17
  Scenario: Conflicting versions of a rule are listed as gaps
    Given the product's documents, code or stories state the same rule differently
    When the rule is drafted
    Then each version is listed as a gap on the draft rule
    And no version is chosen on an assumption
    And the conflict goes to the steward only where its answer changes a journey's stages, a capability's owner or a specification's outcome

  # Basis: third open register, pt3-045 (FINAL-SET.md, 10 December 2026)
  Scenario: A rule that depends on where it applies is drafted with a variant per jurisdiction
    Given a rule found depends on the US state or the country involved
    When it is drafted
    Then it is drafted as one rule with a variant per jurisdiction
    And each variant names its jurisdiction, US federal or state first, then Canada
    And no US state is assumed
    And a state not yet known is listed as an open question on the rule
