# id: bss:catalog/specification/marketing-training-delivery
# status: accepted
# version: 1.0.0
# steward: bss:role/marketing-analytics-trainer
# capability: bss:capability/marketing-training-delivery
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
# The notice period (90 days, P-02) and the review point (yearly, early if unused for six months, P-03) are
# policy content The Board set in the third open register; the apply was confirmed (CONFIRMATIONS-3.md).
# Roles named here are roles from the graph, accepted in approval round 4a.
Feature: Marketing training delivery
  Team members are trained in the shared marketing methods they need, so
  that Product Teams and the Management Team run their own marketing.

  Scenario: Approved marketing training is delivered to the requesting team
    Given a team has asked for marketing training
    And the marketing methods steward has approved the training's method content
    And the marketing and analytics trainer has approved the training for delivery
    When the training is delivered
    Then the requesting team members have received training in the marketing methods they need
    And the team's marketing stays the team's own work

  @proposed
  Scenario: Training whose method content is not approved is not delivered
    Given marketing training has been drafted or revised
    And the marketing methods steward has not approved its method content
    When the training is to be delivered
    Then it is not delivered
    And the last approved training stays the one teams take

  Scenario: Only a count of participants is recorded
    Given approved marketing training has been delivered in a session
    When the delivery is recorded
    Then the count of participants per team for the session is recorded in Marketing methods & training
    And no participant is named

  Scenario: The corporate brand's usage rules are taught as advice
    Given the corporate brand's usage rules have not been approved as a standard
    When marketing training refers to them
    Then the training teaches them as advice
    And no team's marketing is conditioned on them

  @proposed
  Scenario: Training that is not approved is not delivered
    Given marketing training has been drafted or revised
    And the marketing and analytics trainer has not approved it
    When a team takes the marketing training
    Then the team receives only the last approved training
    And the draft is not among it

  @proposed
  Scenario: Only approved shared marketing methods are taught as shared methods
    Given a marketing method has been drafted
    And the marketing methods steward has not approved it
    When marketing training is designed
    Then the draft method is not taught as a shared marketing method

  Scenario: Management Team members are trained and produce their own corporate communications
    Given the Management Team has asked for marketing training for its corporate communications
    When its members have received the training
    Then the Management Team prepares its corporate communications itself with the shared methods
    And the corporate brand and corporate communications stay with the Management Team

  @proposed
  Scenario: At the scheduled review the training offer is marked to keep, revise or retire
    Given the scheduled review point has been reached
    And usage and satisfaction evidence has been gathered
    And the marketing and analytics trainer has supplied the delivery evidence for the offer
    When the marketing methods steward proposes and approves the marks
    Then the marketing training offer is marked to keep, to revise or to retire
    And training marked to revise stays available as last approved until a revised release is approved
    And training marked to retire stays readable, marked retired, for 90 days after the retirement is approved
    And Service catalog & service levels receives all three marks

  Scenario: A retired training offer goes to the archive after its notice period
    Given the marketing training offer was marked to retire at an approved review
    And 90 days have passed since the retirement was approved
    When a team looks for the training
    Then the offer is not presented as approved training
    And the offer is in the archive

  Scenario: An archived training offer can be read for reference
    Given a retired marketing training offer is in the archive
    When a team asks to read the archived offer
    Then the team can read it without a request or an approval
    And it is marked "archived: for reference, not for new work"
    And it shows its retirement date and, where one exists, the offer that replaced it
    And it is not presented as approved training to take

  Scenario: The marketing methods steward sets the training offer's review date
    Given a marketing training offer is published
    When the marketing methods steward records its review date, one year from publication
    Then the marketing and analytics trainer contributes the delivery evidence for the review
    And the steward brings the date forward when usage reports show no use for six months

  Scenario: Business Support trains and does not produce the team's marketing
    Given a team's members have received marketing training
    When Business Support is asked to produce the team's marketing or the Management Team's corporate communications
    Then Business Support declines
    And the team still holds the training and the methods
