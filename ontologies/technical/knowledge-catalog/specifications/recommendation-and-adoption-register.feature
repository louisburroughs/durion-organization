# id: tech:catalog/specification/recommendation-and-adoption-register
# status: draft
# steward: TBD
# capability: tech:capability/recommendation-and-adoption-register
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; Decisions from
#          review, "How many registers does the Technical Team keep of what it has recommended and who
#          adopted it?", "Who records the third-party and open-source components products ship?" and "How
#          far do legal holds and the retention schedule reach?"),
#          ontologies/technical/domain-models/journey-map.md (Advisory for a faulty shared component,
#          stage 2),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what counts as a recommendation beyond components, frameworks and packaged
# innovations; what makes an adoption count (a team's confirmation, a report, or a product's own record of
# what it ships) and whether a team is asked to report; when the register is reconciled; who outside the
# Technical Team may read it; how long an entry is kept. See Open questions in
# capabilities/recommendation-and-adoption-register.md.
Feature: Recommendation and adoption register

  Scenario: What the Technical Team recommends is entered in the one register
    Given the Technical Team recommends a component, a framework or a packaged innovation
    When the recommendation is recorded
    Then the one register shows the recommended item
    And no other register of the Technical Team's recommendations holds it

  Scenario: A team's adoption is recorded against the recommendation
    Given the register shows a recommended item
    And a team has adopted the item
    When the adoption is recorded
    Then the register shows the team among the teams that adopted the item
    And the teams that adopted the item can be given to whoever must reach them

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
