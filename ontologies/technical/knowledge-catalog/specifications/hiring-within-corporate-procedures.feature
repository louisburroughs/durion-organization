# id: tech:catalog/specification/hiring-within-corporate-procedures
# status: accepted
# version: 1.0.0
# steward: tech:role/membership-coordinator
# capability: tech:capability/hiring-within-corporate-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/hire-approval-on-published-conditions,
#        mgmt:catalog/policy/published-roles-and-base-pay
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, "Membership & hiring");
#          ontologies/technical/domain-models/journey-map.md ("Hiring a Technical Team member", stage 7);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stage 1);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 December 2026: hire approval; who makes the offer;
#          5 December 2026: no budget confirmation; the outcome of an escalation only returns the matter to the team);
#          ontologies/technical/knowledge-graph/graph.yaml (the capability's mode reason and its relates_to edges);
#          mgmt:catalog/specification/common-hiring-within-corporate-procedures (the common version of the slot this capability fills);
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), CONFIRMATIONS-3.md (K-03, K-04)
# Not specified because undecided: a hire that does not fit corporate personnel and budget procedures (not yet defined);
#          what the team does when a hire is declined at intake or the selected person withdraws; sourcing of candidates.
#          See Open questions in the capability entry.
# Decided 5 December 2026: there is no budget confirmation. The budget check is the team's own check at stage 2 of the
#          journey, a check and not an approval; it is not part of this capability and is no condition of the hand-over.
#          The scenario "The budget for the hire is confirmed" was removed, and the budget step of the hand-over scenario.
# Decided 5 December 2026: the outcome of consensus facilitation and escalation is not the team's selection; it only
#          returns the matter to the team, and nobody is handed over for employment on it alone.
Feature: Hiring within corporate procedures
  Hiring selected members in line with corporate personnel and budget procedures.

  @proposed
  Scenario: The selected hire is handed over for employment
    Given the Technical Team has selected a person by consensus for a published role
    When the Membership coordinator approves the hand-over
    Then the selected hire is handed over to the Management Team for employment

  @proposed
  Scenario: No hire proceeds without the Membership coordinator's approval
    Given the hand-over of a selected hire has been prepared
    When the Membership coordinator has not approved it
    Then no hire is handed over to the Management Team

  Scenario: Nobody is handed over whom the team has not selected
    Given the Technical Team has not selected a person
    When a hire is prepared for hand-over
    Then no hire is handed over to the Management Team
    And the choice of person remains the team's decision

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: Nobody is handed over on the outcome of an escalation alone
    Given the Technical Team has not reached consensus on any candidate
    And the selection has gone through consensus facilitation and escalation
    And the Management Team's decision has come back to the team as input (K-03)
    When a hire is prepared for hand-over
    Then no hire is handed over to the Management Team
    And a hire is handed over only when the team itself has reached consensus on a candidate

  Scenario: The team's side of hiring neither makes the offer nor employs the person
    Given the selected hire has been handed over
    When the hire proceeds
    Then the offer of employment is made by the Management Team on the team's selection
    And the employment agreement is handled in the Management Team
