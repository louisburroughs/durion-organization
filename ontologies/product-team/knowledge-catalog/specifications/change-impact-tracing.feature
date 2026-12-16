# id: pt:catalog/specification/change-impact-tracing
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/change-impact-tracing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting. Also rests on the product ontology guidelines, rules 2, 3 and 5,
#        and guide 3, Change control (Established), which are not catalog entries.
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description, mode reason and
#          role edges); ontologies/product-team/domain-models/domain-map.md (Catalog stewardship & change control);
#          ontologies/product-team/domain-models/context-map.md ("rules to enforce"; "team decisions");
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/external-change-into-roadmap, stages 2 and 3);
#          guidelines/product-ontology/03-knowledge-authority.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14; Product Evolution 3
#          and 16)
# Decided 7 December 2026 (Product Ontology 14): Help content currency finds the help content a change affects; the
#          rewritten content is approved in step with the catalog and published at release. (Product Evolution 3):
#          Product engineering assesses an imposed change. (Product Evolution 16): a proposed change of meaning may be
#          traced to inform approval; its version is recorded at approval and it is in force from release.
# Not specified because undecided: what follows a review that finds a missed link; what the report says of a part
#          that cannot be read.
Feature: Change impact tracing
  Tracing what a change of meaning affects across contracts, code, help content and positioning.

  Scenario: A change of meaning is traced to what it affects
    Given the approved meaning of an entry has changed in the catalog
    When the change is traced through the knowledge graph and its text references
    Then an impact report names the contracts, code, help content and positioning the change reaches
    And the report is available to the Contract and tool curator, the Education content author and the Product marketer

  Scenario: Tracing changes nothing it finds
    Given an impact report names a contract and help content the change reaches
    When the report is issued
    Then neither the contract nor the help content has been changed by the tracing
    And each is updated where it is held, after the tracing

  Scenario: The impact report is reviewed after it is issued
    Given an impact report has been issued without a decision on each link
    When the Catalog steward reviews it
    Then the review covers the links the report found and the links it missed
    And the report was available before the review

  Scenario: The impact report decides no roadmap order
    Given an impact report names parts of the product a change reaches
    When the team re-prioritizes its roadmap
    Then the report is one of the inputs to the team's decision
    And the order of the roadmap is set only by the team's consensus

  Scenario: Help content currency finds the help content a change affects
    Given the approved meaning of an entry has changed in the catalog
    When the change is traced
    Then the changed entries go to Help content currency, which finds the help content they affect
    And the rewritten help content is approved in step with the catalog and published at release

  # Basis: steward survey, Product Evolution 16
  Scenario: A proposed change of meaning may be traced to inform its approval
    Given a change of meaning has been proposed and not yet approved
    When the change is traced to inform its approval
    Then an impact report is available to the Catalog steward for the approval
    And the report approves nothing
    And the change's version is recorded only at approval and is in force only from release

  # Basis: steward survey, Product Evolution 3
  Scenario: An imposed change is assessed in Product engineering, not traced here
    Given a mandatory cross-team change, a retired standard or an ending AI model changes no meaning in the catalog
    When it is put forward for tracing
    Then nothing is traced
    And the imposed change is assessed in Product engineering, whose report is the input to Roadmap prioritization
