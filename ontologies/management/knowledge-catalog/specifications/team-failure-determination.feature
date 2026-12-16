# id: mgmt:catalog/specification/team-failure-determination
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/team-failure-determination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management),
#          mgmt:rag/organizational-operating-model (Product Teams; Product evolution and succession),
#          ontologies/management/domain-models/context-map.md (Product portfolio management to Enterprise risk),
#          ontologies/management/domain-models/journey-map.md (Determining and responding to a failing Product
#          Team; Terminating employment),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
# rules: mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team,
#        mgmt:catalog/invariant/only-management-ends-employment
# Decided in Strategy & Governance 11 (decisions-steward-survey.md): the determination and the response are reached
# by the Management Team's consensus.
# Not covered, because undecided: which signs of poor decision-making show a failing team (P-31); the figures and periods of the failing-product signals (P-30); whether the
# team is heard first or may contest it; whether a determination of failing refers members to a termination
# case. See Open questions in capabilities/team-failure-determination.md.
Feature: Team failure determination

  Scenario: A determination is made and recorded
    Given product results and risk signals suggest a Product Team is failing
    And the product's results have come back from its team
    When the Portfolio steward records the determination the Management Team has made
    Then a determination is recorded that the team is failing or that it is not
    And the determination rests on signs of poor decision-making in the team, not on the product's results alone

  Scenario: The response to a failing team is chosen by the Management Team's consensus
    Given a determination is recorded that a Product Team is failing
    When the response is chosen
    Then the Management Team chooses it by consensus
    And the determination alone chooses no response

  Scenario: A team's health and financial risk reach the portfolio review in its results report
    Given a Product Team sends its results report
    When the portfolio review is prepared
    Then the team's health and financial risk come inside that report
    And Enterprise risk's register summary arrives as a separate input

  Scenario: A Product Team does not declare a team failing
    Given a Product Team holds that a team is failing
    When the team sets out to declare the team failing
    Then no determination is recorded
    And the matter is the Management Team's to determine

  Scenario: Monitoring of signals does not determine that a team is failing
    Given product results and risk signals are monitored by rule
    When the signals suggest a Product Team is failing
    Then the signals are put before the people who make the determination
    And no determination is recorded from the signals alone

  Scenario: A determination that a team is failing ends nobody's employment
    Given a determination is recorded that a Product Team is failing
    When the determination is made known
    Then every member of the team remains an employee
    And the product and delivery risk is passed to Enterprise risk
