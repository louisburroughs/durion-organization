# id: bss:catalog/specification/member-selection
# status: draft
# steward: TBD
# capability: bss:capability/member-selection
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, bss:catalog/policy/screening-is-advisory,
#        mgmt:catalog/policy/hire-approval-on-published-conditions,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Consensus decisions & escalation";
#          People Enablement: "Candidate screening support"; Decisions from review: background check, 4 December 2026);
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 5 to 7);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer, 4 December 2026)
# Not specified because undecided: what the team does when it reaches no consensus on a candidate; a member's personal
#          stake in a candidate; screening of the team's own candidates by a member of the team; whether the team interviews;
#          lawful selection criteria and what AI may do. See Open questions in capabilities/member-selection.md.
Feature: Member selection
  Choosing who joins the Business Support Team, with the team making the selection decision.

  Background:
    Given a vacancy of the Business Support Team opened within corporate hiring procedures for a published role
    And candidates for the vacancy

  Scenario: The team selects its new member
    Given the team has considered the candidates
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

  Scenario: Nobody is selected without consensus
    Given the team has considered the candidates
    When the team does not reach consensus on any candidate
    Then no candidate is selected
    And no selection passes to Hiring under corporate procedures

  Scenario: Selection by the team does not offer or employ
    Given the team has selected a candidate by consensus
    When the selection is recorded
    Then the team makes no offer of employment
    And the offer of employment and the hire approval are the Management Team's
