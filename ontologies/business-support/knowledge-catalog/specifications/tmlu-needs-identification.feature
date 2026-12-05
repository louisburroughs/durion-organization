# id: bss:catalog/specification/tmlu-needs-identification
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-needs-identification
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/new-member-onboarding, stage 4, and tech:journey/first-tmlu-agreement,
# stage 1. The sources settle the behaviour for a Product Team only. No scenario covers a
# request from the Business Support Team itself, the Technical Team or the Management Team,
# or whether needs are identified before or after responsibilities are allocated: all are
# open questions in the capability entry.
Feature: TMLU needs identification
  A team is supported, at its request, in identifying the needs its members' TMLUs
  must cover. The team identifies the needs and keeps the list.

  Scenario: A team identifies the needs its members' TMLUs must cover, with support
    Given a team has asked for support in identifying the needs its members' TMLUs must cover
    When the TMLU facilitator supports the team in identifying them
    Then the needs are those the team identified
    And the team keeps the list of needs

  Scenario: The facilitator supports the process and decides no need
    Given the TMLU facilitator is supporting a team in identifying its needs
    When the facilitator, with the help of AI, offers structure, prompts and a draft list
    Then the team decides what is on the list, or uses none of the draft
    And neither the facilitator nor AI decides what the team needs

  Scenario: Business Support holds no TMLU record
    Given the support for a team's needs identification has ended
    When a TMLU is later negotiated to cover the needs
    Then the TMLU is in the team's own TMLU records
    And Business Support holds no TMLU record
    And what was said while the needs were identified stays behind the confidentiality wall

  Scenario: A team identifies its needs without asking for support
    Given a team has not asked for support
    When the team identifies the needs its members' TMLUs must cover
    Then the identification takes place in the team
    And no approval from Business Support is needed
