# id: bss:catalog/specification/legal-obligation-tracking
# status: draft
# steward: TBD
# capability: bss:capability/legal-obligation-tracking
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges,
#          bss:journey/legal-obligation-tracking and bss:journey/contract-template-upkeep),
#          ontologies/business-support/domain-models/context-map.md (section 1, "regulatory terms" and
#          "legal requirements"; Management Team, "obligations"),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review: legal advice by a
#          third-party expert service),
#          mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        mgmt:catalog/policy/obligations-published-once-for-every-domain,
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: the view and the published obligations register differ; what the view is
# beside the register; how a change in the law comes to be known; a US state not recorded as involved; the
# outside service cannot deliver; hand-overs to Security policy & risk, Marketing methods & training and
# Standards (no context-map row). See Open questions in capabilities/legal-obligation-tracking.md.
Feature: Legal obligation tracking
  A current view of the legal obligations that bind Durion is kept and exchanged with the Management Team's
  compliance owner.

  Scenario: A change in the law is taken into the view and passed to Compliance
    Given a law, regulation or binding obligation affecting Durion has been enacted, amended or newly applies
    And the third-party expert service has said whether and how it binds Durion
    When the Regulatory advisor has approved the change to the view
    Then the view of the legal obligations that bind Durion is current
    And the changed obligation names the jurisdiction it comes from
    And the Management Team's Compliance has been told of the new or changed obligation and where it comes from

  Scenario: A change to the view stands only after the Regulatory advisor has approved it
    Given the third-party expert service has returned its assessment of a change in the law
    And the Regulatory advisor has not approved the change to the view
    When anyone relies on the view
    Then the view does not hold the change
    And nothing has been passed to Compliance, Privacy & data protection or Contract support as a changed obligation

  Scenario: Tracking does not publish or change the obligations register
    Given the Regulatory advisor has approved a change to the view
    When the obligations register is read
    Then the register holds only what Compliance has published
    And the change is in the register only once Compliance has published a new version

  Scenario: Legal requirements for privacy go to Privacy & data protection, where privacy requirements are set
    Given the Regulatory advisor has approved a change to the view
    And the change is a requirement of privacy law
    When the change is passed on
    Then Privacy & data protection has the legal requirement and the jurisdiction it comes from
    And no privacy requirement has been set or published by the tracking

  Scenario: Changes in the law are collected for the upkeep of contract templates and change no template
    Given a review of the contract templates falls due, or the law or an obligation has changed
    When the approved changes to the view are collected for the review
    Then Contract support has the regulatory terms the templates must carry
    And no template or clause has been changed by the tracking
