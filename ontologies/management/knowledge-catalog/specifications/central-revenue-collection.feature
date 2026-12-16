# id: mgmt:catalog/specification/central-revenue-collection
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/central-revenue-collection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Revenue collection & billing operations),
#          ontologies/management/domain-models/context-map.md (Revenue collection & billing operations to
#          Accounting & financial reporting, "Revenue by team"; to Capital planning, "Cash receipts"),
#          ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
# Not covered: the 12-month wait itself (P-38, third open register, draft; the 12 months "needs evidence")
# and what a state's own law requires once money is held for it (E-03). The unknown-payer scenario:
# The Board, unknown payer, 11 December 2026; mgmt:rag/research-note-unclaimed-property-which-state-may-claim,
# finding 1. Not covered, because undecided: how
# long a receipt waits in suspense outside a wind-down; how refunds, service
# credits, chargebacks and sales tax enter what is attributed; how revenue passes from the billing
# service to the finance system; what cash receipts contain and when they are supplied.
# See Open questions in capabilities/central-revenue-collection.md.
Feature: Central revenue collection

  Scenario: A receipt that cannot be attributed waits in a suspense account
    Given a receipt carries no product or subscription identifier that matches a team
    Or it is a late receipt for a product that has ended
    When it is collected
    Then it waits in a suspense account
    And it is in no team's revenue until it is attributed

  Scenario: Revenue collected for a product is attributed to the team that earned it
    Given a customer's payment of a subscription fee for a product has been collected through the standard billing service
    When the receipt is attributed by its product and subscription identifiers
    Then the revenue is attributed to the Product Team that earned it
    And it is passed on as revenue by team to be recorded in that team's books

  Scenario: All product revenue is collected centrally
    Given a customer pays a subscription fee for a product
    When the payment is collected
    Then it is collected centrally by the Management Team
    And the Product Team does not collect it

  Scenario: Collected cash is supplied to the cash plan
    Given cash has been collected centrally
    When a cash forecasting date arrives
    Then the cash receipts are supplied to Capital planning

  Scenario: Attributing revenue does not reopen the team's prices
    Given a Product Team has set its prices and plans
    When revenue collected for its product is attributed to the team
    Then the team's prices, plans and budget are unchanged

  Scenario: Money from an unknown payer is held for Delaware at a wind-down
    Given unmatched money for a wound-down product has waited 12 months in the suspense account
    And neither Durion's records nor the billing service provider's records show the payer's address
    When the suspense money is returned or held
    Then it is held for unclaimed-property handling, for Delaware
    And Delaware's claim yields to any state that later proves the payer's last known address from those records
    And nothing is reported or remitted to a state
