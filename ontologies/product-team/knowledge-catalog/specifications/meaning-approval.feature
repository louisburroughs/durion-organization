# id: pt:catalog/specification/meaning-approval
# status: draft
# steward: TBD
# capability: pt:capability/meaning-approval
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 16;
#          Approving a new term or rule into the catalog, stage 4); guidelines/product-ontology/03-knowledge-authority.md
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided: who approves (the Catalog steward alone or the team by consensus); whether the
# team's agreement of the model is a condition of approval. No scenario names the approver.
# See Open questions in capabilities/meaning-approval.md.
Feature: Meaning approval

  Scenario: A proposed entry becomes authoritative only when it is approved
    Given a term, policy, invariant, state model or specification has been proposed
    When it has not been approved
    Then it is not part of the approved catalog
    And no member and no AI agent acts on it as a rule of the product

  Scenario: AI supports the approval but does not give it
    Given a proposed entry is put for approval
    When AI has prepared the consistency checks and a summary of the evidence
    Then the approval is given by a person
    And AI gives no approval of meaning

  Scenario: An external constraint or invariant without a cited source is not approved
    Given a proposed external constraint or invariant
    And it cites no source the product's RAG holds
    When it is put for approval
    Then it is not approved

  Scenario: An external constraint records where it applies
    Given a proposed external constraint cites its source
    And it does not record the jurisdiction it applies in
    When it is put for approval
    Then it is not approved

  Scenario: A declined entry leaves the approved catalog unchanged
    Given a proposed entry is put for approval
    When it is declined
    Then it is not part of the approved catalog
    And the meaning approved before it is unchanged
