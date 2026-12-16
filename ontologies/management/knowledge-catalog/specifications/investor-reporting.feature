# id: mgmt:catalog/specification/investor-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/investor-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Existing investor relations),
#          ontologies/management/domain-models/context-map.md (links into Existing investor relations; the disclosure gate),
#          ontologies/management/domain-models/journey-map.md (Holding a shareholder or investor vote, stage 5)
# Not covered, because undecided: what investors are told about a company-level transaction and when;
# what a report must contain and its dates; figures of a period that is not closed; reports that differ
# by class of investor. See Open questions in capabilities/investor-reporting.md.
# The second scenario rests on the capability's candidate mode (graph); the fourth on
# mgmt:journey/shareholder-vote, stage 5, accepted in approval round 4b.
Feature: Investor reporting

  Scenario: Investors and shareholders are reported the use of capital, portfolio progress and the financial statements
    Given the use of capital, the portfolio progress and the financial statements have been supplied
    And the report has passed the disclosure gate
    When the Investor relations officer approves the report
    Then investors and shareholders receive the report
    And the report covers the use of capital, the portfolio progress and the financial statements

  @proposed
  Scenario: A report is not delivered until a role holder has approved it
    Given a report to investors has been drafted
    When the Investor relations officer has not approved it
    Then nothing is delivered to investors or shareholders

  Scenario: Only information approved under the disclosure policy is reported
    Given a drafted report holds information that is not approved under the disclosure policy
    When the report is prepared for delivery
    Then that information is not reported
    And neither an internal plan nor the portfolio model is handed over as it stands

  Scenario: The outcome of a shareholder vote is reported to investors as recorded
    Given a shareholder or investor vote has been held
    And its outcome has been recorded in the corporate records
    When the outcome is reported to investors
    Then investors are told the outcome as it was recorded

  Scenario: Reporting changes nothing it reports on
    Given a report to investors has been delivered
    When the report is read against the books and the capital plan
    Then the books are unchanged
    And the capital plan is unchanged
