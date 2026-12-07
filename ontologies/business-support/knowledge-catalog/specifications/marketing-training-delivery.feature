# id: bss:catalog/specification/marketing-training-delivery
# status: draft
# steward: TBD
# capability: bss:capability/marketing-training-delivery
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
# Roles named here are candidate roles from the graph; none is agreed.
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

  Scenario: Training that is not approved is not delivered
    Given marketing training has been drafted or revised
    And the marketing and analytics trainer has not approved it
    When a team takes the marketing training
    Then the team receives only the last approved training
    And the draft is not among it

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

  Scenario: Business Support trains and does not produce the team's marketing
    Given a team's members have received marketing training
    When Business Support is asked to produce the team's marketing or the Management Team's corporate communications
    Then Business Support declines
    And the team still holds the training and the methods
