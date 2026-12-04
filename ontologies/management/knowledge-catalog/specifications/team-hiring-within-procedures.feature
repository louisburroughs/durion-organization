# id: mgmt:catalog/specification/team-hiring-within-procedures
# status: draft
# steward: TBD
# capability: mgmt:capability/team-hiring-within-procedures
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Consensus decisions &
#          escalation; Decisions from review of 4 December 2026: hire approval, who makes the offer),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment stage 1; mgmt-member-hiring stages 2 and 6)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        mgmt:catalog/policy/hire-approval-on-published-conditions, pt:catalog/invariant/consensus-not-voting (points 1 and 2)
# Not covered, because undecided: a hire that does not fit the team budget, the hiring procedures or a published role and
# rate; a C-level role; a selected person who withdraws; how the conflict-of-interest rule applies when the Management Team
# approves its own hire. See Open questions in capabilities/team-hiring-within-procedures.md.
Feature: Team hiring within procedures
  Hiring the Management Team's selected members within corporate personnel and budget procedures.

  Scenario: The Management Team's selected member is handed over for employment
    Given the Management Team has selected a person by consensus for a published role
    And the Management Team budget steward has confirmed that the hire fits the team budget
    When the Management Team membership steward hands the selected hire over for employment
    Then the selected hire is received at new-hire intake in Talent acquisition
    And the choice of person remains the team's decision

  Scenario: Nobody is handed over without a selection by consensus
    Given the Management Team has not reached consensus on a person
    When the hire is to be handed over for employment
    Then no selected hire is handed over

  Scenario: The hand-over does not itself employ the person
    Given the Management Team has handed over the person it selected
    When the hire is taken on
    Then the offer of employment is made in Talent acquisition on the team's selection
    And the hire is approved at intake against the published conditions of employment only
    And the employment agreement is handled in Employment & separation

  Scenario: The new member is hired into a published role at its published base pay
    Given the Management Team has selected a person for a published role
    When the selected hire is handed over for employment
    Then the hand-over names that published role
    And no base pay other than the published rate for the role is put forward
