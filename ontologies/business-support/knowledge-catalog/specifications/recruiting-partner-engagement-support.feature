# id: bss:catalog/specification/recruiting-partner-engagement-support
# status: draft
# steward: TBD
# capability: bss:capability/recruiting-partner-engagement-support
# Roles named here are candidate roles from the graph; none is agreed.
Feature: Recruiting partner engagement support
  A team is helped to engage the recruiting partner it has chosen,
  including getting terms and a contract in place. The team is the buyer.

  Scenario: A team engages the recruiting partner it chose
    Given a Product Team has chosen a recruiting partner
    And the team has asked Business Support for help engaging it
    When terms have been agreed with the partner
    And Contract support has drafted the partner contract
    Then a signed contract with the partner is in place
    And the partner is the team's vendor, which the team manages itself

  Scenario: A partner contract within delegated limits is signed under that authority
    Given terms have been agreed with a recruiting partner
    And the partner contract is within the delegated signature limits
    When the contract is ready for signature
    Then it is signed under the delegated authority

  Scenario: A partner contract above delegated limits goes to the Management Team
    Given terms have been agreed with a recruiting partner
    And the partner contract is above the delegated signature limits
    When the contract is ready for signature
    Then it goes to the Management Team for signature
    And the team is helped to get it there

  Scenario: The team buys the partner's service
    Given a signed contract with a recruiting partner is in place
    When the partner's service is bought
    Then the Product Team places the order within its limits
    And the Management Team's Payables pays the partner
