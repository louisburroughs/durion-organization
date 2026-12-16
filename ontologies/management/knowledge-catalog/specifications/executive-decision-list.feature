# id: mgmt:catalog/specification/executive-decision-list
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/executive-decision-list
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance row; Decisions from review),
#          ontologies/management/domain-models/journey-map.md (Making a Management Team decision by consensus;
#          Changing the executive decision list; Handling a complaint about a Management Team member)
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 12, Team Management 13)
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085, mgmt-087, mgmt-088)
# rules: mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Not covered, because undecided: who decides a single-executive entry
# when that executive is a party to the matter.
# See Open questions in capabilities/executive-decision-list.md.
Feature: Executive decision list

  Scenario: A matter not on the list stays a consensus decision
    Given a matter is brought to the Management Team
    And the executive decision list in force does not name that kind of decision
    When the Management Team consensus facilitator checks the matter against the list
    Then the matter is a consensus decision of the Management Team
    And neither the CEO nor the CTO decides it on the list's account

  Scenario: The outcome of a complaint about a member below C-level belongs to the C-level executives
    Given a complaint about a Management Team member below C-level has been investigated
    When the decision on its outcome is checked against the list
    Then the outcome is for the C-level executives to decide
    And it is not taken to the Management Team's consensus

  Scenario: The outcome of a complaint about a C-level executive is not on the list
    Given a complaint about a C-level executive has been investigated
    When the decision on its outcome is checked against the list
    Then the list gives the outcome to neither the CEO nor the CTO
    And the outcome is for the board to decide

  Scenario: A proposed change is not in force until it is decided and approved
    Given a change to the executive decision list has been proposed
    And the change has not been decided
    When a matter is checked against the list
    Then the answer rests on the list in force without the proposed change

  @proposed
  Scenario: A decided change is approved and published
    Given a change to the executive decision list has been decided by the Management Team's consensus
    And the board has approved the change
    When the corporate secretary approves the updated list as stating the change as it was decided
    Then the updated list is in force and published to the Management Team
    And the change is passed on for the corporate records and for announcement

  Scenario: A decided change waits for the board's approval
    Given a change to the executive decision list has been decided by the Management Team's consensus
    And the board has not approved the change
    When the change is to come into force
    Then the change is not in force
    And the answer to a matter rests on the list in force without the change

  Scenario: A matter on the list goes to the named executive under the list checked
    Given the executive decision list in force names a kind of decision for the CEO
    And a matter of that kind is brought to the Management Team
    When the Management Team consensus facilitator checks the matter against the list
    Then the matter is handed to the CEO
    And the consensus journey ends for the team on that matter
    And a later change to the list does not change where the matter was sent

  Scenario: The list holds the recorded decisions and no others
    Given the executive decision list in force
    When a kind of decision is asked about that no recorded decision gives to the CEO or the CTO
    Then it is not on the list
    And it is decided by the Management Team's consensus unless the board's reserved set holds it

  Scenario: An emergency decision belongs to the executive of its domain
    Given an emergency has been declared
    And the decision falls in the CEO's domain or in the CTO's domain
    When the decision is checked against the list
    Then the executive of that domain decides it for the emergency's duration
    And it is reviewed afterwards as any emergency decision is

  Scenario: An emergency that touches both domains is decided together
    Given an emergency touches both the CEO's and the CTO's domains
    When the shared part is to be decided
    Then the CEO and the CTO each decide the part in their own domain
    And they decide the shared part together by consensus, for the emergency's duration only

  Scenario: A shared emergency decision the executives cannot agree goes to the board
    Given an emergency touches both the CEO's and the CTO's domains
    And the CEO and the CTO cannot agree the shared part in the time the emergency allows
    When the shared part is still to be decided
    Then the shared part goes to the board, which is the tie-breaker for the founder-level pair
    And no tie-breaker is used inside the Management Team
    And the board is told at once through board reporting

  Scenario: An emergency decision is taken by the executive who is available
    Given an emergency touches both domains
    And one executive is unavailable
    When the shared part is to be decided
    Then the other executive acts, as recorded

  Scenario: A matter that fits no subject, or two, is direction only in the own-deadlock route
    Given the Management Team cannot reach consensus on a matter
    And the matter fits no subject on Governance's classification, or fits two
    When the matter is taken to the CEO or the CTO
    Then the answer is direction only and the team must reach consensus itself
    And it is never a tie-break inside the team

  Scenario: An executive who is a party steps aside from the joint complaint outcome
    Given a complaint about a Management Team member below C-level has been investigated
    And the CTO is a party to the matter
    When the decision on its outcome is checked against the list
    Then the CTO steps aside
    And the outcome is for the CEO to decide
