# id: tech:catalog/specification/reverse-engineer-existing-product
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/reverse-engineer-existing-product
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Decisions from review on a method for an existing product),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 5, 7, 8, 12, 13),
#          guidelines rules 2, 5, 6 and 10 (Established) and 11 (Proposed); guide 8, steps 3 and 16,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-69, tech3-052),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-05)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 and 2)
# decisions: Product Ontology 17; Q-126, second confirmation cycle, 10 December 2026 (Product Ontology 17's terms
#            cover decision records and business-rule documents too); P-69 A, third open register, 10 December 2026
#            (policy content, draft; evidence still needed); C-05, fourth open register, 11 December 2026
#            (personal data masked before use; a rule of Business Support's privacy policy; method not named);
#            fifth open register, 11 December 2026 (bss5-041, pt5-059, X16: the Product Team masks in its hand-over
#            and states it; pt5-060 A: each draft states that it was drawn from masked artifacts)
# "Ontology draft" and "method revision" are proposed names.
# Not covered, because undecided: where a recovered rule's decision is drafted. See Open questions in
# capabilities/reverse-engineer-existing-product.md.
Feature: Reverse engineer existing product

  Scenario: Drafts from an existing product are proposals for the team to review
    Given a Product Team is building the ontology of the product it already runs
    And the team has run the approved reverse engineering tooling on the product's code, decision records, stories and business-rule documents
    When the Domain modeler reviews the ontology drafts the tooling produced
    Then the drafts the Domain modeler accepts enter the team's working drafts with status draft
    And none of them is approved meaning until the team has agreed it and its steward has approved it

  @proposed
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

  @proposed
  Scenario: A drafted method revision is not used until it is approved
    Given an AI agent has drafted a revision of the reverse engineering method
    And the Ontology methodologist has not approved it
    When a Product Team runs the tooling
    Then the team runs the last approved version of the method and tooling

  Scenario: At the team's request, the Technical Team drafts from code and stories
    Given a Product Team has asked the Technical Team to draft from its running product's code and stories
    When the Technical Team produces the drafts
    Then each draft is labelled as a proposal for the team to review
    And screen and endpoint stories are recorded as evidence
    And every conflict between a story and the code is listed as a gap for the steward

  Scenario: Without a request, the Technical Team reads no product's artifacts
    Given a Product Team has not asked the Technical Team to draft from its product
    When the Technical Team is asked to read the product's code and stories
    Then nothing of the product's artifacts is read by the Technical Team

  Scenario: At the team's request, the Technical Team drafts from decision records and business-rule documents
    Given a Product Team has asked the Technical Team to draft from its running product's decision records and business-rule documents
    When the Technical Team produces the drafts
    Then each draft is labelled as a proposal for the team to review
    And the documents are recorded as evidence
    And every conflict between a document and the code is listed as a gap for the steward

  Scenario: Drafts carry structure and wording, never values from the artifacts
    Given a Product Team runs the approved tooling on its product's artifacts inside the team's own environment
    And the personal data in the artifacts has been masked
    And one artifact still holds what looks like personal data
    When the tooling produces the drafts
    Then the drafts hold structure and wording only, and no value from the artifact is copied into them
    And the suspected personal data is listed to the team as "found, not copied"

  Scenario: The tooling reads no artifact outside the Product Team's environment
    Given a Product Team's artifacts are to be read
    And the personal data in them has been masked
    When the tooling is asked to read them outside the team's own environment, or to copy a value from them into a draft
    Then nothing is read or copied

  Scenario: Artifacts are used only once their personal data is masked
    Given a Product Team names artifacts for drafting
    And the personal data in them is not recorded as masked
    When the tooling is asked to draft from them
    Then nothing is drafted from them
    And the team is told to mask the personal data under Business Support's privacy policy first

  Scenario: Each draft states that it was drawn from masked artifacts
    Given a Product Team has handed over artifacts with a masking statement that says the personal data was masked
    When the tooling produces a labelled draft proposal from them
    Then the draft states "Drawn from artifacts recorded as masked (masking record <id>); no value copied; items that still looked like personal data are listed as found, not copied."
    And the masking record id is the one in the masking statement
