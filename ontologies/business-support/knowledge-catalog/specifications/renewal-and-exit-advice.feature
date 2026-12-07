# id: bss:catalog/specification/renewal-and-exit-advice
# status: draft
# steward: TBD
# capability: bss:capability/renewal-and-exit-advice
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; Legal, Contract support; scope decisions
#          "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/contract-renewal-renegotiation-termination, stage 2;
#          bss:journey/vendor-renewal-or-exit-advice),
#          bss:catalog/contract/contract-obligation-advice (guarantee 2), pt:catalog/contract/team-vendor-management (guarantee 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3 and 10)
# How long before the notice date the warning is given is not recorded; the last scenario does not state it.
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/legal-advice-from-third-party-expert-service
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle.
# The approval in the second scenario rests on the candidate mode in the graph (AI-led and human-approved), not on a decision.
# No scenario covers a customer contract, what the advice is prepared from and how it arrives, whether a security
# re-check must come before a renewal, a team that is not a Product Team, the order of this advice and contract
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
    When the notice date is near and has not yet passed
    Then the team is warned that the renewal and exit advice is not ready
    And no unapproved advice is released to the team
    And whether to renew, renegotiate or end, and whether to give notice, stay the team's decision

  Scenario: Advice after a vendor incident draws on a summary, not the incident record
    Given the team's vendor has had a security or data incident
    And a summary of the incident's outcome and the notification decision has been passed on
    When renewal and exit advice is prepared for the team
    Then the advice takes account of the summary
    And the incident record itself is not read
