# id: bss:catalog/specification/non-hire-record-disposal
# status: accepted
# version: 1.0.0
# steward: bss:role/candidate-screener
# capability: bss:capability/non-hire-record-disposal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# The retention period is The Board's policy answer P-18 (third open register, 10 December 2026; draft): 2 years from the end of the hiring.
# When retention starts follows bss3-027 (third open register): on the team's hiring-ended event, whatever its reason.
# sources: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-027, P-18); ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2); ontologies/business-support/domain-models/domain-map.md (Decisions from review: how far legal holds and the retention schedule reach)
Feature: Non-hire record disposal
  The records of candidates who were not hired are kept for the period the
  retention schedule sets and then disposed of in an evidenced way.

  Scenario: Records of candidates who were not hired are disposed of when retention ends
    Given a Product Team's hiring has ended
    And Candidate screening support holds records of candidates who were not hired
    When the period the retention schedule sets for those records has passed
    Then the records are disposed of
    And there is evidence of the disposal

  Scenario: Retention starts when the hiring has ended, whatever the reason
    Given Candidate screening support holds records of candidates who were not hired
    When the team's notice that its hiring has ended arrives, with its reason
    Then the retention of those records starts on that notice
    And it starts the same way when the hiring was given up with nobody selected
    And it never starts before the team's consensus to end the hiring is in its decision record

  Scenario: Records are kept 2 years from the end of the hiring
    Given a team's hiring has ended
    And Candidate screening support holds records of candidates who were not hired
    When 2 years have passed since the hiring ended
    And no legal hold covers the records
    Then the records are due for disposal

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
