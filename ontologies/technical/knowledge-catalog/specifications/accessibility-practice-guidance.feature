# id: tech:catalog/specification/accessibility-practice-guidance
# status: accepted
# version: 1.0.0
# steward: tech:role/design-system-steward
# capability: tech:capability/accessibility-practice-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Design systems & UX practices; purpose; Decisions from
#          review, "Who covers design and user experience?" and "Who approves technical standards?"),
#          ontologies/technical/domain-models/journey-map.md (Updating design and accessibility practice, stage 3),
#          ontologies/product-team/domain-models/journey-map.md (Keeping help content in step with the product, stage 4),
#          ontologies/technical/domain-models/context-map.md and ontologies/product-team/domain-models/context-map.md
#          ("design methods & systems"), ontologies/technical/knowledge-graph/graph.yaml (description, mode, roles),
#          pt:catalog/policy/team-designs-its-own-product
# rules: pt:catalog/policy/team-designs-its-own-product, tech:catalog/policy/engineering-principles-user-experience (EP-UX-01, -02, -04)
# Help content and training: decided in the steward survey, Customer Experience 11
#          (ontologies/product-team/domain-models/decisions-steward-survey.md).
# Not covered, because undecided: which accessibility laws and standards the practice draws on; demonstration on a team's
# own work; recording in the one register; practice involving testing with people; withdrawing superseded practice.
# See Open questions in capabilities/accessibility-practice-guidance.md.
Feature: Accessibility practice guidance

  Scenario: Accessibility practice is offered to Product Teams once the Design system steward has approved it
    Given accessibility practice has been drafted with AI in Design systems & UX practices
    When the Design system steward approves it
    Then the accessibility practice is offered to every Product Team's Product design & UX

  @proposed
  Scenario: Drafted accessibility practice that is not approved is offered to no team
    Given accessibility practice has been drafted with AI
    When the Design system steward declines it, or has not approved it
    Then no Product Team is offered it
    And the accessibility practice already offered is unchanged

  Scenario: A Product Team applies offered practice where it helps, and its accessibility work stays its own
    Given accessibility practice is offered to Product Teams
    And a Product Team is reviewing the accessibility of its own design
    When the Product designer chooses whether to apply the offered practice
    Then the team makes its accessibility review itself
    And no team is required to apply the practice

  Scenario: An accessibility requirement meant to bind every team goes the standards path
    Given an accessibility requirement is judged to be needed by every Product Team
    When the requirement is to become binding
    Then it is proposed as a standard by the Standards proposer for approval in Standards
    And the offered practice does not make it binding meanwhile

  Scenario: Offered practice covers help content and training
    Given accessibility practice is offered to Product Teams
    And the Education content author is checking the accessibility of updated help content
    When the Education content author asks for the accessibility practice on offer
    Then the practice offered covers help content and training
    And it reaches Customer onboarding & education by its own context-map row

  Scenario: The Technical Team checks and approves nothing in a team's product
    Given a Product Team is checking the accessibility of its own design or content
    When the Technical Team is asked to make the check, or to approve the team's design or content
    Then the Technical Team neither makes the check nor approves anything
    And the check stays the Product Team's own
