# id: mgmt:catalog/specification/dispute-settlement-and-resolution
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/dispute-settlement-and-resolution
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; legal advice from a third-party expert service),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 6 to 8),
#          ontologies/management/knowledge-graph/graph.yaml (candidate; mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13, 14; Risk & Compliance
#          other 16),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, R-18),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01, mgmt4-061),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (mgmt5-041)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: the dollar values of the delegated limit and the material line; how a settlement within
# limits is signed; the policy's consent terms; which Payables capability takes the payment due; appeal
# of a judgment; release of the legal hold. See Open questions in capabilities/dispute-settlement-and-resolution.md.
Feature: Dispute settlement and resolution

  Scenario: A judgment or the other party's withdrawal is recorded as the end of the dispute
    Given a claim is recorded in Disputes & claims
    And the case has been passed on from Defence direction because a judgment or the other party's withdrawal ends it
    When the Disputes and claims lead records the end of the dispute
    Then the end of the dispute is recorded with the claim
    And what the corporation owes or is owed under it is recorded with it

  Scenario: A settlement or the corporation's withdrawal does not bind the corporation without a person's decision
    Given a settlement or a withdrawal by the corporation has been weighed with AI help
    And no person has decided it
    When it is asked for as agreed
    Then nothing is agreed with the other party
    And the corporation is not bound

  Scenario: The legal judgement in a settlement comes from outside counsel
    Given a settlement of a claim is being weighed in Disputes & claims
    When its terms are judged in law
    Then the judgement is outside counsel's advice, recorded with the claim
    And the Disputes and claims lead works with that advice

  Scenario: What the insurance may cover and the change in risk are passed to Enterprise risk
    Given the end of a dispute is recorded with the claim
    When what the corporation owes or is owed is passed on
    Then Enterprise risk is told of it, for recovery of what the insurance covers
    And for the update of the risk register

  Scenario: A settlement within delegated limits is decided in Disputes & claims
    Given a settlement of a claim is within the delegated limits set for Disputes & claims
    And the matter is not material
    When a person holding the Disputes and claims lead role decides it
    Then the decision is recorded with the claim
    And it does not go to the CEO or the board

  Scenario: A settlement above a limit goes to the CEO and is signed in Governance
    Given a settlement of a claim is above a delegated limit
    And Governance has added such a decision to its list of CEO decisions
    When the settlement is to be agreed
    Then the CEO decides it
    And the settlement is signed in Governance

  Scenario: A material matter is decided by the board
    Given a claim is a material matter
    When the corporation is to settle it, withdraw or pursue it
    Then the board decides

  # Third open register, P-24 (mgmt3-068): structure now, figures later; policy content The Board set, draft.
  Scenario Outline: A matter meeting a test of materiality goes to the board whatever its amount
    Given a claim is within the Disputes and claims lead's delegated limit
    And the matter <test>
    When the corporation is to settle it, withdraw or pursue it
    Then the board decides
    And neither the Disputes and claims lead nor the CEO decides it

    Examples:
      | test |
      | admits wrongdoing publicly |
      | is a criminal or regulator action |
      | restricts a product |
      | involves a founder or a board member |

  # Fourth open register, P-01 (mgmt4-061): shares of the annual operating budget now, dollar figures at the first
  # operating budget; policy content The Board set, draft; figures not checked against a Durion number.
  Scenario Outline: Who decides a settlement or penalty depends on its share of the annual operating budget
    Given the first operating budget is approved
    And a claim or an agency penalty is worth <share> of the annual operating budget
    And the matter meets none of the other tests of materiality
    When the corporation is to settle it or agree the penalty
    Then <who> decides

    Examples:
      | share                        | who                          |
      | up to 1%                     | the Disputes and claims lead |
      | more than 1% and up to 5%    | the CEO                      |
      | more than 5%                 | the board                    |

  @proposed
  Scenario: No limit is applied in dollars before the first operating budget
    Given the first operating budget is not yet approved
    When the dollar value of the delegated limit or the material line is needed
    Then nothing is agreed on an assumed figure
    And the matter stops with mgmt.undecided.settlement-decision-authority

  Scenario: A service credit in a settlement is decided by Customer success & accounts
    Given a settlement with a customer would include a service credit
    When the settlement is weighed
    Then the credit is decided by the Product Team's Customer success & accounts within the team pricing limit
    And Disputes & claims does not decide the credit

  Scenario: An insured claim is settled only after the policy's consent terms are checked
    Given a claim is insured
    When a settlement is to be agreed
    Then the policy's consent terms are first checked through Insurance programme management
    And the settlement follows them
