# id: pt:catalog/specification/member-selection-and-hiring
# status: draft
# steward: TBD
# capability: pt:capability/member-selection-and-hiring
# rules: pt:catalog/policy/team-selects-its-own-members, pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md ("What the team decides, and what is reserved"; Management domain, "Membership & hiring");
#          ontologies/business-support/domain-models/domain-map.md ("Candidate screening support");
#          ontologies/management/domain-models/domain-map.md (Human Resources: "Hiring decisions stay with the teams")
# Not specified because undecided: the content of corporate personnel and budget procedures (they bind at intake only
#          once published as conditions; steward survey, Management 2); what AI may do in comparing candidates. (Decided 4 December 2026: the Management Team makes the offer, in
#          Talent acquisition, and may decline a selected hire only where a published condition of employment is not met.)
#          Also undecided: how facilitation and escalation work, what happens if the team still cannot reach consensus
#          after the matter has returned to it, and whether the team may keep looking instead.
# Decided 5 December 2026 (ontologies/management/domain-models/domain-map.md, Decisions from review): the need is not
#          agreed by a consensus decision of its own; the only consensus before selection is the one to open the vacancy.
#          No budget confirmation is a condition of the selection or of the hand-over (the budget check is the team's own).
# Decided 5 December 2026: a selection the team cannot reach by consensus goes to Business Support's consensus
#          facilitation first, then to the Management Team; the outcome is not the team's selection, it only returns
#          the matter to the team, and nobody is handed over for employment on it alone.
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 1 to 4):
#          the selection is never delegated to one member; a decline at intake or a withdrawal returns to selection,
#          then to sourcing if no candidate is left; the hand-over triggers a direct transfer of the applicant record
#          from Candidate screening support to Human Resources; Business Support takes no part in the selection, and
#          any reference check is part of the team's selection.
# Common versions this capability fills: mgmt:catalog/specification/common-member-selection and
#          mgmt:catalog/specification/common-hiring-within-corporate-procedures.
Feature: Member selection and hiring
  Selecting and hiring new members within corporate personnel and budget procedures.

  Background:
    Given a Product Team
    And a vacancy the team agreed by consensus to open, opened within corporate hiring procedures for a published role

  Scenario: The team selects its new member
    Given the team has interviewed the candidates
    When the team reaches consensus on one candidate
    Then that candidate is the team's selection
    And the Membership coordinator hands the selected hire over to the Management Team for employment

  Scenario: The hiring decision stays with the team after preliminary screening
    Given the team asked the Business Support Team for preliminary screening of candidates
    And the Candidate screener has returned the screened candidates to the team
    When the team reaches consensus on a candidate
    Then the selection is the team's decision
    And the screening result does not decide it

  Scenario: Nobody is selected without consensus
    Given the team has interviewed the candidates
    When the team does not reach consensus on any candidate
    Then no candidate is selected
    And no hire is handed over to the Management Team

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team
    Given the team has interviewed the candidates
    And the team has not reached consensus on any candidate
    When the team cannot settle the selection on its own
    Then the matter goes first to the Business Support Team's consensus facilitation
    And a matter that stays unresolved after that is escalated to the Management Team
    And no candidate is selected meanwhile

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: The outcome of an escalation is not the team's selection
    Given the team has interviewed the candidates
    And the team has not reached consensus on any candidate
    And the selection has gone through consensus facilitation and escalation
    When the escalation gives its direction
    Then the matter returns to the team
    And no candidate is the team's selection on the outcome of the escalation alone
    And no hire is handed over to the Management Team until the team itself reaches consensus on a candidate

  Scenario: Selection by the team does not itself employ the person
    Given the team has selected a candidate by consensus
    When the selected hire has been handed over
    Then the employment agreement is handled in the Management Team
    And the person is a member of the team once employed by Durion

  # Steward survey, Management 1 (7 December 2026).
  Scenario: The selection is never delegated to one member
    Given the team has interviewed the candidates
    When one member, the Membership coordinator included, names a candidate on the team's behalf
    Then that candidate is not the team's selection
    And no hire is handed over until the team reaches consensus on a candidate

  # Steward survey, Management 4 (7 December 2026).
  Scenario: A reference check is part of the team's selection
    Given the team has interviewed the candidates
    When the team checks a candidate's references
    Then the reference check is part of the team's own selection
    And no Business Support role takes part in the selection

  # Steward survey, Management 2 (7 December 2026).
  Scenario: A hire declined at intake or withdrawn returns to the selection
    Given the team has handed a selected hire over to the Management Team
    When the hire is declined at intake on a published condition of employment, or the selected person withdraws
    Then the hiring returns to the team's selection among the remaining candidates
    And if no candidate is left, it returns to sourcing candidates

  # Steward survey, Management 3 (7 December 2026).
  Scenario: The hand-over triggers the transfer of the applicant record
    Given the team has selected a candidate by consensus
    When the Membership coordinator hands the selected hire over to the Management Team
    Then the hand-over carries the selected person's identity and the vacancy, and no applicant record
    And the hand-over triggers a direct transfer of that person's applicant record from Candidate screening support to Human Resources
