# id: mgmt:catalog/specification/term-sheet-negotiation
# status: draft
# steward: TBD
# capability: mgmt:capability/term-sheet-negotiation
# sources: ontologies/management/domain-models/domain-map.md (New investor relations; Governance),
#          ontologies/management/domain-models/context-map.md (Capital planning to New investor relations;
#          Prospective investors), ontologies/management/domain-models/journey-map.md (Raising capital
#          from new investors, stages 5 to 7), ontologies/management/knowledge-graph/graph.yaml
#          (candidate mode and role contributions)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: who may agree or sign a term sheet when the list names nobody for
# financing documents; approval of the terms by the board or by consensus; terms that do not fit the
# capital plan; legal support of the financing documents; a withdrawal. See Open questions in
# capabilities/term-sheet-negotiation.md.
Feature: Term sheet negotiation

  Scenario: Terms on offer are assessed against the capital plan before they are agreed
    Given a prospective investor has put terms forward
    When the terms are considered
    Then the Treasurer's assessment of the terms against the capital plan is to hand before anything is agreed

  Scenario: A person negotiates and agrees; modelling terms agrees nothing
    Given terms have been modelled and options compared with the help of AI
    When the comparison is given to the Investor relations officer
    Then no term is agreed by the comparison
    And the terms are negotiated and agreed by a person

  Scenario: A term sheet is agreed for the company by a person who may bind it
    Given the terms have been negotiated with a prospective investor
    And the signing authority register shows that the person agreeing may bind the company in this matter
    When that person agrees the term sheet
    Then the term sheet stands as agreed with the prospective investor

  Scenario: Agreeing a term sheet files nothing and receives no capital
    Given a term sheet has been agreed with a prospective investor
    When the negotiation ends
    Then no offering has been filed by the agreement
    And no capital has been received by the agreement
