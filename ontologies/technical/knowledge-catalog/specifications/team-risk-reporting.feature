# id: tech:catalog/specification/team-risk-reporting
# status: draft
# steward: TBD
# capability: tech:capability/team-risk-reporting
# sources: ontologies/technical/domain-models/domain-map.md (Team Management; Project management),
#          ontologies/technical/domain-models/journey-map.md (Reporting the team's own risks),
#          ontologies/management/domain-models/domain-map.md (Enterprise risk),
#          ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position),
#          mgmt:catalog/contract/enterprise-risk-register (guarantees 2 and 4),
#          tech:catalog/capability/technical-risk-reporting,
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
# rules: none in a catalog (see "Rules it depends on" in the entry)
# Fourth open register: what a team risk is (P-22) and when reporting happens (quarterly, within
# 15 working days of quarter end; P-32, P-40) are drafts from The Board's answers; risk insight back
# is mgmt:event/risk-insight-sharing/risk-insight-issued (mgmt4-041).
# Not covered, because undecided: a cross-domain contract for the report;
# a new risk between quarters;
# (the team agrees the report by consensus first: decided, open register tech-068); a breached
# sandbox isolation; a dependency on a single member; one report or
# two with Technical risk reporting; what comes back from the Management Team.
# See Open questions in capabilities/team-risk-reporting.md.
Feature: Team risk reporting

  Scenario: The team's risks are reported to the Management Team once the report is approved
    Given a reporting period for enterprise risk has opened
    And a team risk report has been drafted from the Technical Team's work, commitments and budget
    When the Work coordinator approves the report
    Then the team's risks are reported to the Management Team, in Enterprise risk
    And the report is in the Technical Team's own terms, not in the enterprise risk taxonomy

  Scenario: The team agrees its risk report by consensus before it is sent
    Given a team risk report has been drafted
    And the Work coordinator has approved the draft
    When the team has not agreed the report by consensus
    Then nothing is reported to the Management Team
    And once the team has agreed it, one approved report is sent for the cycle

  Scenario: A drafted report reports nothing until the Work coordinator has approved it
    Given a team risk report has been drafted
    When the Work coordinator has not approved the report
    Then nothing is reported to the Management Team
    And the enterprise risk position rests on nothing in the drafted report

  Scenario: Reporting agrees no treatment and changes no plan
    Given a team risk report has been approved and the Management Team has it
    When the report is given
    Then no treatment of any risk is agreed by the report
    And the Technical Team's work plan, its members' TMLUs and its operating budget are unchanged by the report

  Scenario: Technical risk found in architecture decisions is not reported as team risk
    Given a recorded architecture decision shows a technical risk
    When a team risk report is drafted
    Then the technical risk is not reported in the team risk report
    And reporting it stays with Technical risk reporting, in Architecture decision practice (ADRs)

  Scenario: A team risk report names no member
    Given a risk to the team's work rests on one member's commitment
    When a team risk report is drafted
    Then the report names the work or the commitment at risk
    And the report names no member

  Scenario: A gap replanning did not close is taken in as a team risk
    Given something the team's plan counts on cannot be met in time
    And Team work planning has replanned and a gap remains
    When the gap is reported to Team risk reporting
    Then it is taken in as a risk to the team's work
    And Team risk reporting does not decide what gives way

  Scenario: One approved report is given each cycle, saying no risk when there is none
    Given a reporting period for enterprise risk has opened
    And the team has found no risk to its work, commitments or budget
    When the Work coordinator approves the report for the cycle
    Then one approved report is given to the Management Team, in Enterprise risk
    And it says "no risk"
    And a report that finds risk carries the team's residual key-person dependency and continuity input, naming no member

  # Draft: The Board, P-22 and P-40 (fourth open register); P-32 (open register 3)
  Scenario: Each risk is stated in the team's own words and rated, and the report is sent within 15 working days of quarter end
    Given a quarter has ended
    And the team has found something that may or may not happen and would harm its ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams
    When the team risk report is drafted
    Then the risk is stated in the team's own words under P-32's headings
    And it is rated low, medium or high for likelihood and for harm
    And once the team has agreed the report by consensus, recorded by the Consensus facilitator, the Work coordinator sends it within 15 working days of quarter end

  # Fourth open register, mgmt4-041
  Scenario: Risk insight from Enterprise risk is taken in, not obeyed
    Given Enterprise risk shares insight that concerns the risks the Technical Team reported
    When the insight is received
    Then it is kept in Project management for the team's next report and its own treatment of risks
    And the team's work plan, its members' TMLUs and its operating budget are unchanged by it
