# id: mgmt:catalog/specification/product-ontology-guideline-approval
# status: draft
# steward: TBD
# capability: mgmt:capability/product-ontology-guideline-approval
# sources: ontologies/management/domain-models/domain-map.md (Standards), ontologies/management/knowledge-graph/graph.yaml
#          (description, mode reason; journey mgmt:journey/product-ontology-guideline-approval, trigger and outcome),
#          guidelines/product-ontology/README.md (Who decides; How to read the rules), CLAUDE.md (Product ontology guidelines)
# Not covered, because undecided: how Product Teams' ontology stewards are heard before approval; how the decision
# reaches a Decisions from review table; the route of a proposal into Standards; guidelines not proposed by the
# Technical Team; retiring a guideline. See Open questions in capabilities/product-ontology-guideline-approval.md.
Feature: Product-ontology guideline approval

  Scenario: Standards approves a guideline the Technical Team proposed
    Given the Technical Team has proposed a new or changed product-ontology guideline
    And the proposed guideline has been reviewed against the existing guidelines and recorded decisions
    When the Standards steward approves it
    Then the guideline is approved as a standard that every product ontology follows
    And it passes to publication as an approved standard

  Scenario: Standards does not approve a proposed guideline
    Given the Technical Team has proposed a product-ontology guideline
    When the Standards steward does not approve it
    Then the guideline stays Proposed
    And the reasons go back with it to the Technical Team

  Scenario: A review of a proposed guideline is not an approval
    Given a proposed product-ontology guideline has been reviewed against the existing guidelines and recorded decisions
    And the Standards steward has not decided on it
    When the review findings are ready
    Then the findings go to the Standards steward
    And the guideline is not approved and binds no product ontology

  Scenario: An approved guideline is marked Established only once the decision is recorded
    Given Standards has approved a product-ontology guideline
    And the decision is not yet recorded in a Decisions from review table
    When the guideline is to be marked Established
    Then it stays Proposed until the decision is recorded
