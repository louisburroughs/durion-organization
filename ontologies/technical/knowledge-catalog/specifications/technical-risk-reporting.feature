# id: tech:catalog/specification/technical-risk-reporting
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/technical-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Architecture decision practice (ADRs); scope
#          decisions "Architecture & platform services" and "Security, identity & compliance"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "technical risk"),
#          ontologies/management/domain-models/context-map.md (Technical Team, Enterprise risk),
#          ontologies/management/domain-models/domain-map.md (Enterprise risk),
#          ontologies/technical/domain-models/journey-map.md (Reporting technical risk found in architecture
#          decisions),
#          ontologies/management/domain-models/journey-map.md (Reviewing the product portfolio)
# rules: none in a catalog (see "Rules it depends on" in the entry)
# Not covered, because undecided: a risk the Technical Team sees in a Product Team's own decisions; whose
# recorded decisions are read; what a technical risk is and how it is described for the enterprise risk
# register; when reporting happens; a reliability risk; risk from a gap in the standards with no recorded
# decision behind it; what the security risk assessment asks of this capability; what comes back from the
# Management Team.
# See Open questions in capabilities/technical-risk-reporting.md.
Feature: Technical risk reporting

  Scenario: A technical risk found in recorded architecture decisions is reported to the Management Team once the report is approved
    Given a recorded architecture decision, or a pattern across several, shows a technical risk
    And a technical risk report has been drafted
    When the Reference architect approves the report
    Then the technical risk is reported to the Management Team, in Enterprise risk
    And the Enterprise risk officer can take the technical risk into the enterprise risk register

  @proposed
  Scenario: A drafted report reports nothing until the Reference architect has approved it
    Given a technical risk report has been drafted
    When the Reference architect has not approved the report
    Then nothing is reported to the Management Team
    And no risk signal for the review of the product portfolio rests on the drafted report

  Scenario: Reporting decides no treatment and changes no architecture decision
    Given a technical risk report has been approved and the Management Team has it
    When the risk is assessed
    Then the treatment of the risk is decided by the Management Team
    And no architecture decision of any team is changed by the report

  Scenario: A security risk is not reported as technical risk
    Given a recorded architecture decision shows a security risk
    When a technical risk report is drafted
    Then the security risk is not reported to the Management Team as technical risk
    And reporting security risk stays with the Business Support Team
