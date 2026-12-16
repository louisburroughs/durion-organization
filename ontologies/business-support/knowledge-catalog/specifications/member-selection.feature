# id: bss:catalog/specification/member-selection
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/member-selection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, bss:catalog/policy/screening-is-advisory,
#        mgmt:catalog/policy/hire-approval-on-published-conditions,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Consensus decisions & escalation";
#          People Enablement: "Candidate screening support"; Decisions from review: background check, 4 December 2026);
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 5 to 7);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer, 4 December 2026)
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1, Team Management 3)
# Not specified because undecided: Governance's conflict-of-interest rule (a member's personal
#          stake in a candidate, settled in part by K-24 and P-40); lawful selection criteria and what AI may do. See Open questions in capabilities/member-selection.md.
# Decided 7 December 2026 (steward survey, Team Management 3): the team interviews and selects by consensus, the member
#          who screened takes part as an ordinary member, and only the team hands its selected hire over.
# Decided 5 December 2026 (Management domain map, Decisions from review): a selection the team cannot reach by consensus
#          goes to Business Support's consensus facilitation first, then by escalation to the Management Team; the outcome
#          only returns the matter to the team and is not its selection. Not specified because undecided: whether the team
#          may keep looking or give up the vacancy instead; what happens if the team still cannot reach consensus after the
#          matter has returned to it.
Feature: Member selection
  Choosing who joins the Business Support Team, with the team making the selection decision.

  Background:
    Given a vacancy of the Business Support Team opened within corporate hiring procedures for a published role
    And candidates for the vacancy

  Scenario: The team selects its new member
    Given the team has interviewed the candidates
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And the Business Support membership coordinator records the selection
    And the selection passes to Hiring under corporate procedures

  Scenario: A screening result does not decide the selection
    Given the team asked for preliminary screening of the candidates
    And the Candidate screener has handed the screened candidates back to the team
    When the team reaches consensus on a candidate
    Then the selection is the team's decision
    And the screening result does not decide it

  # Steward survey, Team Management 3 (7 December 2026).
  Scenario: The member who screened takes part as an ordinary member
    Given a member of the team screened the candidates in Candidate screening support
    When the team interviews the candidates and seeks consensus on one of them
    Then that member takes part in the interviews and the selection like any other member
    And the screening that member did does not decide the selection

  # Steward survey, Team Management 1 (7 December 2026).
  Scenario: The candidates come from application intake whether or not screening was asked for
    Given the team did not ask for preliminary screening
    When the team takes up the candidates for its vacancy
    Then the candidates are those received in application intake, with an applicant record from their first application
    And no screening result is among them

  Scenario: Nobody is selected without consensus
    Given the team has considered the candidates
    When the team does not reach consensus on any candidate
    Then no candidate is selected
    And no selection passes to Hiring under corporate procedures

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team
    Given the team has considered the candidates
    And the team has not reached consensus on any candidate
    When the team cannot settle the selection on its own
    Then the matter goes first to the Business Support Team's consensus facilitation
    And a matter that stays unresolved after that is escalated to the Management Team
    And no candidate is selected on it

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: The outcome of an escalation is not the team's selection
    Given the team has not reached consensus on any candidate
    And the matter has gone through consensus facilitation and escalation
    When the escalation gives its outcome, which on a hiring decision is input (K-03)
    Then the matter returns to the team
    And the input is not the team's selection
    And no selection passes to Hiring under corporate procedures until the team itself reaches consensus on a candidate

  Scenario: Selection by the team does not offer or employ
    Given the team has selected a candidate by consensus
    When the selection is recorded
    Then the team makes no offer of employment
    And the offer of employment and the hire approval are the Management Team's
