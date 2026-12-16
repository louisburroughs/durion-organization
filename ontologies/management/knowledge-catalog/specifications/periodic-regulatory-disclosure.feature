# id: mgmt:catalog/specification/periodic-regulatory-disclosure
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/periodic-regulatory-disclosure
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Existing investor relations; Governance; Decisions
#          from review, legal advice from a third-party expert service; degree of automation),
#          ontologies/management/domain-models/context-map.md (Securities regulators, "Periodic disclosures";
#          Governance to Existing investor relations; Accounting & financial reporting to Existing investor
#          relations; the disclosure gate),
#          ontologies/management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md,
#          ontologies/management/domain-models/journey-map.md (Reporting to investors and shareholders, stage 5),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode, provider and roles)
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
# Not covered, because undecided: whether any periodic disclosure is due, which and when (parked as policy
# content); who signs. See Open questions in capabilities/periodic-regulatory-disclosure.md.
Feature: Periodic regulatory disclosure

  Scenario: Existing investor relations submits once outside counsel has prepared and the gate has cleared
    Given outside counsel has prepared a periodic disclosure
    And the compliance gate has cleared it
    And the Investor relations officer has approved it
    When it is submitted
    Then it is submitted from Existing investor relations to the securities regulators

  Scenario: A regulator inquiry about a disclosure goes to Compliance
    Given a securities regulator questions a periodic disclosure
    When the inquiry reaches Existing investor relations
    Then it is not answered here
    And the response is led from Compliance

  Scenario: A periodic disclosure is submitted to the securities regulators once the Investor relations officer has approved it
    Given a periodic disclosure to the securities regulators is due
    And the outside securities service has handed back the prepared disclosure
    And the disclosure has passed the disclosure gate
    When the Investor relations officer approves the prepared disclosure
    Then the approved disclosure is submitted to the securities regulators

  @proposed
  Scenario: A prepared disclosure is not submitted until it is approved
    Given the outside securities service has handed back the prepared disclosure
    And the Investor relations officer has not approved it
    When submission is asked for
    Then nothing is submitted to the securities regulators

  Scenario: A disclosure that has not passed the disclosure gate is not submitted
    Given the Investor relations officer has approved the prepared disclosure
    And the disclosure has not passed the disclosure gate
    When submission is asked for
    Then nothing is submitted to the securities regulators

  Scenario: The financial content of a disclosure comes from Accounting & financial reporting
    Given a periodic disclosure needs financial content
    When the outside securities service is instructed to prepare the disclosure
    Then the financial content handed over is what Accounting & financial reporting supplied
    And no financial figure is made up to complete the disclosure

  @proposed
  Scenario: A declined disclosure does not stand
    Given the outside securities service has handed back the prepared disclosure
    When the Investor relations officer declines the prepared disclosure
    Then the prepared disclosure does not stand
    And nothing is submitted to the securities regulators
