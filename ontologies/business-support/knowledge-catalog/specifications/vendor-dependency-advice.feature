# id: bss:catalog/specification/vendor-dependency-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/vendor-relationship-advisor
# capability: bss:capability/vendor-dependency-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode, mode reason, relates_to
#          and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and
#          "Funding"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Who holds the contract and owns the
#          relationship with a vendor every product depends on, such as the billing provider?"),
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/team-vendor-exit, stage 2),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/vendor-dependency-preparation),
#          pt:catalog/contract/team-vendor-exit-planning (guarantees 1, 3 and 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
# rules: bss:catalog/policy/procurement-advice-is-advisory, mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Scenarios cover only what recorded sources settle.
# The approval in the second scenario rests on the candidate mode in the graph (AI-led and human-approved), not on a decision.
# No scenario covers what makes a vendor one the product cannot run without, what the advice is prepared from and how it arrives, what the security and privacy policies expect
# on data return, a team that is not a Product Team, or what follows a refused approval: each is an open question in
# the capability entry.
Feature: Vendor dependency advice
  Advice to a Product Team on the vendors its product cannot run without and on preparing for the loss of one.
  The team decides what to prepare; the advice never becomes a plan, a choice of replacement or an approval.

  Background:
    Given a Product Team with a team vendor its product depends on
    And the team has stated which vendor dependency it asks about

  Scenario: A team receives advice on a vendor dependency and on preparing for the vendor's loss
    When the team asks the Business Support Team for advice on the vendor dependency
    Then the team receives advice on a fallback source, the return of its data and a planned way out
    And what the team prepares stays the team's decision

  @proposed
  Scenario: Advice reaches the team only after the Vendor relationship advisor has approved it
    Given advice on the vendor dependency has been prepared
    And the Vendor relationship advisor has not approved it
    When the team looks for the advice
    Then no advice has been given to the team
    And the approval, when given, is of the advice and not of the team's vendor exit plan

  Scenario: The team decides what to prepare; the advice plans nothing and ends nothing
    Given the team has received vendor dependency advice
    When the team decides what to prepare or how to leave the vendor
    Then the decision is the team's own
    And no approval from the Business Support Team is needed for the decision
    And no vendor exit plan is approved or activated, no replacement is chosen and no contract is drafted, signed or ended by the advice
    And no charge for the advice is made to the team

  Scenario: The team decides otherwise than the advice suggests and its decision stands
    Given the team has received vendor dependency advice
    When the team decides otherwise than the advice suggests
    Then the team's vendor exit plan is as the team decided

  Scenario: A vendor every product depends on is not advised on as a team vendor
    Given the vendor the team asks about is one every product depends on
    When the team asks the Business Support Team for advice on the vendor dependency
    Then no advice on a fallback source or a way out is prepared for that vendor
    And the team is told that supplier risk and exit planning for that vendor sit in Procurement, in the Management Team

  Scenario: A team asks for supplier-risk guidance on its own vendor
    Given the vendor the team asks about is the team's own and not one every product depends on
    When the team asks the Business Support Team for supplier-risk guidance on that vendor
    Then the team receives supplier-risk guidance and a checklist as advice
    And the team makes and keeps its own supplier risk result
    And no Procurement result is required and nobody outside the team approves the team's result

  Scenario: Advice after a vendor incident draws on a summary, not the incident record
    Given the team's vendor has had a security or data incident
    And a summary of the incident's outcome and the notification decision has been passed on
    When vendor dependency advice is prepared for the team
    Then the advice takes account of the summary
    And the incident record itself is not read
