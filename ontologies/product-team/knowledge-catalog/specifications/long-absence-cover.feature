# id: pt:catalog/specification/long-absence-cover
# status: accepted
# version: 1.0.0
# steward: pt:role/tmlu-steward
# capability: pt:capability/long-absence-cover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting, pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review, "Where does a team member's
#          long absence sit?"; Management domain, "Responsibilities & TMLUs");
#          ontologies/product-team/domain-models/journey-map.md ("Covering a member's long absence");
#          ontologies/management/domain-models/journey-map.md ("Supporting an employee through a long absence", stage 3);
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason of the capability; candidates);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 16: the hand-back on return
#          sits here; on non-return the cover stands until the team reallocates by consensus)
# Not specified because undecided: whether the member tells the team directly, what length makes an absence long,
#          whether cover changes a TMLU, how a partial or contested hand-back is agreed, what passes to Product
#          succession & continuity.
# Decided (Management Human Resources 16; open register mgmt-079, pt-097; conflict 9): Payroll & benefits tells the
#          team the fact of the absence only; cover stands on the covering member's agreement, and a disagreement
#          goes to the team.
Feature: Long-absence cover
  Reallocating an absent member's responsibilities and planning cover when a
  member is away for a long period.

  Background:
    Given a Product Team that allocates its own responsibilities
    And the team knows that a member is, or is expected to be, on long absence

  Scenario: An absent member's responsibility is covered by a colleague who agrees to take it on
    Given a responsibility held by the absent member
    When a colleague agrees to take the responsibility on for the absence
    Then the responsibility is covered by that colleague
    And the changed commitments are available for replanning the team's work

  Scenario: No cover is arranged without the colleague's agreement
    Given a cover plan that proposes a colleague for one of the absent member's responsibilities
    When the colleague has not agreed to take the responsibility on
    Then the responsibility is not covered by that colleague
    And the cover already agreed for other responsibilities stands

  Scenario: A responsibility nobody present covers is brought to the team's decision
    Given a responsibility of the absent member that no present member agrees to take on
    When the TMLU steward surfaces it
    Then the responsibility is brought to the team for a collective decision
    And what the team does about it is decided by consensus, not by the cover plan

  Scenario: The team covers the responsibilities and does not administer the leave
    Given the absent member's leave is administered in Payroll & benefits
    When the team plans cover for the absence
    Then the absent member's responsibilities are reallocated in the team
    And the team neither administers the leave nor holds the reason for the absence

  Scenario: Responsibilities are handed back when the member returns
    Given the absent member's responsibilities are covered by colleagues
    When the member returns from the long absence
    Then the responsibilities are handed back to the member
    And the cover ends

  # Steward survey, Management 16 (7 December 2026).
  Scenario: The cover stands when the member does not return
    Given the absent member's responsibilities are covered by colleagues
    And the team learns that the member will not return
    When the team has not yet decided by consensus how the responsibilities are reallocated
    Then the cover stands
    And the cover ends only when the team has reallocated the responsibilities by consensus
