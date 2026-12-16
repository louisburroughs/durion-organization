# id: mgmt:catalog/specification/ip-ownership-and-assignment-approval
# status: accepted
# version: 1.0.0
# steward: mgmt:role/portfolio-steward
# capability: mgmt:capability/ip-ownership-and-assignment-approval
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from
#          review, "Who approves IP assignments and owns Durion's intellectual property?" and "Who owns
#          licensing Durion's intellectual property to others ...?"),
#          ontologies/management/domain-models/context-map.md (section 3, Business Support Team and Product
#          portfolio management), ontologies/business-support/domain-models/domain-map.md (Intellectual
#          property support), mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team,
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)
# Not covered, because undecided: which listed signatory signs an assignment; whether the proposing team's
# own work needs an assignment; an assignment out of Durion beyond a sale;
# anything the law requires (no source in the RAG).
# See Open questions in capabilities/ip-ownership-and-assignment-approval.md.
Feature: IP ownership and assignment approval

  Scenario: A prepared assignment is approved
    Given Intellectual property support has prepared an IP assignment and handed it over for approval
    When the Portfolio steward approves the assignment
    Then the assignment stands as approved by the Management Team
    And the approval is on record in the one IP record kept in Intellectual property support for Product portfolio management
    And no second register is kept

  Scenario: An assignment that is not approved does not stand
    Given Intellectual property support has prepared an IP assignment
    And the assignment has been checked
    And the Portfolio steward has not approved it
    When the assignment is relied on as approved
    Then it does not stand as approved
    And a check of the assignment is not an approval

  Scenario: A declined assignment goes back to be prepared again
    Given Intellectual property support has prepared an IP assignment and handed it over for approval
    When the Portfolio steward declines the assignment
    Then the assignment does not stand
    And the decline is recorded in the one IP record
    And preparing it again stays with Intellectual property support

  Scenario: Approval ends at approved and a listed signatory signs
    Given the Portfolio steward has approved an IP assignment
    When the approval is recorded
    Then the assignment stands as approved, not as signed
    And it is signed for the corporation by a signatory on Governance's list

  Scenario: A registration is approved on Legal's advice
    Given Intellectual property support has advised on what to register and prepared a registration
    When the Portfolio steward approves the registration
    Then the registration stands as approved
    And the one IP record shows it

  # open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)
  Scenario: A declined registration goes back to be prepared again
    Given Intellectual property support has put forward a prepared registration application
    When the Portfolio steward declines it with a reason
    Then the application does not go forward and nothing is filed
    And the decline and its reason are recorded
    And preparing it again stays with Intellectual property support

  # open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)
  Scenario: The decision goes back to Intellectual property support
    Given a prepared assignment or registration has been approved or declined
    When the decision is recorded
    Then the decision goes back to Intellectual property support on the two-way row
    And no separate report of the IP record is sent

  Scenario: A filing waits for an executed assignment
    Given a registration has been approved
    And the assignment of the intellectual property it covers has not been executed
    When the registration is to be filed
    Then it is not filed

  Scenario: A sale's assignments wait for the decision to sell and the draft IP clauses
    Given the sale of a product is in negotiation
    And the decision to sell has not been taken, or the draft IP clauses are not ready
    When an assignment of the product's intellectual property is handed over for approval
    Then it is not approved

  Scenario: A venture's hand-over waits for the assignment of IP from outside Durion
    Given an authorized venture rests on intellectual property held outside Durion
    And the assignment of that intellectual property to Durion has not been executed
    When the venture is to be handed over to its team
    Then the hand-over does not take place

  Scenario: A team does not assign intellectual property
    Given a Product Team wants intellectual property to move into or out of Durion
    When the team agrees the assignment among its own members
    Then no intellectual property is assigned by that agreement
    And the assignment is prepared by Intellectual property support for the Management Team's approval

  Scenario: Licensing is not approved here
    Given a licence of Durion's intellectual property to another party is put forward for approval
    When the approval is asked for
    Then nothing is approved
    And the matter is out of scope for now
