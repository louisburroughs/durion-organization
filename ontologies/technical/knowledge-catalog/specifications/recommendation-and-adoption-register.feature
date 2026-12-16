# id: tech:catalog/specification/recommendation-and-adoption-register
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/recommendation-and-adoption-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; Decisions from
#          review, "How many registers does the Technical Team keep of what it has recommended and who
#          adopted it?", "Who records the third-party and open-source components products ship?" and "How
#          far do legal holds and the retention schedule reach?"),
#          ontologies/technical/domain-models/journey-map.md (Advisory for a faulty shared component,
#          stage 2),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9 and 10;
#          Knowledge Engineering 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085, tech-050),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-018),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-28),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-048, mgmt4-055, pt4-061)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/one-standard-billing-service-for-every-product,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what counts as a recommendation beyond components, frameworks, packaged
# innovations, the standard billing integration and released versions of AI & Agent Engineering items; when
# the register is reconciled; who outside the Technical Team may read it; how long an entry is kept. See Open
# questions in capabilities/recommendation-and-adoption-register.md.
Feature: Recommendation and adoption register

  Scenario: What the Technical Team recommends is entered in the one register
    Given the Technical Team recommends a component, a framework or a packaged innovation
    When the recommendation is recorded
    Then the one register shows the recommended item
    And no other register of the Technical Team's recommendations holds it

  Scenario: A team's adoption is recorded from its product's shipped-component record
    Given the register shows a recommended item
    And a product's shipped-component record shows that the product embeds the item
    When the adoption is recorded
    Then the register shows the team among the teams that adopted the item
    And the team was not asked to report the adoption
    And the teams that adopted the item can be given to whoever must reach them

  Scenario: A team's own purchase of a recommended component is recorded as an adoption
    Given the register shows a component Durion has recommended
    And a team buys that component within its limits
    And the team's product's shipped-component record shows that the product embeds the component
    When the adoption is recorded
    Then the register shows the team among the teams that adopted the component, as for any adopter
    And the adoption is read from the shipped-component record, not from the team's purchase order
    And ordering under a shared vendor's contract through Procurement adds no approval gate on the team's purchase

  Scenario: The standard billing integration is entered marked "required by policy"
    Given the standard billing integration is released through Component maintenance and release
    When it is recorded in the register
    Then the register shows it marked "required by policy"
    And the rule that a recommendation binds no team is not shown as applying to it

  Scenario: A product's AI model dependencies are not kept in the register
    Given a product's shipped-component record shows the AI models the product depends on
    When the model dependencies are put forward for the register
    Then they are not entered
    And Model provider watch reads them from the product's shipped-component record

  Scenario: Every released version of an AI & Agent Engineering item is entered
    Given a version of an MCP generator, an agent framework, an automation tool or a model integration is released in AI & Agent Engineering
    When the release is recorded
    Then the register shows that version
    And the teams that adopted it, as their shipped-component records show

  Scenario: A shared semantic model is not entered in the register
    Given a shared semantic model is registered in the Shared semantic model registry
    When it is put forward for the recommendation and adoption register
    Then it is not entered
    And it stays in the Shared semantic model registry, governed by the team that built it

  Scenario: The register does not stand in for a product's own record of what it ships
    Given a Product Team records the third-party and open-source components its product ships
    When the register is asked to hold that record for the product
    Then the register does not hold it
    And the Product Team's own record stays the record of what the product ships

  Scenario: An entry under a legal hold is not disposed of
    Given a legal hold covers entries of the register
    When disposal of one of those entries falls due
    Then the entry is kept

  Scenario: Ontology quality tooling is entered as a component
    Given ontology quality tooling is released in Knowledge Engineering
    When the release is recorded
    Then the register shows the tooling as a component
    And a team's adoption of it is recorded from the team's own dependency record
    And no team is asked to report the adoption
