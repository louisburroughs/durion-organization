# id: pt:catalog/specification/rule-classification-and-state-modeling
# status: draft
# steward: TBD
# capability: pt:capability/rule-classification-and-state-modeling
# rules: pt:catalog/policy/rules-classified-by-kind; pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/existing-product-ontology-build, stages 13 and 14);
#          guidelines/product-ontology/03-knowledge-authority.md ("Four kinds of rule", Established);
#          guidelines/product-ontology/08-how-to-build.md (step 16); mgmt:rag/organizational-operating-model
# Not specified because undecided: whether the decision behind each business rule goes to Model decision record; who
#          approves the drafts (the Catalog steward alone or the team by consensus); what follows when the documents and
#          the code state a rule differently; where technical choices are recorded; how a rule that depends on the US
#          state or the country involved is drafted.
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
