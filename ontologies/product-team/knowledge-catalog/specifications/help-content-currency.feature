# id: pt:catalog/specification/help-content-currency
# status: accepted
# version: 1.0.0
# steward: pt:role/education-content-author
# capability: pt:capability/help-content-currency
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review);
#          ontologies/product-team/domain-models/journey-map.md ("Changing product behavior through the catalog first",
#          stage 8; "Keeping help content in step with the product", stages 1 and 2);
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge;
#          pt:catalog/policy/catalog-updated-before-behavior-changes
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
# Not specified because undecided: the legal accessibility standard; the disclosure gate; whether customers
#          who relied on wrong content are told. Publication (one source, help centre and in-product help) is specified
#          in user-guide-and-help-content-authoring.feature (steward survey, Shared Operations other 19). See Open questions in
#          capabilities/help-content-currency.md.
Feature: Help content currency
  Keeping guides, help content and training in step with the catalog and the product as they change.

  Scenario: A change of the published language finds the help content that lags it
    Given approved meaning has changed and the published language states the changed meaning
    When the guides, help content and training of Customer onboarding & education are checked against the change
    Then every piece of content that describes the changed meaning is identified as lagging
    And the Education content author can see which content lags and why

  Scenario: An approved update brings lagging content in step
    Given a piece of help content has been identified as lagging the published language
    And an update has been drafted from the published language
    When the Education content author checks and approves the update
    Then the content is in step with the published language
    And it is no longer recorded as lagging

  @proposed
  Scenario: An update that is not approved does not stand
    Given an update to lagging help content has been drafted
    When the Education content author declines the update, or has not approved it
    Then the update does not stand
    And the content stays as it was and is still recorded as lagging

  Scenario: Help content is not brought ahead of the catalog
    Given the product's behaviour is to change
    And the approved catalog does not yet describe the change
    When help content is to be brought in step with the change
    Then the content is not changed to describe the new behaviour
    And evidence, a proposal or a draft entry is not written into it as what the product does

  Scenario: A gap support reveals is taken up as a currency signal
    Given the Support specialist reports help content that is outdated or missing
    When the report is taken up in Customer onboarding & education
    Then the content the report concerns is checked against the published language
    And content found to lag is identified as lagging

  Scenario: Affected content is found here and rewritten in authoring
    Given the catalog has changed ahead of the product's behaviour
    When Help content currency has found the content the change affects
    Then User guide and help content authoring rewrites that content from the published language

  Scenario: A rewritten update is published at release
    Given affected content has been rewritten
    And the Education content author has approved the update in step with the catalog
    When the release reaches customers
    Then the update is published at the release and not before

  Scenario: On a rollback the content reverts
    Given an update to help content has been published at a release
    When the release is rolled back
    Then the content reverts to what it was before the release
    And the catalog reverts only if its meaning is withdrawn
