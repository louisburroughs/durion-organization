# id: pt:catalog/specification/shipped-component-inventory
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/shipped-component-inventory
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6); ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; pt:catalog/policy/team-records-the-components-its-product-ships; tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Roles are from the Product Team graph (accepted, approval round 4a). No times or thresholds are stated because none is recorded.
# Not specified because undecided: which tooling generates it; what an entry holds beyond component and version.
# Licence advice before shipping is settled (third open register, pt3-047, 10 December 2026); its scenario below is draft.
Feature: Shipped component inventory
  Recording which third-party and open-source components and versions the
  product ships, using the Technical Team's tooling.

  # Graph mode reason: "The build tooling generates the component list from the code with no judgement".
  Scenario: The inventory is generated from the product's code when it is built
    Given the product is built with the Technical Team's tooling
    When the build completes
    Then the inventory records the third-party and open-source components and versions the product ships

  # pt:journey/component-and-dependency-upkeep stage 5; bss:journey/open-source-licence-clearance stage 4.
  Scenario: The inventory shows a component once the product is built with it
    Given a third-party or open-source component has been added to, upgraded in or removed from the product
    When the product is next built
    Then the inventory shows the change

  # Business Support decisions-steward-survey.md, Data Management & Security 6: adopters of a shared component are found from each team's shipped-component inventory.
  Scenario: Adopters of a shared component are found from the team's own inventory
    Given Security operations & incident response is sending one vulnerability notice about a shared component
    When it asks whether the product ships that component
    Then the answer is taken from the team's own shipped component inventory

  # Rules: pt policies/team-records-the-components-its-product-ships; tech policies/one-register-of-recommendations-and-adoptions (point 3).
  Scenario: No other record stands in for the team's inventory
    Given what the product ships is asked about
    When the answer is looked for
    Then it is taken from the team's own inventory
    And neither the Technical Team's register of recommendations and adoptions nor a licence clearance record is used in its place

  # Third open register, pt3-047 licence-advice-before-shipping, replaced by a guarantee (10 December 2026; bss-legal consented).
  Scenario: A component may ship without licence advice, and the inventory says so
    Given a third-party or open-source component has no licence advice on record
    When the product is built with it
    Then the inventory records the component
    And marks it "no licence advice on record"
    And nothing stops the build or the release for want of the advice
