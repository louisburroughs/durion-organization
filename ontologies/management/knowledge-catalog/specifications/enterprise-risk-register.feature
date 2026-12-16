# id: mgmt:catalog/specification/enterprise-risk-register
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/enterprise-risk-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Enterprise risk; Organizational well-being;
#          Decisions from review on the customer data loss report and AI agents' risk),
#          ontologies/management/domain-models/context-map.md (All domains to Risk & Compliance),
#          ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029, tech-068),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-076),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, bss4-060, mgmt4-041,
#          mgmt4-048),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, P-22),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02)
# rules: none in the catalog; the context-map pattern and the decisions above
# Not covered, because undecided: anything the taxonomy holds beyond its six categories, and where it is published;
# what the review afterwards tests and what happens to an entry found wrong; what the register summary for the
# portfolio review holds and how often.
# See Open questions in capabilities/enterprise-risk-register.md.
Feature: Enterprise risk register

  # Third open register, P-32 (mgmt3-076): policy content The Board set, draft.
  Scenario: A team report that does not come is marked not reported and blocks nothing
    Given a quarter has ended
    And a team's risk report for that quarter has not arrived within 15 working days
    When the due date is reached
    Then the team is reminded that its report is due
    And if 10 more working days pass with no report the register marks the team "not reported" for that quarter
    And the mark is not recorded as "no risk"
    And nothing the team does waits for the report or is blocked by its absence

  Scenario: A risk reported in a domain's own terms is recorded in the enterprise risk taxonomy
    Given a domain or team reports a risk in its own terms
    When the report is taken into the enterprise risk register
    Then the risk is recorded in the enterprise risk taxonomy
    And the report is kept as the domain or team gave it
    And the domain or team has not had to adopt the risk taxonomy

  @proposed
  Scenario: What was recorded is reviewed afterwards by the Enterprise risk officer
    Given a reported risk has been recorded in the register
    When the Enterprise risk officer reviews the register
    Then the entry is shown as reviewed

  Scenario: People risk is recorded in aggregate only
    Given people risk is reported to Enterprise risk
    When the report holds a fact about one person
    Then nothing about that person is recorded in the register

  Scenario: A Product Team's report of its own AI agents' risk is recorded as its other product risk is
    Given a Product Team reports the risk from its own AI agents
    When the report is taken into the enterprise risk register
    Then the risk is recorded in the enterprise risk taxonomy
    And the risk stays the Product Team's to report

  Scenario: A Product Team's report after customer data loss without a security breach is recorded
    Given a Product Team has lost or corrupted customer data without a security breach
    And the team reports the actions it has taken
    When the report is taken into the enterprise risk register
    Then the event and the actions taken are in the register

  Scenario: A first report of customer data loss is recorded before the cause is confirmed and the final report joins it
    Given a Product Team has just learned that customer data was lost or corrupted
    And the cause is not yet confirmed
    When the team sends its first report to Enterprise risk
    Then the loss is recorded in the register as soon as the report arrives
    And when the team sends its final report at the end, it is recorded against the same entry

  Scenario: A security cause found later passes the case on and Enterprise risk is still told
    Given a first report of customer data loss without a security breach is recorded in the register
    When a security cause is found
    Then the entry stays in the register
    And the case passes to the security incident journey
    And Enterprise risk is still told how the case ends

  Scenario: A team's approved report for the cycle is recorded, including one that says no risk
    Given a reporting cycle is open
    And a team has approved its own risk report under its own rules
    When the team pushes the report from its Team Management
    Then the report is recorded once for that team and cycle
    And a report that says "no risk" is recorded as a report, not as a missing one
    And the team's residual key-person dependency and continuity input are recorded from that report, naming responsibilities only

  Scenario: A Product Team's vendor risk and financial risk reach the register only inside its approved team report
    Given a Product Team has a risk from its own vendor and a periodic financial risk
    When the team approves its one risk report for the cycle under its own rules
    Then the report is recorded once for that team and cycle
    And the vendor risk and the financial risk are in that report
    And no separate vendor risk report or periodic financial risk report from the team is recorded
    And no per-vendor result is produced in Enterprise risk

  Scenario: A Product Team's delivery risk and AI-agent risk join its periodic report, and an event keeps its own route
    Given a Product Team has a delivery risk and an AI-agent risk to report in the cycle
    When the team approves its one risk report for the cycle
    Then both risks are in that report as periodic inputs
    And an AI-agent incident, a customer data loss or an emergency is not held back for the report but reaches Enterprise risk over its own route

  Scenario: The Technical Team agrees its risk report by consensus before it is sent
    Given the Technical Team has a risk report for the cycle
    When the team has not yet agreed it by consensus
    Then the report is not sent to Enterprise risk
    And the report sent says so where there is no risk

  Scenario: A group too small to hide a person is recorded only as merged or withheld with its reason
    Given a contributing subdomain reports a trend about people in aggregate
    When a group in the trend is too small to hide a person
    Then the group is recorded only as merged into a larger one, or as withheld
    And when it is withheld, the reason given to Enterprise risk is recorded
    And no named health and safety or control-test evidence is recorded in the register

  Scenario: The risk of an accepted exception is entered in the register
    Given a team's exception to an approved standard has been accepted in Standards
    When the risk of the exception is reported from Standards to Enterprise risk
    Then the risk is recorded in the enterprise risk taxonomy
    And the report is kept as Standards gave it

  Scenario: The risk entry of an exception is closed or reassessed when the exception lapses
    Given the risk of an exception to an approved standard is in the register
    When the exception reaches its end date and is reviewed at lapse
    Then the risk entry is closed if the exception ends
    And the risk entry is reassessed if the exception is renewed or turned into a change to the standard

  # Fourth open register, mgmt4-040 (option B) and bss4-060.
  Scenario: A second report for the same quarter is declined and the first stands
    Given a team's report for the quarter is recorded in the register
    When a second periodic report from the same team for the same quarter arrives
    Then it is declined with mgmt.declined.team-risk-report-already-received
    And the first report stands and nothing is overwritten
    And a correction is recorded only as a note on the first report

  Scenario: A new risk between quarters waits for the next report unless it cannot wait
    Given a team finds a new risk between two quarterly reports
    When the risk can wait
    Then it reaches the register in the next quarterly report, under "changes since the last report"
    But when it cannot wait it reaches Enterprise risk as a referral of a possible emergency
