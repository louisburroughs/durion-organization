# id: mgmt:catalog/specification/provision-and-liability-accounting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/provision-and-liability-accounting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Disputes & claims),
#          ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or
#          transferred product; Closing the books for a period),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: when a provision is recognised and how it is measured; which obligations
# remain at a product's wind-down; how a claim, penalty or commitment reaches the books; an entry for a
# closed period; the release of a provision. See Open questions in
# capabilities/provision-and-liability-accounting.md.
Feature: Provision and liability accounting

  Scenario: A provision is recorded in the books once a role holder has approved it
    Given an obligation that may give rise to a provision has been made known to Accounting & financial reporting
    And a provision has been proposed for it
    When the Financial controller approves the proposed provision
    Then the provision is recorded in the books

  @proposed
  Scenario: A proposed provision that is not approved changes nothing in the books
    Given a provision has been proposed for an obligation
    And the Financial controller has not approved it
    When the books are read
    Then no provision is recorded for the obligation

  @proposed
  Scenario: A declined provision does not stand
    Given a provision has been proposed for an obligation
    When the Financial controller declines it
    Then the proposed provision does not stand
    And the books are unchanged

  Scenario: Recording a provision settles nothing and pays nobody
    Given a provision has been recorded for a claim against the company
    When the recording ends
    Then the claim is still handled in Disputes & claims
    And no payment has been made by the recording
