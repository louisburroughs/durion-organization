# id: mgmt:catalog/specification/supplier-invoice-processing
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/supplier-invoice-processing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who buys for
#          the corporation), ontologies/management/domain-models/context-map.md (Procurement to Payables;
#          Suppliers and Payables), ontologies/management/domain-models/journey-map.md (Buying for the
#          corporation; Paying a supplier invoice), ontologies/management/knowledge-graph/graph.yaml (candidate mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: what counts as a match and the tolerances; what a person does with a
# mismatched invoice; confirmation of receipt of a team's own purchase before payment (for the
# corporation's purchases the requester confirms receipt: Shared Operations 9); whether a team's purchases are matched
# here; an invoice received twice. See Open questions in capabilities/supplier-invoice-processing.md.
Feature: Supplier invoice processing

  Scenario: A supplier's invoice is matched to the purchase it belongs to
    Given Procurement has passed a purchase of the corporation on for payment
    And the supplier's invoice for that purchase has been received
    When the invoice is matched to the purchase
    Then the invoice is a matched invoice
    And it can be supplied as a payment due

  Scenario: An invoice for a purchase that was not passed on is not matched
    Given a supplier's invoice has been received
    And no purchase it belongs to has been passed on for payment
    When the invoice is taken up for matching
    Then the invoice is not matched
    And nothing is supplied for payment

  @proposed
  Scenario: An invoice that cannot be matched to its purchase reaches a person
    Given a supplier's invoice has been received for a purchase passed on for payment
    And the invoice cannot be matched to the purchase
    When matching ends
    Then the invoice is not treated as a matched invoice
    And the invoice reaches the Payables specialist

  Scenario: Matching an invoice places no order and pays nobody
    Given a supplier's invoice has been matched to a purchase of the corporation
    When matching ends
    Then no order has been placed or changed in Payables
    And the supplier has not been paid by the matching
