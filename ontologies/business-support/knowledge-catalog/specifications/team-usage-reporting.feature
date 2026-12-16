# id: bss:catalog/specification/team-usage-reporting
# status: accepted
# version: 1.0.0
# steward: bss:role/service-demand-analyst
# capability: bss:capability/team-usage-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Funding),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 3; rows
#          "service usage" and "usage reports"),
#          ontologies/product-team/domain-models/context-map.md (row "usage reports"),
#          ontologies/business-support/domain-models/journey-map.md (Reporting service usage to teams;
#          Reviewing team capacity against demand, stages 1 and 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-045; P-15; R-09,
#          The Board, 10 December 2026),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-056, bss4-057;
#          fourth open register, 11 December 2026),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-16, R-01;
#          fifth open register, The Board, 11 December 2026)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging
# Not covered, because undecided: the reporting period; a team with no usage in the period; the number
# of periods after which a merged confidential-service line is withheld; the plain-language summary.
# See Open questions in capabilities/team-usage-reporting.md.
Feature: Team usage reporting

  Scenario: A team's usage report is drawn from its recorded service usage
    Given a Product Team's requests for Business Support services have been recorded as service usage
    When the team's usage report is issued
    Then the usage report shows what the team requested and used of Business Support's services
    And it rests on the recorded service usage only

  Scenario: The usage report reaches the team it is about
    Given a Product Team's usage report has been issued
    When the Team finance steward of that team asks for the usage report
    Then the usage report is available to read beside the team's own budget and P&L
    And the team is asked to approve nothing

  Scenario: A usage report is never a basis for charging a team
    Given a usage report shows what a team used of Business Support's services
    When the usage report is asked for as a basis for charging the team
    Then it is not provided for that purpose
    And no team is charged for its use of Business Support services

  Scenario: Coaching and TMLU content does not appear in a usage report
    Given a team has used coaching services
    When the team's usage report is issued
    Then the usage report carries no content of any coaching
    And it carries no content of any TMLU

  Scenario: Every team receives a usage report
    Given the requests of a Product Team, the Technical Team, the Management Team or the Business Support Team have been recorded as service usage
    When usage reports are issued for a reporting period
    Then each of those teams has a usage report of its own

  Scenario: Every team may read every team's usage report
    Given a team's usage report has been issued
    When a role of another team asks for that usage report
    Then the usage report is available to read
    And nobody is asked to approve anything

  Scenario: A usage report counts per team and per service and names no one
    Given a team's requests have been recorded as service usage
    When the team's usage report is issued
    Then the usage report counts the team's usage per service
    And it names no individual

  Scenario: Each team's budget steward reads its own team's usage report
    Given the usage report of the Technical Team, the Management Team or the Business Support Team has been issued
    When that team's budget steward asks for its own team's usage report
    Then the usage report is available to read beside the team's own budget
    And the team is asked to approve nothing

  Scenario: A small team's confidential-service use is counted only in a Business Support-wide total
    Given a team has fewer than 5 members
    And the team has used a confidential service such as coaching or conflict coaching
    When the team's usage report is issued
    Then the report does not show the team's use of that confidential service
    And that use is counted only in one Business Support-wide total of confidential-service use

  Scenario: Whether a team has fewer than 5 members comes from its own Membership & hiring as yes or no
    Given a team's member count at the end of the reporting period has been given from its own Membership & hiring, as a number only with no names
    And the count was given by that team's membership role
    When the team's usage report is issued
    Then the report takes only whether the team has fewer than 5 members
    And the member count itself is not copied into the report

  Scenario: The confidential-service line is published only when it covers two or more small teams
    Given two or more teams with fewer than 5 members used a confidential service in the reporting period
    When the period's usage reports are published
    Then one line with the Business Support-wide total of confidential-service use is published with them
    And the line names no team and no person
    And its counts come from service request counts only, never from coaching records

  Scenario: A confidential-service line that would cover only one small team is merged into the next period's line
    Given only one team with fewer than 5 members used a confidential service in the reporting period
    When the period's usage reports are published
    Then no confidential-service line is published for that period
    And that use is merged into the next period's line
    And no reason is sent to Enterprise risk for the merge

  Scenario: A confidential-service line that is withheld sends its reason to Enterprise risk
    Given a merged confidential-service line still does not cover two or more teams with fewer than 5 members after the set number of periods
    When the line is withheld
    Then a reason is sent to Enterprise risk
    And the reason gives the periods and "withheld under P-15" only
    And it gives no count and names no team

  Scenario: Usage reports are to hand when Business Support compares demand with its capacity
    Given usage reports have been issued
    When the Business Support Team compares demand for its services with its capacity
    Then the Service demand analyst has the usage reports to hand beside the demand view
    And how to close any gap remains the team's decision by consensus
