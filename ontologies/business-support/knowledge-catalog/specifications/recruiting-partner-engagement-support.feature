# id: bss:catalog/specification/recruiting-partner-engagement-support
# status: accepted
# version: 1.0.0
# steward: bss:role/recruiting-partner-liaison
# capability: bss:capability/recruiting-partner-engagement-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 12)
Feature: Recruiting partner engagement support
  A team is helped to engage the recruiting partner it has chosen,
  including getting terms and a contract in place. The team is the buyer.

  Scenario: A team engages the recruiting partner it chose
    Given a Product Team has chosen a recruiting partner
    And the team has asked Business Support for help engaging it
    When terms have been agreed with the partner
    And the partner contract has been drafted in Contract support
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
    And the team's purchasing role approves the order within the published limits
    And the Management Team's Payables pays the partner and matches the invoice

  Scenario: A retained or success fee may pass to Payables before receipt
    Given a signed contract with a recruiting partner provides for a retained or success fee
    When the fee falls due
    Then it may pass to the Management Team's Payables before receipt is confirmed

  Scenario: A partner who will handle personal data is engaged only after both checks
    Given a Product Team has chosen a recruiting partner who will handle candidates' personal data
    When the partner has passed the privacy impact check and the vendor security check
    Then the team may engage the partner

  Scenario: A partner who fails a check is not engaged
    Given a Product Team has chosen a recruiting partner who will handle candidates' personal data
    And the partner has failed the privacy impact check or the vendor security check
    When neither a written, time-limited acceptance of the risk within appetite by the owning team, where the policy allows it, nor an exception recorded in Security policy & risk covers the failure
    Then the partner is not engaged
    And the team is helped to seek another partner

  Scenario: A changed requirement starts a re-check
    Given a recruiting partner who handles candidates' personal data has been engaged
    When the privacy or vendor security requirements change
    Then the partner is checked again against the changed requirements
