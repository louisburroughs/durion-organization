# id: mgmt:catalog/specification/corporate-records-keeping
# status: draft
# steward: TBD
# capability: mgmt:capability/corporate-records-keeping
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review: the
#          corporation's own records, who sets the C-level roles, board membership changes),
#          ontologies/management/domain-models/context-map.md (Registered agent and Governance),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and edges),
#          mgmt:catalog/contract/board-reporting
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything (no scenario: no period is set)
# Not covered, because undecided: what Delaware law and the corporate documents require the records to hold;
# which company-level transactions need a board resolution; whether official mail waits for an approval;
# what is kept about a matter concerning a person; where the shareholder register is kept; a matter the
# board declined; retention, disposal and correction of a record.
# See Open questions in capabilities/corporate-records-keeping.md.
Feature: Corporate records keeping

  Scenario: A decision of the board is kept as a minute and a resolution
    Given the board has decided a matter put to it
    And Board reporting has brought the board's decision back for the corporate record
    When the Corporate secretary approves the drafted minute and resolution
    Then the minute and the resolution are part of the corporate records
    And they state the decision as the board gave it

  Scenario: A drafted record is not a corporate record until a role holder has approved it
    Given a minute, a resolution or a register change has been drafted
    And the Corporate secretary has not approved it
    When the corporate records are read
    Then the draft is not shown as part of the corporate records

  Scenario: A board resolution that sets a C-level role is kept and the register of officers follows it
    Given the board has resolved to set a C-level role
    When the resolution is kept in the corporate records
    Then the register of directors and officers shows the C-level role as the board set it

  Scenario: A change to the board's membership is kept in the register of directors
    Given a change to the board's membership has been decided
    When the change is kept in the corporate records
    Then the register of directors shows the board's membership after the change

  Scenario: Official mail received for the corporation is recorded and passed to where it must be acted on
    Given the Registered agent hands over a lawsuit served on the corporation
    When the item is received in the corporate records
    Then the receipt of the item is recorded
    And the item is passed to Disputes & claims
