# id: bss:catalog/specification/breach-notification
# status: accepted
# version: 1.0.0
# steward: bss:role/privacy-officer
# capability: bss:capability/breach-notification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Privacy & data protection),
#          ontologies/business-support/domain-models/context-map.md (breach notification triggers),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, outside
#          communications during a declared emergency), ontologies/business-support/domain-models/
#          journey-map.md (Advising a team when a vendor fails to deliver, stage 2; Notifying a personal
#          data breach, trigger and outcome), graph node bss:capability/breach-notification
#          (description, mode, provider and mode reason, relates_to edges, candidate);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 7; Procurement Advisory 10);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        mgmt:catalog/policy/compliance-leads-every-government-inquiry,
#        bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Scope: assessing notification duties for a security or data incident at a team's vendor
# (bss:journey/vendor-failure-advice, stage 2), and the approval and delivery of notices decided on
# 7 December 2026.
# Not covered, because undecided: which jurisdictions apply; who notifies under a vendor's or a
# customer's contract; whether the disclosure gate applies; what may go to the outside expertise
# about people. No scenario states a law. See Open questions in capabilities/breach-notification.md.
Feature: Breach notification

  Scenario: The assessment starts from the triggers Security incident response hands on
    Given a security incident at a team's vendor involves, or may involve, personal data
    When Security incident response hands its facts and scope to Privacy & data protection
    Then whether the incident triggers notification duties is assessed
    And the incident itself is not investigated or contained in Privacy & data protection

  @proposed
  Scenario: Outside expertise assesses and the Privacy officer decides
    Given the incident's facts and scope have been handed over
    When the outside legal expertise has assessed whether notice duties apply
    Then the Privacy officer decides whether Durion notifies
    And the outside assessment alone is not the decision

  Scenario: A decision not to notify is recorded with its reasons
    Given the Privacy officer decides that no notification duty is triggered
    When the decision is made
    Then it is recorded with its reasons

  Scenario: In a declared emergency only public messages are approved in Brand & corporate communications
    Given the breach is part of an emergency the Management Team has declared
    When a public message about the breach is prepared
    Then it is coordinated and approved in Brand & corporate communications
    And no public message leaves without that approval

  Scenario: In a declared emergency notices to authorities and affected people stay with Privacy & data protection
    Given the breach is part of an emergency the Management Team has declared
    When a notice to an authority or to affected people is prepared
    Then it is approved in Privacy & data protection
    And it does not wait for Brand & corporate communications

  Scenario: The decision is taken on the known scope and revisited as the scope fills
    Given the facts and scope of the breach are only partly known
    When a notification deadline approaches
    Then the Privacy officer decides on the scope known at the time
    And the decision is revisited and recorded again as more of the scope becomes known

  Scenario: Notices are approved in Privacy & data protection and go to authorities on the Data protection authorities row
    Given the Privacy officer has decided that Durion notifies
    When a notice to an authority is ready
    Then it is approved in Privacy & data protection
    And it is delivered to the authority from Privacy & data protection on the Data protection authorities row

  Scenario: A later inquiry from an authority is led from Compliance
    Given a notice has gone to an authority
    When the authority follows up with an inquiry
    Then the inquiry is led from the Management Team's Compliance
    And the facts are supplied from Privacy & data protection

  Scenario: The affected team tells its customers
    Given the Privacy officer has decided that customers of a product are to be told
    When the decision is passed on
    Then it reaches the Product Team's Customer success & accounts
    And that team tells its customers

  Scenario: For a breach at a team's vendor, the team supplies the facts
    Given the breach is at a vendor whose contract a team holds
    When the notification decision is prepared
    Then the team that holds the vendor contract supplies the facts

  # Business Support steward survey, Procurement Advisory 10.
  Scenario: Vendor failure advice receives the notification decision in summary
    Given the breach is at a team's vendor
    When the notification decision is recorded
    Then a summary of the decision passes to Vendor management advice for stages 3 to 6 of vendor failure advice
    And the incident record itself is not passed on

  # Open register-2 pt2-019 (10 December 2026): the breach record shows that notification was completed.
  Scenario: The breach record shows each customer's notice delivered or failed
    Given the affected team's Customer success & accounts has delivered the approved notice to its customers
    When delivery to a customer is completed or fails
    Then "notice delivered" for that customer, or the failed delivery, is returned to Privacy & data protection
    And it is kept with the breach record
