# id: mgmt:catalog/specification/team-hiring-within-procedures
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-membership-steward
# capability: mgmt:capability/team-hiring-within-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Consensus decisions &
#          escalation; Decisions from review of 4 December 2026: hire approval, who makes the offer; of 5 December 2026:
#          no budget confirmation, the outcome of an escalation),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment stage 1; mgmt-member-hiring stage 7)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        mgmt:catalog/policy/hire-approval-on-published-conditions, pt:catalog/invariant/consensus-not-voting (points 1 and 2)
# Not covered, because undecided: a hire that does not fit the hiring procedures or a published role and
# rate; a selected person who withdraws; how the conflict-of-interest rule applies when the Management Team
# approves its own hire. See Open questions in capabilities/team-hiring-within-procedures.md.
# Decided (steward survey decision, Team Management 14, as corrected by Board answer 1,
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)): a founder is not hired;
#          when a founder leaves, the board appoints the successor CEO or CTO (in Governance) and the Management Team's
#          hiring journey assists and gives the board its view. Other C-suite roles are hired as for any member.
#          Confirmed 10 December 2026 (open-register-2/CONFIRMATIONS.md, point 1): the team states the need, describes
#          the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints
#          (Governance); the appointee joins through the usual new-hire intake.
# Decided (Q-018, Q-019): Board reporting passes the appointee to new-hire intake; the team's budget check is information
#          in its view to the board, not a gate.
# Decided 5 December 2026: no budget confirmation is a condition of the hand-over (the budget check is the team's own,
#          at stage 2, in Operating budget planning).
# Decided 5 December 2026: for the Management Team's own hires, what the CEO or the CTO decides on the team's deadlock is
#          direction to the team, not its selection; nobody is handed over for employment on it alone. Decided (D-02,
#          E-1, mgmt5-021): the board of directors' answer on it is direction too; nobody is handed over until the team agrees, and the team may withdraw the need.
Feature: Team hiring within procedures
  Hiring the Management Team's selected members within corporate personnel and budget procedures.

  Scenario: The Management Team's selected member is handed over for employment
    Given the Management Team has selected a person by consensus for a published role
    When the Management Team membership steward hands the selected hire over for employment
    Then the selected hire is received at new-hire intake in Talent acquisition
    And the choice of person remains the team's decision

  Scenario: Nobody is handed over without a selection by consensus
    Given the Management Team has not reached consensus on a person
    When the hire is to be handed over for employment
    Then no selected hire is handed over

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: Nobody is handed over on the outcome of an escalation alone
    Given the Management Team has not reached consensus on a person
    And Business Support has coached the team through the disagreement
    And the CEO or the CTO has decided on the team's deadlock
    When the hire is to be handed over for employment
    Then no selected hire is handed over
    And a hire is handed over only when the Management Team itself has reached consensus on a person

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

  # Board answer 1 (open register mgmt2-011, 10 December 2026) replaces the scenario
  # "A founder role's selected person is handed over on the board's selection".
  # Confirmation 1 of the second open register (10 December 2026) names the assisting steps.
  Scenario: A founder is not hired; the board appoints a successor CEO or CTO
    Given a founder holding the CEO or the CTO role has left
    When the role is filled
    Then the Management Team states the need, describes the role, and screens and proposes candidates
    And the Management Team gives the board its view by consensus
    And the board chooses and appoints the successor
    And no consensus of the Management Team selects the successor
    And the appointee joins through the usual new-hire intake

  Scenario: Another C-suite role is hired as for any member
    Given the board has set a C-suite role other than the CEO or the CTO
    And the Management Team has selected a person for it by consensus
    When the selected hire is handed over for employment
    Then the selected hire is received at new-hire intake in Talent acquisition
