# id: tech:catalog/specification/business-decision-traceability
# status: draft
# steward: TBD
# capability: tech:capability/business-decision-traceability
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode, mode reason, roles),
#          ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); scope decision
#          "Architecture & platform services"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/journey-map.md (Recording an architecture decision, stage 3),
#          guidelines/product-ontology/03-knowledge-authority.md (Decision records), guidelines/product-ontology/README.md (rule 10)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (by analogy)
# Not covered, because undecided: whether a Product Team's architecture decisions are linked here; what counts as the
# record of a business decision; what follows for an architecture decision that implements no business decision; the
# size of the sampled review; what follows a review that finds a link wrong. See Open questions in
# capabilities/business-decision-traceability.md.
Feature: Business decision traceability

  Scenario: A recorded architecture decision is linked to the business decision it implements
    Given an architecture decision record is held in Architecture decision practice (ADRs)
    And the business decision it implements is recorded
    When the architecture decision is linked
    Then the architecture decision record carries a link that resolves to that business decision
    And the Reference architect can follow the link from one record to the other

  Scenario: A link changes neither decision and binds no team
    Given an architecture decision has been linked to a business decision
    Then neither the architecture decision nor the business decision is changed, approved or rejected
    And no team is bound by the link

  Scenario: A link to a business decision that cannot be found is not kept
    Given an architecture decision record names a business decision that cannot be found
    When the link is checked
    Then no link to that business decision is kept
    And the architecture decision is reported as not linked

  Scenario: Links are made without waiting for a person and a sample is reviewed afterwards
    Given an AI agent has linked architecture decisions with no person present
    When the Reference architect next reviews the links made since the last review
    Then a sample of those links is in the review
    And no link waited for the review before it was made
