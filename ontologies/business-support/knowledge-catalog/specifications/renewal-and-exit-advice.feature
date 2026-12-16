# id: bss:catalog/specification/renewal-and-exit-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/vendor-relationship-advisor
# capability: bss:capability/renewal-and-exit-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; Legal, Contract support; scope decisions
#          "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/contract-renewal-renegotiation-termination, stage 2;
#          bss:journey/vendor-renewal-or-exit-advice),
#          bss:catalog/contract/contract-obligation-advice (guarantee 2), pt:catalog/contract/team-vendor-management (guarantee 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3, 8 and 10; Legal 8),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-051, bss-086, bss-091),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-052),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-06: warnings 30 and 7 days before the notice date),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-040: a notice date stated fewer than 30 days ahead is warned at once),
#          ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-022: no security re-check is a precondition of the advice)
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/legal-advice-from-third-party-expert-service
# Scenarios cover only what recorded sources settle.
# The approval in the second scenario rests on Procurement Advisory 3 (unapproved advice is not released).
# A customer contract is covered only as far as Legal 8 settles it (pointed to Contract support).
# No scenario covers what the advice is prepared from and how it arrives, a team that is not a Product Team, the order of this advice and contract
# obligation advice, or what follows a refused approval: each is an open question in the capability entry.
Feature: Renewal and exit advice
  Advice on whether and how to renew, renegotiate or end a vendor relationship that comes up for decision.
  The team decides; the advice never becomes a decision, a notice or an approval.

  Background:
    Given a Product Team with a vendor relationship that has come up for decision
    And the team has stated which vendor relationship it is and what brings it up for decision

  Scenario: A team receives advice on whether and how to renew, renegotiate or end a vendor relationship
    When the team asks the Business Support Team for advice on the vendor relationship
    Then the team receives advice on whether and how to renew, renegotiate or end it
    And whether to renew, renegotiate or end the relationship stays the team's decision

  Scenario: Advice reaches the team only after the Vendor relationship advisor has approved it
    Given advice on the vendor relationship has been prepared
    And the Vendor relationship advisor has not approved it
    When the team looks for the advice
    Then no advice has been given to the team
    And the approval, when given, is of the advice and not of the team's decision

  Scenario: The team decides; the advice decides nothing and ends nothing
    Given the team has received renewal and exit advice
    When the team decides to renew, renegotiate or end the vendor relationship
    Then the decision is the team's own
    And no approval from the Business Support Team is needed for the decision
    And no notice is given, no terms are drafted or negotiated and no contract is signed or ended by the advice
    And no charge for the advice is made to the team

  Scenario: The team decides otherwise than the advice suggests and its decision stands
    Given the team has received renewal and exit advice
    When the team decides otherwise than the advice suggests
    Then the vendor relationship is renewed, renegotiated or ended as the team decided

  Scenario: The advice gives no reading of what the signed contract obliges
    Given the team's decision depends on what the signed vendor contract obliges
    When renewal and exit advice is prepared for the team
    Then the advice gives no reading of the contract of its own
    And what the contract obliges is advised in Contract support, as contract obligation advice

  Scenario: The team is warned before its notice date that the advice is not ready
    Given the team has stated the notice date of the vendor relationship
    And the advice has not been approved by the Vendor relationship advisor
    When it is 30 days before the notice date
    Then the team is warned that the renewal and exit advice is not ready
    And the warning is sent without waiting for a person's approval
    And the Vendor relationship advisor reviews the warning after it is sent
    And no unapproved advice is released to the team
    And whether to renew, renegotiate or end, and whether to give notice, stay the team's decision

  Scenario: A second warning goes 7 days before the notice date if the advice is still not ready
    Given the team has stated the notice date of the vendor relationship
    And the team was warned 30 days before the notice date that the advice is not ready
    And the advice has still not been approved by the Vendor relationship advisor
    When it is 7 days before the notice date
    Then the team is warned again that the renewal and exit advice is not ready
    And no unapproved advice is released to the team

  Scenario: A notice date stated fewer than 30 days ahead is warned at once
    Given the advice has not been approved by the Vendor relationship advisor
    When the team states a notice date that is already fewer than 30 days away
    Then the team is warned at once that the renewal and exit advice is not ready
    And a second warning goes 7 days before the notice date if the advice is still not ready
    And where the notice date is 7 days away or less, a single warning goes at once and no second one follows
    And no unapproved advice is released to the team

  Scenario: Advice after a vendor incident draws on a summary, not the incident record
    Given the team's vendor has had a security or data incident
    And a summary of the incident's outcome and the notification decision has been passed on
    When renewal and exit advice is prepared for the team
    Then the advice takes account of the summary
    And the incident record itself is not read

  Scenario: Advice on exit and data-return terms is given here and the terms are drafted in Contract support
    Given a team is preparing for the loss of a vendor it depends on
    And it has asked how to secure exit and data-return terms with that vendor
    When renewal and exit advice is prepared for the team
    Then the advice says how to secure exit and data-return terms
    And the terms are drafted and negotiated in Contract support
    And Data loss recovery support takes no part in securing them
    And what to prepare and whether to ask the vendor stay the team's decision

  Scenario: A vendor that is already failing is advised on the way out
    Given a team's vendor is already failing
    When the team asks the Business Support Team for advice on the vendor relationship
    Then the team receives advice on whether and how to end or move away from the relationship
    And the team's own dependency and exit plans are drafted and approved in the team's Team vendor exit planning, not here

  Scenario: A customer contract renewal is pointed to Contract support
    Given the team also has a customer contract that has come up for decision
    When the team asks the Business Support Team for renewal advice on the customer contract
    Then no renewal and exit advice is prepared for the customer contract
    And the team is pointed to Contract support, where advice on a customer contract renewal is given
