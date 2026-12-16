# id: pt:catalog/specification/team-risk-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/team-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting; pt:catalog/policy/team-manages-its-own-key-person-dependency
# sources: mgmt:catalog/contract/enterprise-risk-register (guarantees 2 and 4),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5),
#          ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position, stage 1),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-028),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-030)
# Decided but not yet specified: the cycle is quarterly, the report due within 15 working days of quarter end (P-32);
# the report's content and what a team risk is (P-40, P-22); which role records the consensus (R-26, R-34); a new risk
# between quarters (pt5-044). See capabilities/team-risk-reporting.md, Open questions 1, 2, 4 and 9.
Feature: Team risk reporting
  Assembling the team's one risk report for each cycle, agreeing it by consensus and sending it to Enterprise risk.

  Scenario: The team's report is sent once the team has agreed it by consensus
    Given a reporting cycle for enterprise risk has opened
    And a team risk report has been assembled from the team's financial risks, vendor risk results and key-person dependency
    When the team has agreed the report by consensus
    Then the report is sent to the enterprise risk register
    And the report says that it comes from the Product Team
    And nobody outside the team has approved it

  Scenario: A drafted report reports nothing until the team has agreed it
    Given a team risk report has been drafted
    When the team has not agreed it by consensus
    Then nothing is sent to Enterprise risk
    And the enterprise risk position rests on nothing in the draft

  Scenario: One report is given each cycle and says no risk when there is none
    Given a reporting cycle for enterprise risk has opened
    And the team has found no risk to its product, budget or work
    When the team agrees the report for the cycle
    Then one report is sent to Enterprise risk
    And it says "no risk"

  Scenario: The financial risks reach Enterprise risk only through the team's report
    Given the team's financial risks have been identified and approved in Financial risk reporting
    When the reporting cycle's report is assembled
    Then the financial risks are an input to the team's report
    And they are not sent to Enterprise risk on their own

  Scenario: A team vendor's risk result is an input and is approved by nobody outside the team
    Given the team has made its own supplier risk result for a vendor of its own
    When the reporting cycle's report is assembled
    Then the vendor's risk result is an input to the team's report
    And Procurement does not approve it

  Scenario: The financial-risk input stands on the Team finance steward's approval alone
    Given the Team finance steward has approved the financial risk report
    When the reporting cycle's report is assembled
    Then the team's consensus is not asked again on that input
    And the team's consensus approves the whole report before it is sent

  Scenario: Delivery risk and AI-agent risk are periodic inputs
    Given the team holds a delivery risk from DevOps and an AI-agent risk from production AI agent oversight in SRE
    When the reporting cycle's report is assembled
    Then both are inputs to the team's report, passed through Project management
    And what the periodic report holds is not fixed by this specification

  Scenario: The key-person dependency is an aggregate input
    Given a residual key-person dependency has been tracked in Product succession & continuity
    When the reporting cycle's report is assembled
    Then the dependency is an input as an aggregate with no personal data

  Scenario: An event-driven report keeps its own route
    Given a customer data loss, an AI-agent incident or an emergency has been reported to Enterprise risk when it happened
    When the reporting cycle's report is assembled
    Then the report does not carry it in place of its own route

  Scenario: A report names no member
    Given a risk to the product rests on a single member
    When the team risk report is drafted
    Then the report names the responsibility or the work without cover
    And the report names no member and holds no fact about one person

  Scenario: Reporting decides nothing and changes no budget, plan or TMLU
    Given the team's risks have been reported to the Management Team
    When the report is read as a decision on a risk, the budget, the plan or a TMLU
    Then nothing is decided by the report
    And assessment against the risk appetite stays in Enterprise risk
