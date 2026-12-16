# id: mgmt:catalog/specification/investor-pitching
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/investor-pitching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (New investor relations),
#          ontologies/management/domain-models/context-map.md (Capital planning to New investor relations,
#          "Funding needs"; the disclosure gate; Prospective investors),
#          ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: where the decision to raise sits; which prospective investors may be
# approached and how; what may be said beyond the cleared material; an undertaking of confidence; when
# pitching for a raise ends; a prospective investor who withdraws. See Open questions in
# capabilities/investor-pitching.md.
Feature: Investor pitching

  Scenario: The case for investment is sized to the funding need in the capital plan
    Given the capital plan shows a funding need
    And a raise has been decided
    When the case for investment is prepared
    Then the amount the case asks for is the funding need in the capital plan

  Scenario: The case is presented with material cleared for release
    Given the case for investment has been prepared
    And its material has passed the disclosure gate
    When the Investor relations officer presents the case to a prospective investor
    Then the prospective investor has the case for investment
    And the first contact is in the investor record

  Scenario: Material that has not passed the disclosure gate is not presented
    Given the case for investment has been prepared
    And its material has not passed the disclosure gate
    When the case is to be presented to a prospective investor
    Then the material is not presented
    And internal plans and the portfolio model are not exposed

  @proposed
  Scenario: A person presents the case and answers the prospective investor
    Given material for the case has been prepared with the help of AI
    When the case is presented to a prospective investor
    Then a person holding a role in the raise presents it and answers

  Scenario: Presenting the case agrees no term
    Given the case for investment has been presented to a prospective investor
    When the prospective investor states the terms it would want
    Then no term is agreed by the presentation
    And terms are left to term sheet negotiation
