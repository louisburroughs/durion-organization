# id: tech:catalog/specification/advancement-and-transfer-reporting
# status: accepted
# version: 1.0.0
# steward: tech:role/talent-pathway-steward
# capability: tech:capability/advancement-and-transfer-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "advancement & transfer outcomes"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Advancing a member within the Technical Team; Responding to a ready member who stays unselected),
#          ontologies/management/domain-models/context-map.md (Technical Team, Talent retention),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1, 4, 5 and 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, mgmt:catalog/policy/published-roles-and-base-pay
# Open register (open-register/FINAL-SET.md, tech-059, tech-063, tech-064): the definition of a ready member
# left unselected for long, the report of agreed criteria and a request about the role and pay framework.
# Third open register (open-register-3/FINAL-SET.md): the period that makes a wait long is 12 months (P-80);
# the measure a mentor shortfall is held against is P-81 (applied in Mentor capacity monitoring). Both draft.
# Not covered, because undecided: when reporting happens; whether a transfer outcome says anything about role and pay; the
# member's say in being reported.
# See Open questions in capabilities/advancement-and-transfer-reporting.md.
Feature: Advancement and transfer reporting

  Scenario: A transfer outcome is reported to the Management Team once the report is approved
    Given a Product Team has selected a ready member
    And the member has moved to the Product Team with a transfer hand-over
    And the member's Technical Team TMLU has been closed
    And a report of the transfer outcome has been compiled
    When the Talent pathway steward approves the report
    Then the transfer outcome is reported to the Management Team, naming the member
    And the Reward and retention specialist can take the advancement or transfer outcome in

  Scenario: A transfer is not reported before the member's Technical Team TMLU is closed
    Given a receiving team has selected a member and the member has moved with a hand-over
    And the member's Technical Team TMLU has not been closed
    When the transfer outcome is to be reported
    Then the transfer outcome is not reported to the Management Team

  Scenario: A transfer is reported with the receiving team's first TMLU marked pending
    Given the Business Support Team has selected a ready member and the member has moved with a hand-over
    And the member's Technical Team TMLU has been closed
    And the member and the Business Support Team have not yet agreed the member's first TMLU there
    When the Talent pathway steward approves the report of the transfer
    Then the transfer outcome is reported to the Management Team, naming the member
    And the report marks the member's first TMLU with the Business Support Team as pending

  Scenario: An advancement outcome is reported once the report is approved
    Given the Technical Team has decided a member's advancement by consensus
    And a report of the advancement outcome has been compiled
    When the Talent pathway steward approves the report
    Then the advancement outcome is reported to the Management Team, naming the member

  Scenario: Ready members who have stayed unselected for a long time are not left out of the report
    Given the period that makes a wait long has been set
    And a ready member's readiness finding still stands and has not lapsed
    And the member is listed as available in Transfer candidate availability
    And no team has selected the member for the whole of that period
    And a report has been compiled
    When the Talent pathway steward approves the report
    Then the report tells the Management Team how many ready members have remained unselected for a long time
    And the report names none of them

  Scenario: A persistent mentor shortfall is reported, not escalated
    Given Mentor capacity monitoring has stated that a mentor shortfall persists against the measure the team set
    And a report has been compiled
    When the Talent pathway steward approves the report
    Then the report tells the Management Team of the persistent shortfall, naming no member
    And the shortfall is not escalated to the Management Team unless the team's consensus on it has failed

  Scenario: Agreed criteria are reported without member names
    Given the Technical Team has agreed and published advancement and transfer criteria
    And a report has been compiled
    When the Talent pathway steward approves the report
    Then the report tells the Management Team of the agreed criteria, naming no member
    And the report is also sent to Talent acquisition's role and pay frameworks

  Scenario: A request about the framework is carried in the next report
    Given advancement criteria do not match the published role and pay framework
    And the Technical Team asks the Management Team to change the framework
    When the next report is approved
    Then the request is in the report
    And the framework stays as published until the Management Team changes it
    And a request for a role that is missing also goes to Talent acquisition

  Scenario: Records of development stay in the Technical Team
    Given members have assessments, development plans, readiness findings and course records
    When a report is sent to the Management Team
    Then none of these records is in the report
    And they stay in the Technical Team's own record

  @proposed
  Scenario: A compiled report reports nothing until the Talent pathway steward has approved it
    Given a report of advancement and transfer outcomes has been compiled
    When the Talent pathway steward has not approved the report
    Then nothing is reported to the Management Team
    And no outcome is taken into pay and reward decisions on the compiled report

  Scenario: Reporting decides nothing
    Given a report has been approved and the Management Team has it
    When the report shows a ready member who remains unselected
    Then the member remains a member of the Technical Team
    And no team is required to select the member
    And no advancement, no transfer and no pay is decided by the report
