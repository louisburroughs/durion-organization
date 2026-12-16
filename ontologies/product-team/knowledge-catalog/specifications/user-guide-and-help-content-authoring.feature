# id: pt:catalog/specification/user-guide-and-help-content-authoring
# status: accepted
# version: 1.0.0
# steward: pt:role/education-content-author
# capability: pt:capability/user-guide-and-help-content-authoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review);
#          ontologies/product-team/domain-models/journey-map.md ("Launching a product or major release to market", stage 4;
#          "Keeping help content in step with the product", stages 3 and 5; "Preparing customers and support for a release",
#          stages 2 and 4);
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10 and 11; Go-to-Market 10 and 11; Product Ontology 14);
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19);
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51; pt3-046 code 71)
# Not specified because undecided: which accessibility standard binds in law; what "ready" means for help content
#          beyond "help content published" (open register 3, P-51);
#          whether it passes the disclosure gate; where describing the product ends and publishing catalog content
#          begins; what becomes of content written from an entry later corrected.
#          See Open questions in capabilities/user-guide-and-help-content-authoring.md.
Feature: User guide and help content authoring
  Writing and maintaining user guides and help content from the product's approved catalog.

  Scenario: Approved help content can be published and support is told
    Given a need for a guide or a piece of help content has been stated
    And a draft has been written from the published language
    When the Education content author checks and approves the content
    Then the content can be published for customers
    And Customer support is told what the content now says

  @proposed
  Scenario: Help content that is not approved is not published
    Given a draft guide or piece of help content has been written
    And the Education content author has not approved it
    When the content is asked for to be published
    Then the content is not published

  @proposed
  Scenario: Declined help content does not stand
    Given a draft guide or piece of help content has been written
    When the Education content author declines the content at the check
    Then the draft does not stand
    And any content approved earlier for the same need stays as it was

  Scenario: Help content describes the product only in the published language
    Given the approved catalog is available to Customer onboarding & education as the published language
    When a guide or a piece of help content describes what the product does
    Then it uses only meaning from the approved catalog
    And evidence, a proposal or a draft entry is not described as what the product does

  Scenario: The state of the help content for a release is known at the launch readiness check
    Given a new product or major release is to be launched
    And help content for the release has been asked for through release education readiness
    When the team checks its readiness across sales, support and education
    Then the Education content author confirms explicitly whether the help content for the release has been approved
    And the launch's readiness check takes that state from the result of release education readiness, not from this capability directly

  Scenario: Approved help content is published from one source to the help centre and in-product help
    Given a guide or piece of help content has been approved
    When it is published
    Then it is published from one source both to the support desk's help centre and as in-product help
    And the team may publish it to further channels it has chosen for its product

  Scenario: Help content is checked for accessibility when it is approved
    Given a draft guide or piece of help content is at the Education content author's check
    When the content is checked for approval
    Then its accessibility is checked, using Product design & UX's Accessibility design and the Technical Team's accessibility practice guidance
    And content that fails the accessibility check is not approved

  Scenario: Content found lagging is rewritten here and published at release
    Given Help content currency has found help content affected by a catalog change ahead of the product's behaviour
    When the Education content author rewrites it and approves the rewrite in step with the catalog
    Then the rewritten content is published at release and not before
    And on a rollback of the release the content reverts
