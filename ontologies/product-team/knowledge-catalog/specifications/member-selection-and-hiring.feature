# id: pt:catalog/specification/member-selection-and-hiring
# status: draft
# steward: TBD
# capability: pt:capability/member-selection-and-hiring
# rules: pt:catalog/policy/team-selects-its-own-members, pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md ("What the team decides, and what is reserved"; Management domain, "Membership & hiring");
#          ontologies/business-support/domain-models/domain-map.md ("Candidate screening support");
#          ontologies/management/domain-models/domain-map.md (Human Resources: "Hiring decisions stay with the teams")
# Not specified because undecided: a hire that does not fit corporate personnel and budget procedures (not yet defined);
#          what AI may do in comparing candidates. (Decided 4 December 2026: the Management Team makes the offer, in
#          Talent acquisition, and may decline a selected hire only where a published condition of employment is not met.)
Feature: Member selection and hiring
  Selecting and hiring new members within corporate personnel and budget procedures.

  Background:
    Given a Product Team that has agreed by consensus that it needs a new member
    And a vacancy opened within corporate hiring procedures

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

  Scenario: Selection by the team does not itself employ the person
    Given the team has selected a candidate by consensus
    When the selected hire has been handed over
    Then the employment agreement is handled in the Management Team
    And the person is a member of the team once employed by Durion
