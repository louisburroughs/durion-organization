# id: mgmt:catalog/specification/supplier-risk-and-exit-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-buyer
# capability: mgmt:capability/supplier-risk-and-exit-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who holds the contract and owns the relationship with a vendor every product depends on,
#          such as the billing provider?"; "Who runs workplace technology and buys for the corporation?"),
#          ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on,
#          stage 2; Exiting or replacing a critical vendor, stages 1 and 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5, Shared Operations 6),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13 and 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 12 and 22),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (points 2 and 4),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The Corporate buyer's acceptance rests on the capability's candidate mode. The CTO's agreement, the risk
# appetite, the exit decided by Management Team consensus after the continuity check, and the check as a
# condition of signature are decided (Shared Operations 5 and 6).
# Not covered, because undecided: what the risk is measured against and what an exit plan must hold; a
# vendor that fails before a plan
# exists; the return or destruction of Durion's data at exit.
# See Open questions in capabilities/supplier-risk-and-exit-planning.md.
Feature: Supplier risk and exit planning

  Scenario: The risk of losing a vendor every product depends on is assessed and accepted
    Given the Technical Team has recommended a vendor that every product will depend on, and its choice binds on technical fit
    When a supplier risk assessment is prepared for the vendor while vendors are assessed
    And the Corporate buyer accepts it
    And the CTO agrees
    And the risk is within the risk appetite
    Then the accepted supplier risk assessment stands for that vendor in Procurement
    And no contract is drafted, signed or ended by the assessment

  Scenario: Without the CTO's agreement nothing stands for a vendor every product depends on
    Given a supplier risk assessment or an exit plan has been prepared for a vendor every product depends on
    And the Corporate buyer has accepted it
    And the CTO has not agreed
    When the supplier risk position of the vendor is asked for
    Then no assessment or plan stands as accepted for the vendor

  Scenario: A risk above the appetite is not accepted
    Given a supplier risk assessment shows a risk above the risk appetite
    When its acceptance is asked for
    Then the risk is not accepted

  Scenario: No contract is signed before the supplier risk check is accepted
    Given a newly selected vendor has no accepted supplier risk assessment
    When the contract with the vendor is to be signed
    Then it is not signed
    And a failed check returns the matter to selection for the corporation's own purchase
    And for a vendor every product depends on it returns to the Technical Team

  Scenario: An exit plan is prepared for a vendor Durion depends on
    Given a supplier risk assessment has been accepted for a vendor the corporation or every product depends on
    When an exit plan is prepared for the vendor
    And the Corporate buyer accepts it, with the CTO's agreement for a vendor every product depends on
    Then the accepted exit plan stands for that vendor
    And the vendor is not exited and no replacement is chosen by the plan

  Scenario: An exit is decided by the Management Team after the continuity plan is checked
    Given an exit plan has been accepted for a vendor every product depends on
    When an exit from the vendor is to be decided
    Then Enterprise risk first checks the continuity plan against that vendor
    And the Management Team decides the exit by consensus
    And the plan alone exits no vendor

  @proposed
  Scenario: No assessment or plan stands before the Corporate buyer has accepted it
    Given a supplier risk assessment or an exit plan has been prepared for a vendor
    And the Corporate buyer has not accepted it
    When the supplier risk position of the vendor is asked for
    Then no assessment or plan stands as accepted for the vendor

  Scenario: A replacement for a vendor every product depends on comes from the Technical Team's evaluation
    Given an exit plan is being prepared for a vendor every product depends on
    When a replacement vendor is to be evaluated and selected
    Then the Technical Team's Component sourcing evaluates and recommends the replacement
    And Procurement confirms that the vendor checks are met and contracts with the vendor
    And Procurement's confirmation is of the checks, not of the Technical Team's choice
    And a vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check returns to the Technical Team

  Scenario: A vendor every product depends on that fails a check returns with the failed check and nothing is contracted
    Given a vendor every product depends on has failed the supplier risk assessment, the exit plan or the vendor security and privacy check
    When Procurement returns the vendor
    Then the return names the vendor, the failed check and why
    And nothing is contracted meanwhile
    And the Technical Team's recommendation stands as "returned: checks failed"
    And a failed check, or terms not agreed, are the only reasons for a return, and they are recorded apart

  Scenario: A vendor that passes the checks but will not sign on acceptable terms is returned as terms not agreed
    Given a vendor every product depends on has passed the vendor checks
    And the vendor will not sign on terms the corporation can accept
    When Procurement returns the vendor
    Then Procurement records "returned: terms not agreed" and why with record-vendor-return
    And the return goes to the Technical Team on the same existing row as a failed check
    And nothing is contracted meanwhile
    And the Technical Team's recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it
    And it is not recorded as a failed check

  Scenario: A returned recommendation is confirmed or changed in Build-or-buy evaluation
    Given a recommendation stands as "returned: checks failed"
    When Build-or-buy evaluation confirms the same vendor once the failure is remedied, or approves a changed recommendation
    Then the recommendation comes back to Procurement on the existing selection row
    And the checks start again

  Scenario: Procurement may suggest another vendor only as a candidate
    Given Procurement would prefer another vendor
    When the preference is put to the Technical Team
    Then it is offered only as a candidate for Build-or-buy evaluation
    And it is not a return

  Scenario: Supplier risk is recorded as a result and the enterprise risk register assesses no individual vendor
    Given a vendor contract is to be signed
    When the supplier risk assessment has been accepted
    Then Procurement records the supplier risk among its vendor check results
    And Enterprise risk does not assess the individual vendor

  Scenario: A Product Team's own vendor is not assessed in Procurement
    Given a vendor is a Product Team's own, within its limits
    When the risk of losing that vendor is put to Procurement
    Then no supplier risk assessment or exit plan is prepared in Procurement
    And the Product Team manages its own vendor

  Scenario: A Product Team's own vendor contract needs no Procurement supplier risk result
    Given a Product Team signs a vendor contract of its own, within the team's limits
    When Signature routing checks the results on record for that route
    Then it checks only that the results that apply to that route are on record, without judging them
    And no Procurement supplier risk result is required

  Scenario: Procurement Advisory gives a team supplier-risk guidance on request
    Given a Product Team asks Procurement Advisory for supplier-risk guidance on its own vendor
    When the guidance and a checklist are given
    Then the team makes and keeps its own result
    And nobody outside the team approves it
    And the risk of the team's vendor reaches Enterprise risk through the team's own risk report

  Scenario: Supplier-risk findings feed the Technical Team's watch
    Given a supplier risk finding concerns the vendor of a shared component
    When the finding is made in Procurement
    Then it is fed into the Technical Team's recommended component watch
    And any changed recommendation is approved in Build-or-buy evaluation, not in Procurement

  Scenario: An exit plan keeps the old contract until every product has switched
    Given an exit plan replaces a vendor every product depends on
    When the switch-over is planned
    Then the new contract is signed before any product switches
    And the old contract ends only when every product has switched or has an agreed fallback
