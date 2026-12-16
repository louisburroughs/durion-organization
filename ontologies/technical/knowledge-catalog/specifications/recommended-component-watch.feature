# id: tech:catalog/specification/recommended-component-watch
# status: accepted
# version: 1.0.0
# steward: tech:role/sourcing-analyst
# capability: tech:capability/recommended-component-watch
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (scope decision "Production operations"; Decisions
#          from review, "Who records the third-party and open-source components products ship?" and "Does the
#          Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a
#          product whose team cannot?"),
#          ontologies/technical/domain-models/journey-map.md (Reselecting the vendor for a shared component;
#          Reviewing a recommendation after an outside change),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: what counts as a recommended component; the limits of unattended watching;
# what follows a missed or false finding; what happens when outside sources cannot be read.
# See Open questions in capabilities/recommended-component-watch.md.
Feature: Recommended component watch

  @proposed
  Scenario: An outside change to a recommended component is recorded and triggers Build-or-buy evaluation
    Given the recommendation and adoption register shows a component the Technical Team has recommended
    When a vulnerability advisory, a licence change, an end of support, a vendor failure or an unmet requirement affecting that component is detected
    Then the outside change is recorded in Component sourcing without waiting for a person
    And the finding triggers Build-or-buy evaluation to review the recommendation it affects
    And the Sourcing analyst reviews afterwards what the watch recorded

  Scenario: A finding from Supplier risk and exit planning is taken into the watch
    Given Supplier risk and exit planning in Procurement has a finding about the vendor of a recommended component
    When the finding is passed to the watch
    Then the watch records it as an outside change
    And the finding triggers Build-or-buy evaluation

  Scenario: A changed recommendation does not stand on the watch alone
    Given the watch has proposed to change or withdraw a recommendation after an outside change
    When Build-or-buy evaluation has not approved the change
    Then the recommendation stands in the register as it was
    And no change to the recommendation is passed on for the adopting teams

  Scenario: A finding about a shared component's vendor triggers a review and selects nothing
    Given the affected component is one whose vendor every product depends on
    When the watch records that the vendor fails, ends support, changes the licence terms or no longer meets requirements
    Then the finding triggers Build-or-buy evaluation, where a changed recommendation is approved
    And no replacement vendor is selected by the watch
    And no contract is ended and no exit from the vendor is decided by the watch

  Scenario: Watching a recommendation changes nothing in a product and requires nothing of a team
    Given an outside change to a recommended component has been recorded
    When a team has adopted the component
    Then nothing is changed in that team's product by the watch
    And nothing is required of the team, because a recommendation binds no team
    And the components the team's product ships stay recorded and watched by the team with the tooling the Technical Team provides
