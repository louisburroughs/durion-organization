# id: bss:catalog/specification/escalation-to-management-team
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-consensus-steward
# capability: bss:capability/escalation-to-management-team
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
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
#          CONFIRMATIONS points 6 and 16),
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (The Board, E-0 to E-3,
#          10 December 2026: facilitation, then the Management Team decides; its decision binds except on a hiring
#          decision; the team's consensus steward sends and records; the team never goes to the board of directors itself.
#          Replaces Strategy & Governance 6, pt2-039 and C-32 as far as they concern this.)
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-059, bss4-060)
# Not specified because undecided: what makes an issue one that cannot wait.
# See Open questions in capabilities/escalation-to-management-team.md.
Feature: Escalation to Management Team
  Taking an issue the Business Support Team cannot resolve by consensus to the Management Team for resolution,
  and referring to it an issue that crosses teams or cannot wait for consensus.

  Scenario: An issue the team cannot resolve by consensus is taken to the Management Team
    Given the Business Support Team has sought consensus on an issue and has not reached it
    And consensus facilitation has been tried on it and consensus is still not reached
    And the team's members judge that consensus has failed
    When the Business Support consensus steward takes the issue to the Management Team
    Then the issue is with the Management Team for a decision
    And the issue stays undecided in the team
    And no vote or tie-breaker settles it

  Scenario: A hiring decision is escalated only after consensus facilitation
    Given the Business Support Team has not reached consensus on one of its own hiring decisions
    And consensus facilitation has not been tried on it
    When the hiring decision is to be taken to the Management Team
    Then it is not escalated
    And it goes to consensus facilitation first

  # The Board, E-2 (10 December 2026); K-03 and K-04 (input, not direction).
  Scenario: The Management Team's decision on a hiring decision is input
    Given a hiring decision of the Business Support Team has been escalated to the Management Team
    When the Management Team gives its decision
    Then the decision is input to the team and the matter goes back to the team
    And the hiring decision is the team's only when the team itself has reached consensus on it
    And no vacancy is opened and nobody is handed over for employment on the outcome alone

  # Management Strategy & Governance 7; open register 2, pt2-039 (10 December 2026).
  Scenario: A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation
    Given the Business Support Team has not reached consensus on a matter that is not a hiring decision
    And direct discussion and consensus facilitation have not both been tried on it
    When the matter is to be taken to the Management Team
    Then it is not escalated
    And it stays undecided in the team

  # Management Strategy & Governance 7; The Board, P-17 and E-3 (10 December 2026).
  Scenario: Any member may escalate once facilitation has failed
    Given consensus facilitation has been tried on a matter and consensus is still not reached
    When one member of the Business Support Team calls for the matter to be escalated
    Then the Business Support consensus steward sends the matter to the Management Team for a decision
    And it stays undecided in the team

  # The Board, E-2 and E-3 (10 December 2026); replaces Strategy & Governance 6 and pt2-039 on this point.
  Scenario: The Management Team's decision binds the team on any other matter
    Given a matter of the Business Support Team that is not a hiring decision has been escalated
    When the Management Team gives its decision
    Then the decision binds the team
    And the Business Support consensus steward records it as the Management Team's decision, not as what the team decided

  # The Board, E-0 and E-3 (10 December 2026).
  Scenario: The team does not send a matter to the board of directors
    Given the Management Team has given its decision on a matter the Business Support Team escalated
    When a member of the team wants to take the matter further
    Then nothing is sent from the team to the board of directors
    And the board of directors weighs in only when the Management Team cannot reach consensus, recorded on the Management side

  # Fourth open register, bss4-059 (consent; closes C17 and C54); K-03, K-04, K-07.
  Scenario: The board's answer on the Management Team's referral is recorded as such
    Given the Management Team could not agree on a matter the Business Support Team escalated and referred it to the board of directors
    When the board's answer comes back to the team on the row that carries the Management Team's decision back
    Then the Business Support consensus steward records it as "The board's answer, given on the Management Team's referral"
    And it is kept apart from the team's own consensus and never recorded as what the team decided
    And on a hiring decision it is input and the matter goes back to the team

  # Fourth open register, bss4-060 (consent).
  Scenario: A risk that cannot wait for the next quarterly risk report is referred as a possible emergency
    Given the Business Support Team finds a new risk between quarterly risk reports
    And the risk cannot wait for the next report
    When the team acts on it
    Then it is referred to Enterprise risk as a possible emergency
    And it is not sent as a separate team risk report

  @proposed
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
