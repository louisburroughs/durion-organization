# id: mgmt:catalog/specification/ip-ownership-and-assignment-approval
# status: draft
# steward: TBD
# capability: mgmt:capability/ip-ownership-and-assignment-approval
# sources: ontologies/management/domain-models/domain-map.md (Product portfolio management; Decisions from
#          review, "Who approves IP assignments and owns Durion's intellectual property?" and "Who owns
#          licensing Durion's intellectual property to others ...?"),
#          ontologies/management/domain-models/context-map.md (section 3, Business Support Team and Product
#          portfolio management), ontologies/business-support/domain-models/domain-map.md (Intellectual
#          property support), mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# The approval scenarios rest on the capability's candidate mode (AI-led and human-approved).
# Not covered, because undecided: who signs an assignment; where the record of Durion's IP is kept;
# whether registrations are approved here; what IP a new venture needs assigned at hand-over; an
# assignment out of Durion; the approver's personal stake; anything the law requires (no source in the RAG).
# See Open questions in capabilities/ip-ownership-and-assignment-approval.md.
Feature: IP ownership and assignment approval

  Scenario: A prepared assignment is approved
    Given Intellectual property support has prepared an IP assignment and handed it over for approval
    When the Portfolio steward approves the assignment
    Then the assignment stands as approved by the Management Team
    And the approval is on record in Product portfolio management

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
    And preparing it again stays with Intellectual property support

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
