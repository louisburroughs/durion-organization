# id: pt:catalog/specification/team-vendor-management
# status: accepted
# version: 1.0.0
# steward: pt:role/team-purchasing-coordinator
# capability: pt:capability/team-vendor-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/business-support/domain-models/journey-map.md; mgmt:catalog/policy/corporate-buying-sits-in-procurement; bss:catalog/policy/procurement-advice-is-advisory; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything; bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team; ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10); ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11); ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
# Roles are from the graphs, accepted in approval round 4a. "Team vendor record" is a proposed name for what the capability keeps.
# The approval by the Team purchasing coordinator rests on the graph's candidate mode (AI-led and human-approved).
# Who decides a renewal, a renegotiation or an exit: The Board's role answer R-37 (third open register, 10 December 2026;
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md, pt3-030).
# Not specified because undecided: what a performance review tests; where the signed copy is kept; the retention
#          period for vendor records.
Feature: Team vendor management
  Managing the team's own vendors and outside service providers, including their
  performance and renewals.

  # Journey: bss:journey/contract-request-to-signature, stage 8
  Scenario: A signed contract is filed and the provider becomes a team vendor
    Given a contract between the corporation and an outside service provider has been signed
    And an entry for the provider and its contract has been drafted for the team vendor record
    When the Team purchasing coordinator approves the entry
    Then the signed contract is recorded in the team vendor record
    And the provider is a team vendor

  # Rule: bss policies/contract-signature-by-delegated-authority-or-the-management-team, point 1
  Scenario: A contract that is not signed is not filed as a vendor contract
    Given terms have been agreed with an outside service provider
    And the contract has not been signed
    When the contract is offered for the team vendor record
    Then nothing is recorded as a vendor contract
    And the provider is not a team vendor

  # Rule: mgmt policies/corporate-buying-sits-in-procurement; context map "Contracts with vendors every product depends on"
  Scenario: A vendor every product depends on is not a team vendor
    Given a signed contract is with a vendor every product depends on
    When the contract is offered for the team vendor record
    Then the vendor is not recorded as a team vendor
    And the contract and the relationship stay with Procurement of the Management Team

  # Rule: bss policies/procurement-advice-is-advisory
  Scenario: Vendor advice leaves the decision with the team
    Given the Vendor relationship advisor of the Business Support Team has given advice about a team vendor
    Then the Business Support Team neither approves nor refuses anything about the vendor
    And the team decides: the Team purchasing coordinator renews on unchanged terms, and a renegotiation or an exit stands only on the team's consensus

  # Decision: Procurement Advisory 3 (Business Support); Legal 10 (renewals and exits are decided in Purchasing & outside services)
  Scenario: The team is warned before a notice date when renewal advice is not ready
    Given a team vendor's contract has a notice date ahead
    And renewal advice for the vendor is not ready
    When the Business Support Team warns the team
    Then the team is warned before the notice date
    And unapproved advice is not released
    And the renewal decision stays in Purchasing & outside services

  # Decision: fourth open register, bss4-040 (consent, 11 December 2026); P-06 of the third open register
  Scenario: A notice date already fewer than 30 days away is warned of at once
    Given a team vendor's contract has a notice date the team states is fewer than 30 days away
    And renewal advice for the vendor is not ready
    When the team states the notice date
    Then the team is warned at once
    And it is warned again 7 days before the notice date if the advice is still not ready
    And only one warning is sent if the notice date is 7 days away or less

  # Decision: Legal 11 (Business Support)
  Scenario: A single team vendor's exit is helped by Contract support
    Given the team has decided to leave one of its vendors
    When the team asks Contract support for help ending the contract
    Then Contract support helps with the ending of that contract
    And what the contract obliges on the return of data passes to the capability that recovers the data
    And Contract support ends nothing for the team

  # Decision: pt-082 (open register, ontologies/management/domain-models/reviews/open-register/FINAL-SET.md; agreed with bss-data-management-security)
  Scenario: An incident summary is taken in and holds nothing up
    Given a vendor of the team is failing because of a security incident
    When Business Support sends the summary of the incident's outcome and the notification decision, without the incident record
    Then the team records the summary against the vendor
    And nothing in the team's handling of the vendor waits for the summary
    And no incident record reaches the team

  # Rule: bss policies/retention-schedule-and-legal-holds-reach-everything
  Scenario: Vendor records under a legal hold are kept
    Given a legal hold covers the team's vendor and purchase records
    When disposal of those records is asked for
    Then the records are kept

  # Decision: R-37 and pt3-030 (third open register, The Board, 10 December 2026)
  Scenario: The Team purchasing coordinator renews a team vendor on unchanged terms
    Given a team vendor's contract comes up for renewal
    And the renewal keeps the contract's terms unchanged
    And the renewal fits the team budget and the outside-buying limit
    When the Team purchasing coordinator decides to renew
    Then the renewal decision is recorded against the team vendor
    And no consensus of the team is needed for it

  # Decision: R-37 and pt3-030 (third open register, The Board, 10 December 2026)
  Scenario: A renegotiation or an exit stands only on the team's consensus
    Given the team weighs renegotiating with a team vendor, or leaving it
    When the Team purchasing coordinator alone decides it
    Then nothing is recorded as decided
    And the decision is brought to the Product Team for its consensus

  # Decision: pt3-030 (third open register)
  Scenario: Renewal advice is an input, never a precondition
    Given the team has not asked Business Support for renewal and exit advice
    When a renewal on unchanged terms is decided
    Then the decision is recorded without the advice

  # Decision: pt4-054 (fourth open register); P-32 option A (fifth open register, The Board, 11 December 2026)
  Scenario: A renegotiated vendor contract is measured against the limits again
    Given the team has agreed by consensus to renegotiate a team vendor's contract
    And the change alters the price, the term, the scope or the terms
    When the renegotiated contract is to be recorded
    Then it is measured against the outside-buying and delegated signature limits as a new contract, on its new total value and term
    And a renewal on unchanged terms is not measured again
