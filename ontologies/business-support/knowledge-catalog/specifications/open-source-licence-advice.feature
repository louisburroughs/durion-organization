# id: bss:catalog/specification/open-source-licence-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/ip-recorder
# capability: bss:capability/open-source-licence-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Decisions from review, legal advice by a
#          third-party expert service), ontologies/business-support/domain-models/context-map.md (design
#          principles), ontologies/product-team/domain-models/domain-map.md (Decisions from review, who records
#          the components the product ships), ontologies/product-team/domain-models/journey-map.md,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-084),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service
# Not covered, because undecided: whether advice reaches the team before or after the IP recorder has seen it
# (the limits for a routine clearance are not recorded); a clearance that is not routine; advice found wrong
# at review; the outside service cannot deliver; changed licence terms after advice; a team that disagrees;
# material that is not software. See Open questions in capabilities/open-source-licence-advice.md.
Feature: Open-source licence advice
  A team is advised on the licence terms of a third-party or open-source component it wants to use.

  Scenario: A team is advised on the licence terms of a component it wants to use
    Given a team has asked for advice on the licence terms of a component and has stated the use it intends
    And the third-party expert service has given its advice on those licence terms
    When the licence advice is passed to the team
    Then the team is told what the licence terms allow and require for the use it stated

  Scenario: Licence advice is the third-party expert service's judgement
    Given a team has asked for advice on the licence terms of a component
    And the third-party expert service has not given its advice
    When the team looks for the licence advice
    Then no licence advice has been passed to the team
    And no Business Support role has given a judgement of its own in its place

  Scenario: Licence advice informs a build-or-buy position and does not decide it
    Given the Sourcing analyst has been advised that the licence terms of a component restrict the use intended
    When the build-or-buy position for the component is taken
    Then the position is taken in the Technical Team's Component sourcing
    And the IP recorder has neither approved nor refused the use of the component

  Scenario: Licence advice changes no record of what a product ships
    Given a Product engineer has been given licence advice on a component
    When the Product Team decides to ship the component in its product
    Then the Product Team records the component among those its product ships
    And Intellectual property support holds no record of what the product ships

  Scenario: A jurisdiction that is not known is named as an open point
    Given the licence advice depends on which US state, or whether Canada, is involved
    And that jurisdiction is not recorded
    When the licence advice is passed to the team
    Then the advice names the jurisdiction as an open point
    And no jurisdiction has been chosen for the team

  Scenario: Licence advice is never a precondition, and the licence binds without it
    Given a team has not asked for advice on the licence terms of a component
    When the team uses, ships or buys the component
    Then nothing in this capability holds the team's work back
    And the component's licence terms still bind Durion
