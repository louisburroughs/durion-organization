# id: pt:catalog/specification/meaning-approval
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/meaning-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 16;
#          Approving a new term or rule into the catalog, stage 4); guidelines/product-ontology/03-knowledge-authority.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog, pt:catalog/invariant/consensus-not-voting
# Decided 7 December 2026 (Product Ontology 1): decision rights are agreed once by consensus in Ontology bundle
# setup; the first model needs team consensus; ordinary entries are approved under those rights. No scenario names a
# role, since the rights are the team's. See Open questions in capabilities/meaning-approval.md.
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

  Scenario: The first model is approved only by the team's consensus
    Given the product's first model is put for approval as first meaning
    When the team has not reached consensus on it
    Then it is not approved
    And no vote or single member approves it in the team's place

  Scenario: An ordinary entry is approved under the team's agreed decision rights
    Given the team has agreed its decision rights by consensus in Ontology bundle setup
    And a proposed entry is an ordinary entry under those rights
    When it is approved as those rights provide
    Then it is part of the approved catalog
    And no separate consensus of the team is needed for it

  Scenario: No ordinary entry is approved before the team has agreed its decision rights
    Given the team has not agreed its decision rights
    When an ordinary entry is put for approval
    Then it is not approved
