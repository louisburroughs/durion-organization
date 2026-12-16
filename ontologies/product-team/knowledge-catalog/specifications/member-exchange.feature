# id: pt:catalog/specification/member-exchange
# status: accepted
# version: 1.0.0
# steward: pt:role/membership-coordinator
# capability: pt:capability/member-exchange
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-arranges-member-exchanges, pt:catalog/invariant/consensus-not-voting,
#        mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/product-team/domain-models/domain-map.md (Management domain, "Membership & hiring"; "What the team
#          decides, and what is reserved");
#          ontologies/product-team/domain-models/journey-map.md ("Exchanging members with another team");
#          ontologies/product-team/domain-models/context-map.md (Membership & hiring to Responsibilities & TMLUs,
#          "new members")
# Not specified because undecided: the procedure for exchanges between teams and how the other team's agreement is
#          recorded (gap on stage 1 of pt:journey/member-exchange; Product Team domain map, open question 3); which
#          teams an exchange may be made with; whether an exchange is a hiring decision, on which the
#          Management Team's decision would be input (the route for a failed consensus, facilitation and then the
#          Management Team, is set for every matter: E-0 to E-3, K-01, K-03); whether an exchange changes profit-share eligibility; whether a move decided by the
#          Management Team in a product transfer is an exchange.
# Decided 7 December 2026 (ontologies/management/domain-models/decisions-steward-survey.md, Human Resources 10): the
#          member must agree and may withdraw before the move takes effect; every agreed move is reported to Advancement
#          outcome intake, which records the role after the move.
Feature: Member exchange
  Arranging exchanges of members with other teams.

  Background:
    Given an exchange of members has been proposed between a Product Team and another team

  Scenario: An exchange agreed in each team is the agreed exchange
    Given the other team has agreed to the exchange
    When the team reaches consensus on the exchange
    Then the exchange is agreed
    And the Membership coordinator records the agreed exchange

  Scenario: No exchange is agreed without the team's consensus
    Given the other team has agreed to the exchange
    When the team does not reach consensus on the exchange
    Then no exchange is agreed
    And nobody moves between the teams
    And the matter stays undecided inside the team

  Scenario: The team cannot arrange an exchange alone
    Given the team has reached consensus on the exchange
    When the other team has not agreed to the exchange
    Then no exchange is agreed
    And nobody moves between the teams

  Scenario: An exchange ends nobody's employment
    Given the exchange is agreed
    When the exchanged members move to their new teams
    Then each exchanged member remains an employee of Durion Software Solutions

  Scenario: The agreed exchange is not the reallocation or the new commitments
    Given the exchange is agreed
    When the Membership coordinator has recorded the agreed exchange
    Then the outgoing member's responsibilities are reallocated in Responsibilities & TMLUs
    And the incoming member is brought into the team as a new member through New member onboarding
    And the incoming member's first commitments are negotiated in TMLU negotiation

  # Management steward survey, Human Resources 10 (7 December 2026).
  Scenario: No member moves without agreeing
    Given the team has reached consensus on the exchange and the other team has agreed
    When a member who would move has not agreed, or withdraws before the move takes effect
    Then no exchange is agreed
    And nobody moves between the teams
    And a withdrawal is reported to Advancement outcome intake

  # Management steward survey, Human Resources 10 (7 December 2026).
  Scenario: An agreed exchange is reported to Advancement outcome intake
    Given the exchange is agreed and each member who moves has agreed
    When the Membership coordinator records the agreed exchange
    Then the agreed exchange is reported to Advancement outcome intake in Talent retention with each member's agreement
    And the role after the move is recorded there, not in the team
