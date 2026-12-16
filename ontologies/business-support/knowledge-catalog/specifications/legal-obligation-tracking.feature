# id: bss:catalog/specification/legal-obligation-tracking
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/legal-obligation-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges,
#          bss:journey/legal-obligation-tracking and bss:journey/contract-template-upkeep),
#          ontologies/business-support/domain-models/context-map.md (section 1, "regulatory terms" and
#          "legal requirements"; Management Team, "obligations"),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review: legal advice by a
#          third-party expert service),
#          mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        mgmt:catalog/policy/obligations-published-once-for-every-domain,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Decided 7 December 2026 (Legal 14): Compliance's obligations register is the single source; this capability
# watches the law and passes changes to Compliance, and keeps no view of its own.
# Not covered, because undecided: which sources are watched and how often; a US state not recorded as involved;
# the outside service cannot deliver. See Open questions in capabilities/legal-obligation-tracking.md.
Feature: Legal obligation tracking
  The law is watched for changes that bind Durion, and each change is passed to the Management Team's
  Compliance, whose obligations register is the single source.

  @proposed
  Scenario: A change in the law is assessed and passed to Compliance
    Given a law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies
    And the third-party expert service has said whether and how it binds Durion
    When the Regulatory advisor has approved the assessment
    Then the Management Team's Compliance has been told of the new or changed obligation and where it comes from
    And the change names the jurisdiction it comes from

  Scenario: An assessment is passed on only after the Regulatory advisor has approved it
    Given the third-party expert service has returned its assessment of a change in the law
    And the Regulatory advisor has not approved it
    When anyone looks for the change
    Then nothing has been passed to Compliance or Contract support as a changed obligation

  Scenario: Tracking keeps no view or register of its own
    Given the Regulatory advisor has approved an assessment and passed it to Compliance
    When the obligations that bind Durion are read
    Then they are read from Compliance's obligations register
    And the change is there only once Compliance has updated the register
    And any mandatory change for teams is declared by Compliance, not by the tracking

  Scenario: A change in privacy law reaches Privacy & data protection through the register
    Given the Regulatory advisor has approved the assessment of a change in privacy law
    When the change is passed on
    Then it goes to Compliance
    And Privacy & data protection reads it from the obligations register
    And no privacy requirement has been set or published by the tracking

  Scenario: A template carrying regulatory terms waits for the assessment of the law change behind it
    Given a law change touches the regulatory terms a standard contract template carries
    When the Regulatory advisor has approved the assessment
    Then Contract support has the assessment for the template
    And no template or clause has been changed by the tracking

  Scenario: An obligation binds whether or not advice was asked
    Given Compliance has recorded an obligation in the obligations register
    When a team has not asked Legal for advice on it
    Then the obligation still binds the team
    And advice on it is given only when a team asks
