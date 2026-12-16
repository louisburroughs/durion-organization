# id: mgmt:catalog/specification/product-ontology-guideline-approval
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/product-ontology-guideline-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Standards), ontologies/management/knowledge-graph/graph.yaml
#          (description, mode reason; journey mgmt:journey/product-ontology-guideline-approval, trigger and outcome),
#          guidelines/product-ontology/README.md (Who decides; How to read the rules), CLAUDE.md (Product ontology guidelines),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1, Shared Operations 2)
# Not covered, because undecided: how the decision reaches a Decisions from review table; the route of a proposal
# into Standards; guidelines not proposed by the Technical Team; retiring a guideline; whether consistency checks must
# pass first. See Open questions in capabilities/product-ontology-guideline-approval.md.
Feature: Product-ontology guideline approval

  Scenario: Standards approves a guideline the Technical Team proposed
    Given the Technical Team has proposed a new or changed product-ontology guideline
    And the proposed guideline has been reviewed against the existing guidelines and recorded decisions
    And it has been checked against Business Support's security policies and Compliance's obligations
    When the Management Team approves it by consensus with the CTO's agreement
    Then the guideline is approved as a standard that every product ontology follows
    And Standards records the decision with its reasons
    And it passes to publication as an approved standard

  Scenario: Standards does not approve a proposed guideline
    Given the Technical Team has proposed a product-ontology guideline
    When the Management Team does not approve it
    Then the guideline stays Proposed
    And the reasons go back with it to the Technical Team

  Scenario: Without the CTO's agreement no guideline is approved
    Given the Management Team has reached consensus to approve a proposed guideline
    And the CTO has not agreed
    When the guideline is to be treated as approved
    Then it stays Proposed and binds no product ontology

  Scenario: No decision before the check against security policies and obligations
    Given a proposed guideline has not been checked against Business Support's security policies and Compliance's obligations
    When a decision on it is asked for
    Then nothing is decided

  Scenario: Product Teams are heard through the Technical Team's proposal
    Given a Product Team's ontology steward wants to comment on a proposed guideline
    When Standards reviews the proposal
    Then the comments are those the Technical Team's proposal records
    And Standards runs no consultation of its own

  @proposed
  Scenario: A review of a proposed guideline is not an approval
    Given a proposed product-ontology guideline has been reviewed against the existing guidelines and recorded decisions
    And the Management Team has not decided on it
    When the review findings are ready
    Then the findings go to the Standards steward for the Management Team
    And the guideline is not approved and binds no product ontology

  Scenario: An approved guideline is marked Established only once the decision is recorded
    Given Standards has approved a product-ontology guideline
    And the decision is not yet recorded in a Decisions from review table
    When the guideline is to be marked Established
    Then it stays Proposed until the decision is recorded
