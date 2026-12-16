# id: bss:catalog/specification/analytics-training-delivery
# status: accepted
# version: 1.0.0
# steward: bss:role/marketing-analytics-trainer
# capability: bss:capability/analytics-training-delivery
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
# The notice period (90 days, P-02) and the review point (yearly, early if unused for six months, P-03) are
# policy content The Board set in the third open register; the apply was confirmed (CONFIRMATIONS-3.md).
# Roles named here are roles from the graph, accepted in approval round 4a.
Feature: Analytics training delivery
  Team members are trained in the shared analytics methods and reporting
  standards they need, so that Product Teams and the Management Team
  produce and interpret their own analysis.

  Scenario: Approved analytics training is delivered to the requesting team
    Given a team has asked for analytics training
    And the analytics methods steward has approved the training's method content
    And the marketing and analytics trainer has approved the training for delivery
    When the training is delivered
    Then the requesting team members have received training in the analytics methods and reporting standards they need
    And the team's analysis stays the team's own work

  @proposed
  Scenario: Training whose method content is not approved is not delivered
    Given analytics training has been drafted or revised
    And the analytics methods steward has not approved its method content
    When the training is to be delivered
    Then it is not delivered
    And the last approved training stays the one teams take

  Scenario: Only a count of participants is recorded
    Given approved analytics training has been delivered in a session
    When the delivery is recorded
    Then the count of participants per team for the session is recorded in Business analytics methods & training
    And no participant is named

  @proposed
  Scenario: Training that is not approved is not delivered
    Given analytics training has been drafted or revised
    And the marketing and analytics trainer has not approved it
    When a team takes the analytics training
    Then the team receives only the last approved training
    And the draft is not among it

  Scenario: Management Team members are trained and produce their own analysis
    Given the Management Team has asked for analytics training for market intelligence or performance measurement
    When its members have received the training
    Then the Management Team gathers its own market intelligence and sets its own corporate performance measures with the shared methods
    And Business Support sets no goal, measure or target for it

  Scenario: Helping teams report to a clarified standard leaves their numbers with them
    Given a reporting standard has been clarified after teams reported the same measure differently
    When the teams concerned are trained to report to the clarified standard
    Then the teams correct their own figures if they need to
    And Business Support neither judges nor corrects the teams' numbers

  @proposed
  Scenario: At the scheduled review the training offer is marked to keep, revise or retire
    Given the scheduled review point has been reached
    And usage and satisfaction evidence has been gathered
    And the marketing and analytics trainer has supplied the delivery evidence for the offer
    When the analytics methods steward proposes and approves the marks
    Then the analytics training offer is marked to keep, to revise or to retire
    And training marked to revise stays available as last approved until a revised release is approved
    And training marked to retire stays readable, marked retired, for 90 days after the retirement is approved
    And Service catalog & service levels receives all three marks

  Scenario: A retired training offer goes to the archive after its notice period
    Given the analytics training offer was marked to retire at an approved review
    And 90 days have passed since the retirement was approved
    When a team looks for the training
    Then the offer is not presented as approved training
    And the offer is in the archive

  Scenario: An archived training offer can be read for reference
    Given a retired analytics training offer is in the archive
    When a team asks to read the archived offer
    Then the team can read it without a request or an approval
    And it is marked "archived: for reference, not for new work"
    And it shows its retirement date and, where one exists, the offer that replaced it
    And it is not presented as approved training to take

  Scenario: The analytics methods steward sets the training offer's review date
    Given an analytics training offer is published
    When the analytics methods steward records its review date, one year from publication
    Then the marketing and analytics trainer contributes the delivery evidence for the review
    And the steward brings the date forward when usage reports show no use for six months

  Scenario: Business Support trains and does not produce the team's analysis
    Given a team's members have received analytics training
    When Business Support is asked to produce the team's analysis or to choose its goals and targets
    Then Business Support declines
    And the team still holds the training and the methods
