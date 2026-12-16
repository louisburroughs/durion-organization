# id: tech:catalog/specification/design-system-maintenance
# status: accepted
# version: 1.0.0
# steward: tech:role/design-system-steward
# capability: tech:capability/design-system-maintenance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Design systems & UX practices; purpose; Decisions from
#          review, "Who covers design and user experience?" and "Who approves technical standards?"),
#          ontologies/product-team/domain-models/domain-map.md (Product design & UX),
#          ontologies/management/domain-models/domain-map.md (Brand & corporate communications),
#          ontologies/technical/domain-models/context-map.md and ontologies/product-team/domain-models/context-map.md
#          ("design methods & systems"), ontologies/technical/knowledge-graph/graph.yaml (description, mode, owner),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-brand-change, stage 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions (not settled for design systems),
#        tech:catalog/policy/engineering-principles-user-experience (EP-UX-02, -10, -13)
# Not covered, because undecided: whether and how an approved corporate brand change is carried into the Technical
# Team's design systems (journey gap, stage 5); recording
# in the one register; withdrawing a released version. See Open questions in capabilities/design-system-maintenance.md.
Feature: Design system maintenance

  Scenario: A design system change the Design system steward approves is released for teams to adopt
    Given a change to a reusable design system has been drafted in Design systems & UX practices
    When the Design system steward has checked it for design quality and consistency
    And the Component maintainer has given the release approval in Component maintenance and release
    Then a new design system version containing the change is released
    And it is available to every Product Team's Product design & UX

  Scenario: The design system is released in Component maintenance and release after its design quality is checked
    Given a change to a reusable design system has been drafted and its design quality checked in Design systems & UX practices
    When the Component maintainer gives the release approval in Component maintenance and release
    Then the design system is released there
    And Design system maintenance gives no release approval of its own

  Scenario: A drafted change that is not approved is in no release
    Given a change to a reusable design system has been drafted with AI help
    When the Design system steward declines it, or has not approved it
    Then no released design system version contains it
    And the released design system stays as it was

  Scenario: A released design system binds no team and designs no product
    Given a design system version has been released
    When a Product Team designs its own product
    Then the team chooses whether to adopt the released design system
    And the team keeps its own product's design system in Product design & UX
    And the Technical Team neither designs the product nor approves the team's design

  Scenario: The corporate brand's design system is not changed in Design systems & UX practices
    Given a change to the Durion Software Solutions corporate logos, design system or style guide is wanted
    When the change is brought to Design systems & UX practices
    Then nothing in the corporate brand is changed there
    And the change is asked for in Brand & corporate communications
