# id: bss:catalog/specification/vendor-security-requirements-guidance
# status: draft
# steward: TBD
# capability: bss:capability/vendor-security-requirements-guidance
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and "Funding"),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; row "vendor security requirements"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/vendor-security-check, outcome),
#          bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements (Permitted interactions),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12; People Enablement 10; Legal 3; bss-041)
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle.
# The check is held in Security policy & risk by Vendor security requirements, which signs off the result (Legal 3;
# open register bss-041). The second scenario still names the Vendor security liaison as approver; whether it changes
# or is removed is listed for the steward (contract open question 1).
# No scenario covers which evidence is acceptable, how the security check and the privacy impact check combine, or a
# team that is not a Product Team: each is an open question in the capability entry.
Feature: Vendor security requirements guidance
  Explains the security requirements vendors must meet and helps a team check a vendor against them.
  The team decides what to do about the vendor; the guidance never becomes a purchase decision.

  Background:
    Given security requirements that vendors must meet are published

  Scenario: A team is told which published requirements apply to a vendor and what they ask
    Given a team is considering a vendor
    When the team asks which security requirements the vendor must meet
    Then the team receives an explanation of the published requirements that apply
    And the explanation states those requirements as published
    And no security requirement is set, changed or waived by the explanation

  Scenario: The result of a vendor check reaches the team only once it is approved
    Given a team has asked for help checking a vendor against the requirements
    And the team has provided the vendor's evidence
    When the vendor's evidence has been checked against the published requirements
    Then the result reaches the team only after the Vendor security liaison has approved it
    And the result says which published requirements the evidence meets and what is missing

  Scenario: A result is not a purchase decision
    Given a team has received an approved result of a vendor check
    When the team decides what to do about the vendor
    Then the decision is the team's own
    And no vendor is chosen or refused, no order is placed and no payment is made by the Business Support Team
    And no charge for the check is made to the team

  Scenario: Privacy requirements are not set or checked by this guidance
    Given the vendor will handle personal data
    When the vendor is checked against the vendor security requirements
    Then the result covers the published vendor security requirements only
    And the privacy requirements remain those published in Privacy & data protection

  Scenario: The data classification sets which requirements apply
    Given the data the vendor will handle has a classification
    When the team asks which security requirements the vendor must meet
    Then the requirements explained are those the classification makes apply

  Scenario: The check comes before the team's choice
    Given a team has asked for help checking a vendor it is considering
    When the result of the check is approved
    Then the result reaches the team before it chooses the vendor

  Scenario: A recruiting partner who handles personal data is engaged only after the check
    Given a recruiting partner the team would engage will handle personal data
    And the owning team has accepted no risk in writing and no exception is recorded in Security policy & risk
    When the vendor security check of the partner is not met
    Then the partner is not engaged
    And another partner is sought

  Scenario: A recruiting partner who fails the check is engaged only on a written risk acceptance or a recorded exception
    Given a recruiting partner the team would engage will handle personal data
    And the vendor security check of the partner is not met
    When the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk
    Then the partner may be engaged
    And no risk above appetite is accepted by anyone

  Scenario: A vendor that does not meet a requirement is a risk the owning team handles
    Given a team has received an approved result of a vendor check
    And the result says the vendor does not meet a published requirement
    When the owning team decides what to do about the vendor
    Then the team handles the risk by an exception recorded in Security policy & risk, a compensating control, or not buying
    And no risk above appetite is accepted by anyone
    And the guidance chooses none of these for the team

  Scenario: A changed requirement starts a re-check of a recruiting partner
    Given a recruiting partner who handles personal data has been checked
    When a vendor security requirement that applies to the partner changes
    Then the partner is checked again against the changed requirement
