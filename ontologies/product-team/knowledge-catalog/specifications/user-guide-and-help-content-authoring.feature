# id: pt:catalog/specification/user-guide-and-help-content-authoring
# status: draft
# steward: TBD
# capability: pt:capability/user-guide-and-help-content-authoring
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review);
#          ontologies/product-team/domain-models/journey-map.md ("Launching a product or major release to market", stage 4;
#          "Keeping help content in step with the product", stages 3 and 5; "Preparing customers and support for a release",
#          stages 2 and 4);
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
# Not specified because undecided: who checks the accessibility of help content; how the readiness of content reaches
#          launch coordination and what "ready" means; how content reaches customers; whether it passes the disclosure
#          gate; where describing the product ends and publishing catalog content begins; what becomes of content
#          written from an entry later corrected. See Open questions in capabilities/user-guide-and-help-content-authoring.md.
Feature: User guide and help content authoring
  Writing and maintaining user guides and help content from the product's approved catalog.

  Scenario: Approved help content can be published and support is told
    Given a need for a guide or a piece of help content has been stated
    And a draft has been written from the published language
    When the Education content author checks and approves the content
    Then the content can be published for customers
    And Customer support is told what the content now says

  Scenario: Help content that is not approved is not published
    Given a draft guide or piece of help content has been written
    And the Education content author has not approved it
    When the content is asked for to be published
    Then the content is not published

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
    And help content for the release has been asked for
    When the team checks its readiness across sales, support and education
    Then the Education content author can state whether the help content for the release has been approved
