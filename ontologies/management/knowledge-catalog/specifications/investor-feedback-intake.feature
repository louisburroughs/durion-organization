# id: mgmt:catalog/specification/investor-feedback-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/investor-feedback-intake
# sources: ontologies/management/domain-models/context-map.md (Existing investor relations to Strategy;
#          Governance to Existing investor relations; Finance & Investor Relations to investors and regulators),
#          ontologies/management/domain-models/domain-map.md (Strategy; Existing investor relations)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: an investor's expectation that an agreement, a board seat or a vote
# gives force to; feedback given directly to a person in Strategy or by a board member; feedback that
# names an investor; what goes back to investors about their feedback.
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

  Scenario: A summary of investor feedback is not its weighing
    Given a summary of investor feedback has been prepared
    And no person holding an accountable role has weighed it
    When the investor feedback is asked for in the drafting of themes and goals
    Then the summary is given as a summary only
    And nothing is given as the weighed view of what investors expect
