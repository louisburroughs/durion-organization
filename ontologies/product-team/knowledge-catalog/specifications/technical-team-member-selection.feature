# id: pt:catalog/specification/technical-team-member-selection
# status: accepted
# version: 1.0.0
# steward: pt:role/membership-coordinator
# capability: pt:capability/technical-team-member-selection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-selects-members-from-the-technical-team, pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md (Management domain, "Membership & hiring"; "What the team
#          decides, and what is reserved");
#          ontologies/technical/domain-models/domain-map.md ("Advancement & transfer pathways"; Decisions from review,
#          "Who decides a transfer?");
#          ontologies/product-team/domain-models/journey-map.md ("Selecting a member from the Technical Team");
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-037: selecting a Technical
#          Team member is a hiring decision; tech4-071: a member who declines the move)
# Not specified because undecided: how a team selects a member from the Technical Team beyond P-48's outline
#          (Product Team domain map, open question 3), including whether a vacancy, a published role or the team's
#          budget check is a condition; whether the transfer changes the member's role or pay; what AI may do in
#          comparing people; who decides in a new team with too few members to reach consensus.
Feature: Technical Team member selection
  Selecting members from those the Technical Team makes available for transfer.

  Background:
    Given a Product Team that needs a member

  Scenario: The team selects a member from those the Technical Team makes available
    Given the Technical Team has made members available for selection
    When the team reaches consensus on one of them
    Then that person is the team's selection
    And the Membership coordinator tells the Technical Team of the selection so that the transfer hand-over can start

  Scenario: Only a person the Technical Team has made available is selected
    Given a member of the Technical Team who has not been made available for selection
    When the team wants that person as a member
    Then that person is not the team's selection through Technical Team member selection

  Scenario: Nobody is selected without consensus
    Given the Technical Team has made members available for selection
    When the team does not reach consensus on any of them
    Then nobody is selected
    And nobody moves from the Technical Team to the team
    And the matter stays undecided inside the team

  Scenario: A member made available stays in the Technical Team until a team selects them
    Given the Technical Team has made a member available for selection
    When the team has not selected that member
    Then the member remains a member of the Technical Team

  Scenario: Selection is not the transfer itself
    Given the team has selected, by consensus, a person the Technical Team made available
    When the Technical Team has been told of the selection
    Then the hand-over of what the team needs to know is handled in the Technical Team, with the member
    And the person is brought into the team as a new member through New member onboarding

  # Fourth open register, pt4-037 (11 December 2026); The Board, K-03 and K-04; C-29.
  Scenario: An escalated selection returns to the team with the Management Team's input
    Given the team and Business Support's consensus facilitation have both failed to reach consensus on a selection
    And the team has escalated the selection to the Management Team
    When the Management Team gives its decision
    Then the decision is input and the selection goes back to the team
    And nothing is handed over until the team reaches consensus on the selection
    And the selected member must also consent to the move

  # Fourth open register, tech4-071 (11 December 2026); C-29.
  Scenario: A selected member declines the move
    Given the team has selected, by consensus, a person the Technical Team made available
    When the Technical Team tells the team that the member has declined the move
    Then the team is told no reasons
    And the selection ends and nobody moves
    And the team may select someone else
