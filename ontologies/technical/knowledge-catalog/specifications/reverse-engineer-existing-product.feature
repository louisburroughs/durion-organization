# id: tech:catalog/specification/reverse-engineer-existing-product
# status: draft
# steward: TBD
# capability: tech:capability/reverse-engineer-existing-product
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Decisions from review on a method for an existing product),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 5, 7, 8, 12, 13),
#          guidelines rules 2, 5, 6 and 10 (Established) and 11 (Proposed); guide 8, steps 3 and 16
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 and 2)
# "Ontology draft" and "method revision" are proposed names.
# Not covered, because undecided: whether the Technical Team reads a product's artifacts itself; how personal data in
# the artifacts is kept out of drafts; where a recovered rule's decision is drafted. See Open questions in
# capabilities/reverse-engineer-existing-product.md.
Feature: Reverse engineer existing product

  Scenario: Drafts from an existing product are proposals for the team to review
    Given a Product Team is building the ontology of the product it already runs
    And the team has run the approved reverse engineering tooling on the product's code, decision records, stories and business-rule documents
    When the Domain modeler reviews the ontology drafts the tooling produced
    Then the drafts the Domain modeler accepts enter the team's working drafts with status draft
    And none of them is approved meaning until the team has agreed it and its steward has approved it

  Scenario: Each draft names the artifact it was recovered from
    Given the tooling has produced a draft rule from a business-rule document
    When the Catalog steward reads the draft
    Then the draft names the document it was recovered from
    And the rule is shown as a proposal, not as a rule the product must keep because it runs it today

  Scenario: A declined draft does not enter the team's drafts
    Given the tooling has produced a draft capability from a group of stories
    When the Domain modeler declines it
    Then the draft does not enter the team's working drafts
    And nothing in the product's ontology or code has been changed by the tooling

  Scenario: A technical choice found in the artifacts stays an architecture decision
    Given the tooling finds an architecture decision record among the product's artifacts
    When it drafts from the record
    Then the technical choice is drafted as a link to its ADR, not as a catalog rule
    And any business decision the ADR implements is drafted separately for the team to review

  Scenario: A drafted method revision is not used until it is approved
    Given an AI agent has drafted a revision of the reverse engineering method
    And the Ontology methodologist has not approved it
    When a Product Team runs the tooling
    Then the team runs the last approved version of the method and tooling
