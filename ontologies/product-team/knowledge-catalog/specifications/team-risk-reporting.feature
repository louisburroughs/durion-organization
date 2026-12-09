# id: pt:catalog/specification/team-risk-reporting
# status: draft
# steward: TBD
# capability: pt:capability/team-risk-reporting
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/contract/enterprise-risk-register (guarantees 2 and 4)
# sources: ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5),
#          ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position, stage 1)
# Not specified because undecided: the cycle's length and the report's content (Enterprise risk's policy content);
# what a team risk is; which role records the consensus. See Open questions in capabilities/team-risk-reporting.md.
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

  Scenario: An event-driven report keeps its own route
    Given a customer data loss or an emergency has been reported to Enterprise risk when it happened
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
