# id: mgmt:catalog/specification/term-sheet-negotiation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/term-sheet-negotiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (New investor relations; Governance),
#          ontologies/management/domain-models/context-map.md (Capital planning to New investor relations;
#          Prospective investors), ontologies/management/domain-models/journey-map.md (Raising capital
#          from new investors, stages 5 to 7), ontologies/management/knowledge-graph/graph.yaml
#          (candidate mode and role contributions),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2,
#          14, 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-03),
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-12)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: what the board's authorisation for the CEO to sign financing documents
# must state (the CEO signs as the board authorises: R-03, K-12); terms that do not fit the capital plan; what follows a board refusal; a
# withdrawal. See Open questions in capabilities/term-sheet-negotiation.md.
Feature: Term sheet negotiation

  Scenario: The terms of a raise are agreed by the Management Team and approved by the board
    Given the terms have been negotiated with a prospective investor
    And the Treasurer's assessment of the terms against the capital plan is to hand
    When the Management Team has agreed the terms by consensus
    And the board has approved them through Board reporting
    Then the term sheet may be agreed for the company

  Scenario: Terms the board has not approved are not agreed
    Given the terms have been negotiated with a prospective investor
    When the Management Team has not agreed them by consensus or the board has not approved them
    Then no term sheet stands as agreed

  Scenario: Outside legal counsel supports the financing documents
    Given a term sheet and financing documents are being prepared
    When legal support is needed
    Then outside legal counsel supports the documents

  Scenario: The term sheet passes the compliance gate before it goes to the investor
    Given a term sheet is ready to go to a prospective investor
    When it has not cleared the compliance gate
    Then it does not leave the company

  Scenario: An investor counts as committed once the financing documents are signed
    Given a term sheet has been agreed
    When the financing documents are signed by a signatory on Governance's list
    Then the investor counts as committed

  Scenario: Terms on offer are assessed against the capital plan before they are agreed
    Given a prospective investor has put terms forward
    When the terms are considered
    Then the Treasurer's assessment of the terms against the capital plan is to hand before anything is agreed

  @proposed
  Scenario: A person negotiates and agrees; modelling terms agrees nothing
    Given terms have been modelled and options compared with the help of AI
    When the comparison is given to the Investor relations officer
    Then no term is agreed by the comparison
    And the terms are negotiated and agreed by a person

  Scenario: A term sheet is agreed for the company by a person who may bind it
    Given the terms have been negotiated with a prospective investor
    And the Management Team has agreed them by consensus and the board has approved them
    And the signing authority register shows that the person agreeing may bind the company in this matter
    When that person agrees the term sheet
    Then the term sheet stands as agreed with the prospective investor

  Scenario: Agreeing a term sheet files nothing and receives no capital
    Given a term sheet has been agreed with a prospective investor
    When the negotiation ends
    Then no offering has been filed by the agreement
    And no capital has been received by the agreement
