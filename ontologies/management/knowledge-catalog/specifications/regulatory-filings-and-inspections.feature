# id: mgmt:catalog/specification/regulatory-filings-and-inspections
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/regulatory-filings-and-inspections
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from
#          review, who leads a government inquiry or audit),
#          ontologies/management/domain-models/context-map.md (section 3, External parties),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/regulatory-filing;
#          mgmt:journey/regulatory-inspection; mgmt:journey/capital-raise, stage 6),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# A call beside Offering filings in a capital raise is covered by "Tax, statutory financial and offering filings
# are not made here" (second confirmation cycle, Q-047, 10 December 2026).
# Not covered, because undecided: the line between a routine inspection or notice and an inquiry or audit, other than for tax; who signs a filing; a filing
# that is late or rejected; content that is missing or disputed.
# See Open questions in capabilities/regulatory-filings-and-inspections.md.
Feature: Regulatory filings and inspections

  Scenario: A routine compliance filing that falls due is submitted and recorded
    Given a routine compliance filing falls due under a published obligation
    And the subdomains that hold its content have supplied it
    And the filing has passed the disclosure gate
    When the Compliance officer approves the filing
    Then the filing is submitted to the regulator or government agency
    And the filing is recorded in the history of dealings with that regulator

  Scenario: Nothing is submitted until a role holder has approved it
    Given a routine compliance filing has been prepared
    And the Compliance officer has not approved it
    When the filing is asked to be submitted
    Then the filing is not submitted

  Scenario: A notice that opens an inquiry or audit is passed to the government inquiry response
    Given a notice from a regulator or government agency has arrived
    And the notice opens an inquiry or audit
    When the notice is received in Compliance
    Then the notice is passed to the government inquiry response
    And the notice is not answered as a routine notice

  @proposed
  Scenario: Tax, statutory financial and offering filings are not made here
    Given a filing that falls due is a tax return, a statutory financial filing or an offering filing
    When the filing is brought as a routine compliance filing
    Then the filing is not prepared or submitted as a routine compliance filing
    And the one who brought it is told which subdomain keeps that filing

  Scenario: The findings of a routine inspection are passed on for follow-up
    Given a regulator or government agency has carried out a routine inspection
    When the Compliance officer approves the record of the inspection and its findings
    Then the findings are passed on for control remediation follow-up
    And the inspection is recorded in the history of dealings with that regulator

  Scenario: A health and safety report is submitted here with one approval of the whole filing
    Given a health and safety report falls due under a published obligation
    And Health and safety obligation tracking has supplied the report, identifying no person
    When the Compliance officer approves the whole filing once
    Then the report is submitted to the agency from Regulatory filings and inspections
    And no separate approval is given in Health and safety obligation tracking
    And Regulator relationship management records it and submits nothing

  Scenario: A routine question on a filed tax return stays in Tax & statutory filings
    Given a tax authority asks a routine question on a tax return already filed
    When the question reaches Compliance
    Then it is not answered here
    And it is passed to Tax & statutory filings

  Scenario: A tax assessment, enquiry or audit runs the inquiry journey
    Given a tax authority opens an assessment, an enquiry or an audit
    When the notice reaches Compliance
    Then it is passed to the government inquiry response, which leads it as the single point of contact
