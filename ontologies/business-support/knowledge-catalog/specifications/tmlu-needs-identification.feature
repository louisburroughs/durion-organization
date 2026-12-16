# id: bss:catalog/specification/tmlu-needs-identification
# status: accepted
# version: 1.0.0
# steward: bss:role/tmlu-facilitator
# capability: bss:capability/tmlu-needs-identification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/new-member-onboarding, stage 3 (its own needs stage, open register 2,
# bss2-001), and tech:journey/first-tmlu-agreement, stage 1. The order against responsibility
# allocation (Coaching & Advice 5) and the Business Support Team's own case (Coaching & Advice 6)
# follow the steward survey. A request from the Technical Team or the Management Team is served
# as a Product Team's, on the row drawn under decisions row bss-065 (open register 2, bss2-008);
# the scenarios speak of "a team" and cover it.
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

  Scenario: Needs are identified before responsibilities are allocated
    Given a team, a new team or a rebuilt team whose members in place are the team, has asked for support
    When the team works towards its members' TMLUs
    Then its needs are identified before responsibilities are allocated and commitments negotiated
    And consensus facilitation the team asks for does not wait for the first TMLUs

  Scenario: The Business Support Team's own needs identification proceeds
    Given the Business Support Team has asked for support in identifying its needs
    When the support is given
    Then it is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits
    And the team keeps its own list of needs

  Scenario: A team identifies its needs without asking for support
    Given a team has not asked for support
    When the team identifies the needs its members' TMLUs must cover
    Then the identification takes place in the team
    And no approval from Business Support is needed
