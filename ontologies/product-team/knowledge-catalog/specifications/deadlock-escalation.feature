# id: pt:catalog/specification/deadlock-escalation
# status: draft
# steward: TBD
# capability: pt:capability/deadlock-escalation
# rules: pt:catalog/invariant/consensus-not-voting, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/deadlock-escalation: description, mode
#          and mode reason); ontologies/product-team/domain-models/domain-map.md (Management, Consensus decisions &
#          escalation); ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          ontologies/management/domain-models/journey-map.md ("Resolving a team's deadlock", stage 3);
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, "What is shared on
#          escalation?"); pt:catalog/contract/consensus-decision-making (guarantee 8);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10: a TMLU review or direct
#          renegotiation comes before an unfulfilled commitment is escalated; coaching is never a condition);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7: direct
#          discussion and consensus facilitation come before escalation; any member may escalate once facilitation
#          has failed), carried through 10 December 2026 (open-register-2/CONFIRMATIONS.md, point 16)
# Not specified because undecided: what an escalation holds; what happens when the team resolves the issue itself
#          after escalating. See Open questions in capabilities/deadlock-escalation.md.
Feature: Deadlock escalation
  Taking an issue that stays unresolved after direct discussion, renegotiation, facilitation and conflict coaching
  to the Management Team.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the team has sought consensus on a matter and has not reached it
    And Business Support's consensus facilitation has been tried and consensus is still not reached
    And a member of the team has decided to escalate the unresolved issue
    When the Team governance liaison submits the escalation to the Management Team
    Then the issue is with Governance for resolution
    And the issue stays undecided in the team
    And no vote or tie-breaker settles it

  Scenario: A hiring decision is escalated only after consensus facilitation
    Given the team has not reached consensus on opening a vacancy or on selecting a candidate
    And Business Support's consensus facilitation has not been tried on it
    When the hiring decision is to be taken to the Management Team
    Then it is not escalated
    And it goes to Business Support's consensus facilitation first

  # Management decisions steward survey, Strategy & Governance 7.
  Scenario: Any member may escalate a matter once consensus facilitation has failed
    Given the team has not reached consensus on a matter that is not a reserved matter
    And Business Support's consensus facilitation has been tried and consensus is still not reached
    When one member of the team decides to escalate the matter
    Then the matter is taken to the Management Team
    And it stays undecided in the team

  Scenario: The outcome of an escalated hiring decision returns the matter to the team
    Given a hiring decision of the team has been escalated to the Management Team
    When the Management Team gives its outcome
    Then the outcome is routed back to the team as direction
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  # Management decisions steward survey, Strategy & Governance 6; open register 2, pt2-039.
  Scenario: The outcome on a matter other than a hiring decision returns the matter to the team
    Given a matter of the team that is not a hiring decision and not a reserved matter has been escalated
    When the Management Team gives its outcome
    Then the outcome is routed back to the team as direction
    And the matter is a decision of the team only when the team itself has reached consensus on it

  Scenario: A drafted escalation is not an escalation
    Given an AI agent has assembled the record of steps already taken and drafted the escalation
    And no member of the team has decided to escalate
    When the draft is ready
    Then nothing is taken to the Management Team

  Scenario: The escalation names the steps taken and never the content of coaching
    Given the team has used Business Support's coaching on the unresolved issue
    When the record of steps already taken is assembled for the escalation
    Then it states which steps were taken
    And it holds nothing that was said in coaching

  # Steward survey, Management 10 (7 December 2026).
  Scenario: An unfulfilled commitment is escalated only after a TMLU review or renegotiation
    Given a member has not fulfilled a commitment in their TMLU
    And no TMLU review or direct renegotiation of the commitment has been held
    When the team is to escalate the matter to the Management Team
    Then it is not escalated
    And the team holds a TMLU review or renegotiates the commitment directly first
    And Business Support's conflict coaching is offered but is not required first
