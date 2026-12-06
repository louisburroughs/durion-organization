# id: mgmt:catalog/specification/supplier-risk-and-exit-planning
# status: draft
# steward: TBD
# capability: mgmt:capability/supplier-risk-and-exit-planning
# sources: ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from
#          review, "Who holds the contract and owns the relationship with a vendor every product depends on,
#          such as the billing provider?"; "Who runs workplace technology and buys for the corporation?"),
#          ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on,
#          stage 2; Exiting or replacing a critical vendor, stages 1 and 4)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# The acceptance in these scenarios rests on the capability's candidate mode (AI-led and human-approved; the
# graph: "a role holder must accept each assessment and plan as accountable for continuity"). It is not a
# recorded decision.
# Not covered, because undecided: whether an accepted assessment is a condition of contracting a newly
# selected vendor; who decides to exit a shared vendor; what the risk is measured against and what an exit
# plan must hold; how supplier risk reaches the enterprise risk register (no context-map row); a vendor that
# fails before a plan exists; the return or destruction of Durion's data at exit.
# See Open questions in capabilities/supplier-risk-and-exit-planning.md.
Feature: Supplier risk and exit planning

  Scenario: The risk of losing a vendor every product depends on is assessed and accepted
    Given the Technical Team has selected a vendor that every product will depend on
    When a supplier risk assessment is prepared for the vendor
    And the Corporate buyer accepts it
    Then the accepted supplier risk assessment stands for that vendor in Procurement
    And no contract is drafted, signed or ended by the assessment

  Scenario: An exit plan is prepared for a vendor Durion depends on
    Given a supplier risk assessment has been accepted for a vendor the corporation or every product depends on
    When an exit plan is prepared for the vendor
    And the Corporate buyer accepts it
    Then the accepted exit plan stands for that vendor
    And the vendor is not exited and no replacement is chosen by the plan

  Scenario: No assessment or plan stands before the Corporate buyer has accepted it
    Given a supplier risk assessment or an exit plan has been prepared for a vendor
    And the Corporate buyer has not accepted it
    When the supplier risk position of the vendor is asked for
    Then no assessment or plan stands as accepted for the vendor

  Scenario: A replacement for a vendor every product depends on is not chosen in Procurement
    Given an exit plan is being prepared for a vendor every product depends on
    When a replacement vendor is to be evaluated and selected
    Then no replacement is selected in Procurement
    And the replacement is selected in the Technical Team's Component sourcing

  Scenario: A Product Team's own vendor is not assessed in Procurement
    Given a vendor is a Product Team's own, within its limits
    When the risk of losing that vendor is put to Procurement
    Then no supplier risk assessment or exit plan is prepared in Procurement
    And the Product Team manages its own vendor
