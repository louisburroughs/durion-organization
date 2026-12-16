# id: mgmt:catalog/specification/company-benchmarking
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/company-benchmarking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Strategy; Decisions from review,
#          benchmarking sits with Strategy), ontologies/management/knowledge-graph/graph.yaml
#          (description, mode reason and edges of the capability; candidates)
# rules: none in a catalog.
# Not covered, because undecided: which companies and measures are compared; where outside
# information comes from; whether an investment
# case needs a current comparison; a comparison later found to rest on wrong information.
# See Open questions in capabilities/company-benchmarking.md.
Feature: Company benchmarking

  Scenario: An approved comparison is available to strategy
    Given a comparison of the corporation's performance and practices with other companies has been compiled
    When the Management Team approves the comparison by consensus
    Then the approved comparison is available to strategy work in Strategy

  Scenario: A comparison that is not approved is not relied on
    Given a comparison has been compiled
    And the Management Team has not approved it by consensus
    When strategy work asks for the comparison
    Then the compiled comparison is not given as the approved comparison

  Scenario: Comparisons about the products reach Product portfolio management
    Given an approved comparison concerns the products and Product Teams
    When the product portfolio is reviewed
    Then the comparison is available to Product portfolio management

  @proposed
  Scenario: The comparison decides nothing
    Given an approved comparison is available
    When it is used in strategy work or in the portfolio review
    Then it sets no corporate theme or goal
    And it changes no investment case and no funding envelope
