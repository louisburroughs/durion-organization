# id: bss:catalog/specification/vendor-security-requirements-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/vendor-security-liaison
# capability: bss:capability/vendor-security-requirements-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and "Funding"),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; row "vendor security requirements"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/vendor-security-check, outcome),
#          bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements (Permitted interactions),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12; People Enablement 10; Legal 3),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100 option (a)),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27 A, C-28 A)
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/privacy-requirements-published-once-for-every-team
# Scenarios cover only what recorded sources settle.
# The check is held in Security policy & risk by Vendor security requirements, which signs off the result (Legal 3;
# open register bss-041). Since the second confirmation cycle (10 December 2026, Q-100 option (a), C-27 A) this
# capability explains and points to the check; it produces, approves and declines no result. The scenario "The result
# of a vendor check reaches the team only once it is approved" (approver the Vendor security liaison) was replaced.
# No scenario covers which evidence is acceptable, how the security check and the privacy impact check combine, or a
# team that is not a Product Team: each is an open question in the capability entry.
Feature: Vendor security requirements guidance
  Explains the security requirements vendors must meet, helps a team work out which evidence to gather, and points
  it to the vendor check held in Security policy & risk. The team decides what to do about the vendor; the guidance
  never becomes a purchase decision.

  Background:
    Given security requirements that vendors must meet are published

  Scenario: A team is told which published requirements apply to a vendor and what they ask
    Given a team is considering a vendor
    When the team asks which security requirements the vendor must meet
    Then the team receives an explanation of the published requirements that apply
    And the explanation states those requirements as published
    And no security requirement is set, changed or waived by the explanation

  Scenario: A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk
    Given a team is considering a vendor
    When the team asks whether the vendor meets the published security requirements
    Then the team is told which evidence the published requirements ask the vendor to show
    And the team is pointed to the vendor check held in Security policy & risk
    And no check result is produced, approved or declined by the guidance
    And a result is explained to the team only once it has been signed off in Security policy & risk

  Scenario: A result is not a purchase decision
    Given a team has received a signed-off result of a vendor check
    When the team decides what to do about the vendor
    Then the decision is the team's own
    And no vendor is chosen or refused, no order is placed and no payment is made by the Business Support Team
    And no charge for the check is made to the team

  Scenario: Privacy requirements are not set or checked by this guidance
    Given the vendor will handle personal data
    When the team asks which security requirements the vendor must meet
    Then the explanation covers the published vendor security requirements only
    And the privacy requirements remain those published in Privacy & data protection

  Scenario: The data classification sets which requirements apply
    Given the data the vendor will handle has a classification
    When the team asks which security requirements the vendor must meet
    Then the requirements explained are those the classification makes apply

  Scenario: The check comes before the team's choice
    Given a team is considering a vendor
    When the team asks for guidance on the vendor's security requirements
    Then the team is told that the vendor check comes before it chooses the vendor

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
    Given a team has received a signed-off result of a vendor check
    And the result says the vendor does not meet a published requirement
    When the owning team decides what to do about the vendor
    Then the team handles the risk by an exception recorded in Security policy & risk, a compensating control, or not buying
    And no risk above appetite is accepted by anyone
    And the guidance chooses none of these for the team

  Scenario: A changed requirement starts a re-check of a recruiting partner
    Given a recruiting partner who handles personal data has been checked
    When a vendor security requirement that applies to the partner changes
    Then the partner is checked again against the changed requirement
