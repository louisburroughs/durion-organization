# id: mgmt:catalog/specification/board-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/board-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Team budget & profit-share allocation;
#          Decisions from review on the board and the outside auditor),
#          ontologies/management/domain-models/context-map.md (Enterprise risk to Governance; External parties),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability and mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1;
#          Finance & Investor Relations 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031, mgmt2-042, mgmt2-043),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-018, Q-086, Q-087),
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: what follows when the board does not approve; a matter between
# meetings; whether the board pack passes the disclosure gate.
# See Open questions in capabilities/board-reporting.md.
Feature: Board reporting

  Scenario: The board receives its reporting
    Given a board meeting is due
    And the corporate performance measures, the risk appetite reporting and the audit and control findings have been supplied
    And the Corporate secretary has approved the board pack
    When the board pack is passed to the board
    Then the board has received the corporate performance measures
    And the board has received the risk appetite reporting
    And the board has received the audit and control findings

  @proposed
  Scenario: A board pack is not passed to the board until a role holder has approved it
    Given a board pack has been assembled from the measures and findings
    And the Corporate secretary has not approved it
    When the board pack is due to be passed to the board
    Then nothing is passed to the board as the board pack

  Scenario: The board's approval of a matter reserved to it is brought back
    Given a larger item of the corporation's own capital spending has been put to the board
    When the board approves the item
    Then the board's approval is brought back to Team budget & profit-share allocation
    And the approval is brought back as the board gave it

  Scenario: A matter the board has not approved is not brought back as approved
    Given the profit rules the Management Team is paid under have been put to the board
    And the board has not approved them
    When the outcome is asked for
    Then the rules are not brought back as approved by the board

  Scenario: The outside auditor's findings reach the board
    Given the outside auditor has reported findings from the audit of Durion's books and controls
    When the board's reporting is prepared
    Then the board receives the outside auditor's findings

  Scenario: The capital allocation is approved by the board after the Management Team's consensus
    Given the Management Team has agreed the capital allocation for the portfolio by consensus
    When the allocation is put to the board through the board pack
    And the board approves it
    Then the board's approval is brought back to Capital planning as the board gave it

  Scenario: A matter outside the reserved set is reported for oversight, not put for approval
    Given the Management Team has agreed a change to Durion's strategic themes by consensus
    And strategic themes are not in the board's reserved set
    When the matter is put to the board for approval
    Then it is not put for approval
    And the board may see it in its reporting for oversight

  Scenario: The board is told at once of a shared emergency decision the executives cannot agree
    Given Enterprise risk has declared an emergency that touches both the CEO's and the CTO's domains
    And the CEO and the CTO cannot agree the shared part in the time the emergency allows
    When the notice to the board has been approved
    Then the board is told at once, outside the board-pack cycle, that the shared part is the board's to decide
    And board reporting decides nothing on the shared part

  Scenario: No notice goes to the board while the executives have not said they cannot agree
    Given Enterprise risk has declared an emergency that touches both the CEO's and the CTO's domains
    And the CEO and the CTO have not said they cannot agree the shared part
    When a notice to the board is asked for
    Then nothing is sent to the board as a shared emergency decision

  Scenario: The result of an outside fraud investigation reaches the board
    Given Governance has been told from Compliance that an outside investigation of a suspected fraud implicating anyone in Accounting & financial reporting is open
    When the investigation closes
    Then the established loss and the control failures found go to the board in the board pack
    And nothing is investigated and no outcome is decided on them in Governance

  Scenario: The review of an emergency's binding decisions reaches the board
    Given an emergency has been closed and Enterprise risk has reviewed its binding decisions
    When the review's result comes to Governance as Enterprise risk's reporting
    Then the result goes to the board in the board pack
    And board reporting does not review the decisions

  # ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (1)
  Scenario: The board appoints a successor CEO or CTO on the Management Team's proposal
    Given a founder in the CEO or CTO role is leaving
    And the Management Team has stated the need, described the role, and screened and proposed candidates, giving its view by consensus
    When the matter is put to the board through Board reporting
    Then the board chooses and appoints the successor, and the appointment is recorded in Governance
    And the appointee joins through the usual new-hire intake
    And the Management Team does not appoint

  # confirm-apply/ROUND-2-OUTCOME.md (Q-018, Q-019)
  Scenario: Only a board appointee is passed to new-hire intake by board reporting
    Given the board has appointed a successor CEO or CTO
    When the appointment is brought back
    Then board reporting passes the appointee to new-hire intake
    And a "does not fit" result of the team's budget check, shown in its view, did not bind the board's choice
    And no other hire reaches new-hire intake through board reporting

  # open-register-3/REVISIT.md (E-0, E-3)
  Scenario: A team's matter the Management Team could not agree is put to the board through Governance
    Given a team escalated a matter and the Management Team could not reach consensus on it
    And the referral to the board has been made and recorded on the Management side
    When the next board pack is assembled
    Then the matter is put to the board for its answer
    And it is not refused as a matter outside the reserved set
    And nothing is added to the matter or decided on it in Governance

  # open-register-3/REVISIT.md (E-0)
  Scenario: A matter a team sends to the board itself is not put
    Given a team sends a matter to the board without the Management Team having failed to agree on it
    When the next board pack is assembled
    Then the matter is not put to the board
    And the team is told to take it to the Management Team

  # confirm-apply/BOARD-ANSWERS.md (C-02); confirm-apply/ROUND-2-OUTCOME.md (Q-086 option B)
  Scenario: The board's answer on a team's matter comes back through Governance
    Given the board has answered a team's matter the Management Team could not agree
    When the answer is recorded
    Then it is brought back to Governance as the board gave it
    And escalated deadlock resolution returns it to the team, where it binds except on a hiring decision
