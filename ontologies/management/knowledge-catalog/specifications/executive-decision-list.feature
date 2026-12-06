# id: mgmt:catalog/specification/executive-decision-list
# status: draft
# steward: TBD
# capability: mgmt:capability/executive-decision-list
# sources: ontologies/management/domain-models/domain-map.md (Governance row; Decisions from review),
#          ontologies/management/domain-models/journey-map.md (Making a Management Team decision by consensus;
#          Changing the executive decision list; Handling a complaint about a Management Team member)
# rules: mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Not covered, because undecided: which other decisions are on the list; whether the board must approve a change;
# whether a listed decision belongs to the CEO, the CTO or both; an executive who is party to the matter.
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

  Scenario: A decided change is approved and published
    Given a change to the executive decision list has been decided
    When the corporate secretary approves the updated list as stating the change as it was decided
    Then the updated list is in force and published to the Management Team
    And the change is passed on for the corporate records and for announcement
