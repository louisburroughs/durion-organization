# id: mgmt:catalog/specification/certification-and-external-audits
# status: accepted
# version: 1.0.0
# steward: mgmt:role/standards-steward
# capability: mgmt:capability/certification-and-external-audits
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Standards: "Only approved
#          standards bind teams"), ontologies/management/domain-models/context-map.md (Standards &
#          certification bodies and Standards, "Certifications, audits"), ontologies/management/domain-models/
#          journey-map.md (Gaining and keeping a certification, stages 2 and 4; Testing controls and closing
#          shortfalls, stage 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3, Shared Operations 7,
#          Risk & Compliance 9)
# The review of evidence by the Standards steward rests on the capability's candidate mode and provider
# (AI-assisted, third-party; the graph: "a Durion role holder works closely with them, with AI gathering the
# evidence"). It is not a recorded decision.
# Not covered, because undecided: a cross-domain contract for the findings row to Compliance;
# who signs the engagement; a body that does not take the audit or does not give an outcome.
# See Open questions in capabilities/certification-and-external-audits.md.
Feature: Certification and external audits

  @proposed
  Scenario: An audit that falls due is handed to the certification body
    Given Durion holds a certification
    And a surveillance or renewal audit of it falls due
    When the Standards steward hands the audit to the certification body
    Then the audit is recorded in Standards as handed over to that body
    And the audit itself is the certification body's work

  @proposed
  Scenario: Evidence gathered with AI help is handed over only after the Standards steward has reviewed it
    Given evidence for a certification audit has been gathered with AI help
    And the Standards steward has not reviewed it
    When the evidence is to be handed to the certification body
    Then nothing is handed to the certification body

  Scenario: A certification stands as gained or kept only on the certification body's outcome
    Given an audit has been handed to a certification body
    When the body gives its outcome of the audit
    Then the outcome and its findings are recorded in Standards as coming from the certification body
    And the certification stands as gained or kept only if the body's outcome says so

  Scenario: A certification's requirements bind no team until approved as a standard
    Given Durion seeks or holds a certification
    When a requirement of the certification is to bind a team
    Then it binds no team unless it has been approved as a standard in Standards

  Scenario: The audit's findings go to Compliance
    Given a certification body has given its outcome with findings
    When the findings are to be followed up
    Then they go to Compliance for control remediation follow-up
    And they are not handled as shortfalls in Standards

  Scenario: A refusal or a loss of a certification goes to Compliance
    Given a certification body has refused a certification or Durion has lost one
    When the refusal or the loss is to be followed up
    Then it reaches Compliance as a shortfall that starts remediation and a retest

  Scenario: The Management Team decides which certifications to pursue on Standards' proposal
    Given Standards proposes a certification for Durion to pursue
    When the Management Team decides
    Then the certification is pursued only on that decision
    And Standards deals with the certification body, not Compliance

  Scenario: The certification body is bought in Procurement
    Given Durion seeks a certification
    When a certification body is to be engaged
    Then it is chosen and bought in Procurement, which holds the contract
