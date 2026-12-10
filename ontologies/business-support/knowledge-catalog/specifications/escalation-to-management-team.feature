# id: bss:catalog/specification/escalation-to-management-team
# status: draft
# steward: TBD
# capability: bss:capability/escalation-to-management-team
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/contract/common-consensus-decision-making (guarantee 8);
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management, Consensus decisions & escalation;
#          Decisions from review: "What is shared on escalation?", "Does Business Support lead emergencies that cross
#          teams?", and the row of 5 December 2026 on the team's own hiring decisions),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026),
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/business-support/domain-models/journey-map.md (unresolved-issue-escalation),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6: the team's own
#          disagreement is facilitated by a Coaching & Advice member not party to it),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6 and 7),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 4: any member may escalate
#          once facilitation has failed, so no persistent-deadlock criteria are needed; open register 2,
#          CONFIRMATIONS points 6 and 16)
# Not specified because undecided: by which link an emergency referral leaves this subdomain and what makes an
# issue one that cannot wait.
# See Open questions in capabilities/escalation-to-management-team.md.
Feature: Escalation to Management Team
  Taking an issue the Business Support Team cannot resolve by consensus to the Management Team for resolution,
  and referring to it an issue that crosses teams or cannot wait for consensus.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the Business Support Team has sought consensus on an issue and has not reached it
    And the team's members judge that consensus has failed
    When the Business Support consensus steward takes the issue to the Management Team
    Then the issue is with Governance for resolution
    And the issue stays undecided in the team
    And no vote or tie-breaker settles it

  Scenario: A hiring decision is escalated only after consensus facilitation
    Given the Business Support Team has not reached consensus on one of its own hiring decisions
    And consensus facilitation has not been tried on it
    When the hiring decision is to be taken to the Management Team
    Then it is not escalated
    And it goes to consensus facilitation first

  Scenario: The outcome of an escalated hiring decision returns the matter to the team
    Given a hiring decision of the Business Support Team has been escalated to the Management Team
    When the Management Team gives its outcome
    Then the outcome is direction to the team
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  # Management Strategy & Governance 7; open register 2, pt2-039 (10 December 2026).
  Scenario: A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation
    Given the Business Support Team has not reached consensus on a matter that is not a hiring decision
    And direct discussion and consensus facilitation have not both been tried on it
    When the matter is to be taken to the Management Team
    Then it is not escalated
    And it stays undecided in the team

  # Management Strategy & Governance 7.
  Scenario: Any member may escalate once facilitation has failed
    Given consensus facilitation has been tried on a matter and consensus is still not reached
    When one member of the Business Support Team takes the matter to the Management Team
    Then the matter is with Governance for resolution
    And it stays undecided in the team

  # Management Strategy & Governance 6; open register 2, pt2-039.
  Scenario: The outcome on any other matter returns it to the team
    Given a matter of the Business Support Team that is not a hiring decision and not a reserved matter has been escalated
    When the Management Team gives its outcome
    Then the outcome is direction that returns the matter to the team
    And the matter is decided only when the team itself has reached consensus on it

  # Open register 2, pt2-039; Technical decisions-steward-survey.md, Team Management 3.
  Scenario: A matter the team still cannot agree after an escalation goes to The Board
    Given an escalated matter has been returned to the Business Support Team with direction
    And the team still cannot reach consensus on it
    When the matter is taken further
    Then it goes to The Board with each member's position
    And no vote or tie-breaker in the team settles it

  Scenario: A drafted escalation record is not an escalation and holds no coaching content
    Given an AI agent has drafted the escalation record from the steps already taken
    And the team's members have not judged that consensus has failed
    When the draft is ready
    Then nothing is taken to the Management Team
    And the draft names the steps already taken and nothing that was said in coaching

  Scenario: An emergency that crosses teams is referred, not led, by the team
    Given the Business Support Team has an issue that crosses teams or cannot wait for consensus
    When the issue is referred to the Management Team
    Then the Management Team declares and coordinates the emergency and makes the binding decisions
    And the Business Support Team declares no emergency that crosses teams itself
