# id: mgmt:catalog/specification/tax-return-preparation
# status: draft
# steward: TBD
# capability: mgmt:capability/tax-return-preparation
# sources: ontologies/management/domain-models/domain-map.md (Tax & statutory filings; Capital planning;
#          Decisions from review, degree of automation),
#          ontologies/management/domain-models/context-map.md (Accounting & financial reporting to Tax & statutory
#          filings, "Filings come from the books"),
#          ontologies/management/domain-models/journey-map.md (Filing tax returns and statutory financial filings,
#          description "from the closed books", stages 3 to 5; Producing the annual financial statements and their
#          audit, stage 5),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and provider)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: which returns are due, to which authorities and by when; whether an outside
# tax firm is used and how it is engaged; who signs; a late, rejected or questioned return; a filed return
# found to be wrong; what is passed on for payment or a refund; whether a return waits for the audit and the
# board stage. See Open questions in capabilities/tax-return-preparation.md.
Feature: Tax return preparation

  Scenario: A tax return is filed once the Financial controller has approved it
    Given a tax return has fallen due
    And the outside tax firm has prepared the return from the books on the Financial controller's instruction
    And the Financial controller has reviewed and approved the return
    When the return is filed
    Then the tax authority has the return
    And Tax & statutory filings keeps a record that the return was filed

  Scenario: A prepared return is not filed until it is approved
    Given the outside tax firm has prepared a tax return
    And the Financial controller has not approved it
    When the return is to be filed
    Then the return is not filed

  Scenario: The figures in a return come from the books
    Given a tax return has fallen due
    When the return is prepared
    Then the figures in it are those Accounting & financial reporting supplied from the books
    And nothing in the books is changed by the return

  Scenario: No return is prepared from books that are not closed
    Given the books of the period a return covers are not closed
    When a tax return for that period is to be prepared
    Then no return is prepared as the corporation's return for that period

  Scenario: Tax due on a filed return is paid through the payment run, not from here
    Given a filed tax return shows tax due
    When the tax is to be paid
    Then the payment is made through Capital planning's payment run
    And no payment is made from Tax & statutory filings
