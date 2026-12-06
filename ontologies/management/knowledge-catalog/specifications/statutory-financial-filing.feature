# id: mgmt:catalog/specification/statutory-financial-filing
# status: draft
# steward: TBD
# capability: mgmt:capability/statutory-financial-filing
# sources: ontologies/management/domain-models/domain-map.md (Tax & statutory filings; New investor relations;
#          Decisions from review, degree of automation),
#          ontologies/management/domain-models/context-map.md (Accounting & financial reporting to Tax & statutory
#          filings, "Filings come from the books"),
#          ontologies/management/domain-models/journey-map.md (Filing tax returns and statutory financial filings,
#          description "from the closed books"; Producing the annual financial statements and their audit, stage 5),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and provider)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: which filings are due, to which authorities and by when; how the outside
# filing service is engaged; who signs; a late, rejected or questioned filing; whether a filing waits for the
# audit and the board stage; year-end payroll returns; registration in a new place. See Open questions in
# capabilities/statutory-financial-filing.md.
Feature: Statutory financial filing

  Scenario: A statutory financial filing is submitted once the Financial controller has approved it
    Given a statutory financial filing has fallen due
    And the outside filing service has prepared the filing on the Financial controller's instruction
    And the Financial controller has reviewed and approved the filing
    When the filing is submitted
    Then the authority the filing is due to has the filing
    And Tax & statutory filings keeps a record that the filing was made

  Scenario: A prepared filing is not submitted until it is approved
    Given the outside filing service has prepared a statutory financial filing
    And the Financial controller has not approved it
    When the filing is to be submitted
    Then the filing is not submitted

  Scenario: The figures in a filing come from the books
    Given a statutory financial filing needs financial figures
    When the filing is prepared
    Then the figures in it are those Accounting & financial reporting supplied from the books
    And nothing in the books is changed by the filing

  Scenario: No filing is prepared from books that are not closed
    Given the books of the period a filing covers are not closed
    When a statutory financial filing for that period is to be prepared
    Then no filing is prepared as the corporation's filing for that period

  Scenario: An offering filing is not made as a statutory financial filing
    Given an offering to investors needs a filing with securities regulators
    When statutory financial filings are prepared
    Then the offering filing is left to New investor relations
