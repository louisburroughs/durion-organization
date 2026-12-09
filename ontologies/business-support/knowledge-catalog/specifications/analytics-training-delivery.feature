# id: bss:catalog/specification/analytics-training-delivery
# status: draft
# steward: TBD
# capability: bss:capability/analytics-training-delivery
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089)
# No scenario states how long a retired training offer stays readable: the notice period is not recorded.
# Roles named here are candidate roles from the graph; none is agreed.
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

  Scenario: At the scheduled review the training offer is marked to keep, revise or retire
    Given the scheduled review point has been reached
    And usage and satisfaction evidence has been gathered
    When the analytics methods steward approves the proposed marks
    Then the analytics training offer is marked to keep, to revise or to retire
    And training marked to revise stays available as last approved until a revised release is approved
    And training marked to retire stays readable, marked retired, for a notice period
    And Service catalog & service levels receives all three marks

  Scenario: Business Support trains and does not produce the team's analysis
    Given a team's members have received analytics training
    When Business Support is asked to produce the team's analysis or to choose its goals and targets
    Then Business Support declines
    And the team still holds the training and the methods
