# id: mgmt:catalog/specification/investor-feedback-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/investor-feedback-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/context-map.md (Existing investor relations to Strategy;
#          Governance to Existing investor relations; Finance & Investor Relations to investors and regulators),
#          ontologies/management/domain-models/domain-map.md (Strategy; Existing investor relations),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: a board member's view as investor feedback or board oversight; feedback
# that names an investor; what goes back to investors about their feedback.
# The last scenario rests on the capability's candidate mode (AI-assisted).
# See Open questions in capabilities/investor-feedback-intake.md.
Feature: Investor feedback intake

  Scenario: Investor feedback handed over is taken into the strategy
    Given Existing investor relations has handed investor feedback over to Strategy
    When the investor feedback is taken in
    Then the investor expectations and feedback are at hand in Strategy
    And they can inform the drafting of the corporate themes and goals

  Scenario: Investor feedback informs the strategy and does not set it
    Given investor feedback has been taken in
    When the corporate themes and goals are drafted
    Then the investor feedback is evidence for the draft
    And the choice of themes and goals remains the Management Team's

  Scenario: Taking feedback in does not bypass the disclosure policy
    Given investor feedback has been taken in
    When something is to be said to investors in reply
    Then it is said through Existing investor relations
    And only what the disclosure policy in force allows is said
    And internal plans and the portfolio model are not exposed directly

  @proposed
  Scenario: A summary of investor feedback is not its weighing
    Given a summary of investor feedback has been prepared
    And no person holding an accountable role has weighed it
    When the investor feedback is asked for in the drafting of themes and goals
    Then the summary is given as a summary only
    And nothing is given as the weighed view of what investors expect

  Scenario: Investor feedback comes only through Existing investor relations
    Given an investor has given feedback directly to a person in Strategy
    When the feedback is to be taken into the strategy
    Then it is not taken in directly
    And it is passed to Existing investor relations

  Scenario: An investor's expectation binds only through an agreement, a board seat or a vote
    Given investor feedback has been taken in
    And no investor agreement, board seat or vote gives the expectation force
    When the corporate themes and goals are drafted
    Then the expectation is evidence only
