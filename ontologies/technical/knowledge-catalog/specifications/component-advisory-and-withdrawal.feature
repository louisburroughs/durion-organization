# id: tech:catalog/specification/component-advisory-and-withdrawal
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/component-advisory-and-withdrawal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions
#          "Security, identity & compliance" and "Production operations"),
#          ontologies/technical/domain-models/journey-map.md (Advisory for a faulty shared component),
#          ontologies/business-support/domain-models/journey-map.md (Remediating a known vulnerability, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/security-policies-published-once-for-every-team
# Not covered, because undecided: how a correction or withdrawal for a vulnerability is joined to Vulnerability
# tracking's single notice; whether and by when an adopting team must act; the hand-overs with no context-map
# row; withdrawing the standard billing integration; who confirms the fault and what follows an advisory found
# wrong. See Open questions in capabilities/component-advisory-and-withdrawal.md.
Feature: Component advisory and withdrawal

  Scenario: An approved advisory reaches every team the register shows as having adopted the component
    Given a shared component in the maintained reusable set has been found faulty
    And the recommendation and adoption register shows the teams that adopted it
    And an advisory has been drafted
    When the Component maintainer approves the advisory
    Then the advisory is sent to every adopting team the register shows
    And it states whether a corrected release will be issued or the faulty release is withdrawn

  @proposed
  Scenario: A drafted advisory that is not approved reaches no team
    Given an advisory for a faulty shared component has been drafted
    When the Component maintainer has not approved it, or declines it
    Then no team is sent the advisory
    And the releases of the component stay as they were

  Scenario: A corrected release is made in Component maintenance and release
    Given the Component maintainer has decided that a faulty shared component is to be corrected
    When the advisory is issued
    Then a corrected release is asked of Component maintenance and release
    And no corrected release is available until the Component maintainer approves it there

  Scenario: A withdrawn release is available to no team and changes no product by itself
    Given the Component maintainer has decided that a faulty release is to be withdrawn
    When the withdrawal is made
    Then the release is available to no team for embedding
    And no product changes until its own team acts
    And the Technical Team fixes, deploys and runs nothing in the product

  Scenario: An advisory by itself requires nothing of a team
    Given an adopting team has been sent an advisory
    When the team decides how to fix its own product
    Then nothing is required of the team by the advisory itself
    And what binds the team comes only from an approved standard or a Business Support security or privacy policy

  Scenario: A packaged innovation not taken into the set is not warned about here
    Given an item is only a packaged innovation and has not been taken into the maintained reusable set
    When it is found faulty after adoption
    Then no advisory is drafted in Reusable frameworks & components
    And its adopters are warned, and it is corrected or withdrawn, in Packaging & dissemination

  Scenario: A vulnerability reaches the owning team in one notice
    Given a vulnerability affects a shared component in the maintained reusable set
    When the owning teams are to be told
    Then the single notice is sent from Vulnerability tracking in Security operations & incident response, at once within severity rules, with the rating following
    And the adopters are found from each team's shipped-component inventory
    And no second security notice is sent from Reusable frameworks & components
