# id: bss:catalog/specification/contract-obligation-advice
# status: draft
# steward: TBD
# capability: bss:capability/contract-obligation-advice
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges,
#          bss:journey/contract-obligation-question and bss:journey/contract-ending-on-product-retirement-or-sale),
#          ontologies/business-support/domain-models/domain-map.md (Legal, Contract support; Decisions from review:
#          legal advice by a third-party expert service; advice on credits and refunds in two places; which
#          subdomain decides a service credit or refund; no separate limit for credits and refunds),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 8),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: a contract that cannot be found; a contract silent on the point asked; the
# outside service cannot deliver; which of this capability and contract ending and transfer support analyses the
# terms when a product ends; a team that acts before or against the advice.
# See Open questions in capabilities/contract-obligation-advice.md.
Feature: Contract obligation advice
  A team is advised on what a signed contract obliges Durion and the other party to do, including notice,
  service level, credit, refund and liability terms.

  Scenario: A team receives written advice on what a signed contract obliges
    Given a team has asked what a signed customer or vendor contract requires
    And the signed contract has been retrieved from the team that holds it
    And the third-party expert service has said what the contract obliges Durion and the other party to do
    When the Contract counsel has approved the advice
    Then the team has written advice on the contract's obligations
    And the team makes its own decision with it

  Scenario: Advice reaches the team only after the Contract counsel has approved it
    Given the third-party expert service has returned its reading of a signed contract
    And the Contract counsel has not approved the advice
    When the team looks for the advice
    Then no advice has been given to the team

  Scenario: The advice informs a decision on a service credit or refund and does not make it
    Given a Product Team considers a service credit or refund for a customer
    And it has received approved advice on what the customer contract obliges
    When the credit or refund is decided
    Then the decision is the Product Team's, in Customer success & accounts, within the team pricing limit
    And the advice has neither granted nor refused the credit or refund
    And advice on its financial effect comes from Pricing, budgeting & expense advisory

  Scenario: Advising on a contract's notice and termination terms prepares and ends nothing
    Given the Management Team has decided to retire, sell or spin off a product
    And the customer and vendor contracts the decision affects have been listed
    When the Contract counsel has approved the advice on what those contracts oblige
    Then no notice, termination or assignment has been prepared by the advice
    And no contract has ended or passed to anyone else
    And nothing has been signed

  Scenario: Advice is given only on request and is never a fixed step
    Given the Management Team has decided to retire, sell or spin off a product
    And no team and no Contract support preparation has asked for advice on the affected contracts
    When the ending goes ahead
    Then no advice on what the contracts oblige is prepared
    And what the contracts oblige still binds Durion and the other parties

  Scenario: A question that becomes a dispute passes whole to Disputes & claims
    Given advice on what a signed contract obliges is being prepared for a team
    When the question becomes a dispute with the other party
    Then the matter passes whole to the Management Team's Disputes & claims
    And no further advice on it is given here
    And Contract support's further work on it is dispute case support for Disputes & claims

  Scenario: A team receives advice on a customer contract's renewal
    Given a Product Team considers the renewal of a signed customer contract
    And it has asked what the contract obliges on renewal
    When the Contract counsel has approved the advice
    Then the team has written advice on the renewal terms and makes its own decision with it
    And the advice is not given by Vendor management advice, which advises on vendor renewals only

  Scenario: What a vendor contract obliges on data return goes to the capability that recovers the data
    Given a team is ending a vendor contract and has asked what it obliges
    When the approved advice covers the return of Durion's data
    Then what the contract obliges on data return is passed to the capability that recovers the data
