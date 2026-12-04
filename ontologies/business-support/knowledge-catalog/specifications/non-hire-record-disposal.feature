# id: bss:catalog/specification/non-hire-record-disposal
# status: draft
# steward: TBD
# capability: bss:capability/non-hire-record-disposal
# Roles named here are candidate roles from the graph; none is agreed.
# The retention period is not set; no scenario states one.
Feature: Non-hire record disposal
  The records of candidates who were not hired are kept for the period the
  retention schedule sets and then disposed of in an evidenced way.

  Scenario: Records of candidates who were not hired are disposed of when retention ends
    Given a Product Team's hiring has ended
    And Candidate screening support holds records of candidates who were not hired
    When the period the retention schedule sets for those records has passed
    Then the records are disposed of
    And there is evidence of the disposal

  Scenario: Records are kept until the retention period has passed
    Given Candidate screening support holds records of candidates who were not hired
    When the period the retention schedule sets for those records has not yet passed
    Then the records are kept

  Scenario: A legal hold suspends disposal
    Given Candidate screening support holds records of candidates who were not hired
    And Records management & retention has applied a legal hold that covers those records
    When the period the retention schedule sets for those records has passed
    Then the records are not disposed of while the hold applies
    And they return to the retention schedule when the hold is lifted

  Scenario: The team carries out the rule for the records it keeps itself
    Given a Product Team keeps its own records of candidates it did not hire
    When the period the retention schedule sets for those records has passed
    Then the team disposes of the records it holds
    And the same retention schedule and legal holds apply to them
