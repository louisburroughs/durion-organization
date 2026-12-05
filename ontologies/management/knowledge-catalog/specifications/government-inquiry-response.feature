# id: mgmt:catalog/specification/government-inquiry-response
# status: draft
# steward: TBD
# capability: mgmt:capability/government-inquiry-response
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from
#          review, who leads a government inquiry or audit; who may request a legal hold),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/government-inquiry-response),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/compliance-leads-every-government-inquiry,
#        bss:catalog/policy/who-may-request-a-legal-hold,
#        mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: the line between a routine notice and an inquiry or audit; who instructs
# outside counsel for an inquiry; who agrees a penalty or settlement with an agency; the release of the
# legal hold; when an inquiry becomes litigation; facts the subject's owner does not supply or disputes.
# See Open questions in capabilities/government-inquiry-response.md.
Feature: Government inquiry response

  Scenario: An inquiry on any subject is led in Compliance as the single point of contact
    Given a notice from a government agency opens an inquiry or audit
    And the subject of the inquiry is kept in another subdomain
    When the notice reaches Compliance
    Then the inquiry is recorded in Compliance
    And the Compliance officer is the corporation's single point of contact with the agency
    And the subdomain that knows the subject is not the contact

  Scenario: Facts and records come from the subdomain that knows the subject
    Given an inquiry is recorded in Compliance
    When the Compliance officer asks the subdomain that knows the subject for facts and records
    Then the facts and records the response uses are those that subdomain supplied
    And nothing is stated to the agency that no subdomain supplied

  Scenario: A legal hold is requested directly from Records management & retention
    Given an inquiry is recorded in Compliance
    And the inquiry makes it necessary to preserve records
    When the Compliance officer requests a legal hold
    Then the legal hold request goes directly to Records management & retention
    And what the hold covers is set there, not in Compliance

  Scenario: A need for a legal hold in Tax & statutory filings is requested through Compliance
    Given Tax & statutory filings has made known the need for a legal hold
    When the Compliance officer requests the legal hold on its behalf
    Then the legal hold request reaches Records management & retention as a request from Compliance

  Scenario: A response goes to the agency only from the single point of contact
    Given an inquiry is recorded in Compliance
    And a response has been drafted from the facts and records supplied
    And the response has passed Compliance's check of what leaves the company
    When the Compliance officer decides that the response is given
    Then the response is given to the agency by the single point of contact
    And the response is recorded with the inquiry
