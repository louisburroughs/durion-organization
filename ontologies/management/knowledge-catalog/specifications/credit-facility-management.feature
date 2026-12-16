# id: mgmt:catalog/specification/credit-facility-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/treasurer
# capability: mgmt:capability/credit-facility-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning;
#          Decisions from review, "Who keeps the corporation's own records and the list of who may bind it"),
#          ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning;
#          section 3, external parties, Banks & lenders, and the rule on external interfaces),
#          ontologies/management/domain-models/journey-map.md (Allocating capital and funding envelopes
#          across the product portfolio, stage 2; Arranging and maintaining a credit facility),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
# Not covered, because undecided: what follows a board refusal to borrow; how the borrowing capacity enters the cash
# forecast; how the disclosure gate works for a covenant report; what follows a covenant at risk or not
# met; whether covenant figures may come from an open period.
# See Open questions in capabilities/credit-facility-management.md.
Feature: Credit facility management

  Scenario: The facilities in place are known as a funding source
    Given a credit facility is recorded as in place
    When the funding sources are asked for in a capital planning round
    Then the credit facilities in place and the borrowing capacity available under each are known
    And they are stated in Durion's own terms, not in the lender's

  Scenario: No facility in place means no borrowing capacity
    Given no credit facility is recorded as in place
    When the funding sources are asked for in a capital planning round
    Then the borrowing capacity available is none

  Scenario: A facility counts as in place only when signed under the authority Governance records
    Given a facility agreement has been arranged with a lender
    When it is signed by someone who is not on Governance's list of who may bind the corporation
    Then the facility is not recorded as in place

  Scenario: Borrowing is agreed by the Management Team and approved by the board
    Given a facility agreement has been arranged with a lender
    And the Management Team has agreed the borrowing by consensus
    And the board has approved it through Board reporting
    And outside legal counsel has supported the facility documents
    When the agreement is signed by someone on Governance's list of who may bind the corporation
    Then the facility is recorded as in place

  Scenario: Borrowing the board has not approved is not recorded as in place
    Given a facility agreement has been arranged with a lender
    When the Management Team has not agreed the borrowing by consensus or the board has not approved it
    Then the facility is not recorded as in place

  @proposed
  Scenario: A covenant report goes to the lender only after a role holder approves it
    Given the Financial controller has supplied the financial figures for covenant reporting
    And a covenant report has been drafted from them
    When no role holder has approved the report
    Then the report does not go to the lender

  Scenario: An approved covenant report leaves the company through the disclosure gate
    Given the Treasurer has approved a covenant report
    When the report is issued to the lender
    Then it has passed the disclosure gate in Governance and Compliance
    And the lender's covenant terms have been translated at the edge and are not Management Team terms
