# id: bss:catalog/specification/screened-shortlist-handover
# status: draft
# steward: TBD
# capability: bss:capability/screened-shortlist-handover
# Roles named here are candidate roles from the graph; none is agreed.
Feature: Screened shortlist handover
  Screened candidates are passed to the requesting team with the reasons each
  one passed the filter. The hiring decision is the team's.

  Scenario: The requesting team receives the screened candidates with reasons
    Given a team has asked Business Support to screen candidates for its open role
    And the candidates for the role have been filtered
    When the screened candidates are handed over
    Then the requesting team holds the screened candidates
    And for each of them the reasons it passed the filter

  Scenario: The handover does not decide who is hired
    Given the screened candidates have been handed over to the requesting team
    When the team selects the person it will hire
    Then the selection is the team's own decision
    And Business Support has neither selected a candidate nor rejected one on the team's behalf

  Scenario: The handover carries nothing from a background check
    Given a team has asked for preliminary screening of its candidates
    When the screened candidates are handed over with reasons
    Then no reason rests on a background check
    And no result of a background check is handed over
