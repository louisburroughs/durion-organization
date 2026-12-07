# id: bss:catalog/specification/breach-notification
# status: draft
# steward: TBD
# capability: bss:capability/breach-notification
# sources: ontologies/business-support/domain-models/domain-map.md (Privacy & data protection),
#          ontologies/business-support/domain-models/context-map.md (breach notification triggers),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, outside
#          communications during a declared emergency), ontologies/business-support/domain-models/
#          journey-map.md (Advising a team when a vendor fails to deliver, stage 2; Notifying a personal
#          data breach, trigger and outcome), graph node bss:capability/breach-notification
#          (description, mode, provider and mode reason, relates_to edges, candidate);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 7)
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

  Scenario: Outside expertise assesses and the Privacy officer decides
    Given the incident's facts and scope have been handed over
    When the outside legal expertise has assessed whether notice duties apply
    Then the Privacy officer decides whether Durion notifies
    And the outside assessment alone is not the decision

  Scenario: A decision not to notify is recorded with its reasons
    Given the Privacy officer decides that no notification duty is triggered
    When the decision is made
    Then it is recorded with its reasons

  Scenario: In a declared emergency an outside notice is approved in Brand & corporate communications
    Given the breach is part of an emergency the Management Team has declared
    When a notice to an authority or to affected people is prepared
    Then what is said outside is coordinated and approved in Brand & corporate communications
    And no notice leaves without that approval
