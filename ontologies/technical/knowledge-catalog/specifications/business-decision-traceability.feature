# id: tech:catalog/specification/business-decision-traceability
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/business-decision-traceability
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode, mode reason, roles),
#          ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); scope decision
#          "Architecture & platform services"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/journey-map.md (Recording an architecture decision, stage 3),
#          guidelines/product-ontology/03-knowledge-authority.md (Decision records), guidelines/product-ontology/README.md (rule 10),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 1, 2 and 3),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-46, R-49),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (by analogy),
#        tech:catalog/policy/engineering-principles-ai (EP-AI-10)
# Not covered, because undecided: the size of the sampled review; what follows a review that finds a link wrong.
# See Open questions in capabilities/business-decision-traceability.md.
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

  Scenario: A link may point to any recorded decision with a stable id
    Given an architecture decision record of the Technical Team names a business decision
    And that business decision is a domain map's Decisions from review row, a team decision record or a DDR
    And its record has a stable id
    When the architecture decision is linked
    Then the link resolves to that record by its id

  Scenario: A business decision with no stable id cannot be linked to
    Given an architecture decision record names a business decision only in free text, with no stable id
    When the link is checked
    Then no link to that business decision is kept
    And the architecture decision is reported as not linked

  Scenario: A DDR is not required for a link
    Given the business decision an architecture decision implements is recorded in a Decisions from review row
    And no DDR exists for it
    When the architecture decision is linked
    Then the link is made to the Decisions from review row
    And the absence of a DDR is not reported as a fault

  Scenario: An architecture decision that implements no business decision is marked, not returned
    Given an architecture decision of the Technical Team implements no recorded business decision
    When it reaches linking
    Then it stays recorded, marked "no business decision" with a reason
    And it is not returned to the recording team
    And it may still go to standards marked as unlinked

  # The Board, R-49 (third open register, 10 December 2026).
  Scenario: The Reference architect writes the "no business decision" reason
    Given an architecture decision of the Technical Team implements no recorded business decision
    And the recording team has told the Reference architect why
    When the decision is marked "no business decision"
    Then the reason is the one the Reference architect wrote from what the team told it
    And no AI agent writes the reason

  Scenario: A Product Team's architecture decision is not linked here
    Given an architecture decision recorded by a Product Team for its own product
    When it is put forward for linking in Architecture decision practice (ADRs)
    Then no link is made by this capability
    And the Product Team links its own decision to the business decision it implements

  @proposed
  Scenario: Links are made without waiting for a person and a sample is reviewed afterwards
    Given an AI agent has linked architecture decisions with no person present
    When the Reference architect next reviews the links made since the last review
    Then a sample of those links is in the review
    And no link waited for the review before it was made
