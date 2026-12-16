# id: pt:catalog/specification/outside-service-contracting
# status: accepted
# version: 1.0.0
# steward: pt:role/team-purchasing-coordinator
# capability: pt:capability/outside-service-contracting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/business-support/domain-models/journey-map.md; bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team; mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance; bss:catalog/contract/contract-drafting; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16); ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1); ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7); ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-32)
# Roles are from the graphs, accepted in approval round 4a. No amount or limit value is stated because none is recorded.
# Decided 7 December 2026 (steward survey, Finance 11 to 13): one limit check against the service catalog; the signature
#          result comes back here; a provider is a team vendor only once signed; shared vendors are considered first.
# Decided 7 December 2026 (Legal 1, Service Management 7): the one check sits in Contract support's signature routing;
#          within the limit a Contract support role on Governance's list of signatories signs.
# Decided 9 December 2026 (conflict 10; ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md): this capability
#          requires bss:capability/signature-routing for the one check and has none of its own; the signer is a Contract support
#          role on Governance's list of delegated signatories.
# Decided 9 December 2026 (open point 2; ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md):
#          a team's own vendor contract within its limits needs no Procurement supplier risk result; Signature routing checks only
#          that the results that apply to the route are on record, without judging them; the team makes and keeps its own result.
# Not specified because undecided: whether engaging a provider or accepting
#          terms needs the team's consensus; what follows when a commitment does not fit the budget; whether a team
#          may hold a separate contract of its own with a shared vendor; terminations and notices (a renegotiated contract or a changing amendment is measured again: P-32).
Feature: Outside service contracting
  Agreeing terms with outside service providers, with contract support, and routing
  anything above the delegated limits for signature.

  # Journey: bss:journey/contract-request-to-signature, stage 1
  Scenario: The team asks for a contract for an outside service it has decided to engage
    Given the Product Team has decided to engage an outside service provider that needs a contract
    When the Team purchasing coordinator asks the Business Support Team for a contract and gives the deal facts
    Then the request for a contract carries the commercial terms the team wants
    And whether to enter the deal, with whom and on what commercial terms stays with the Product Team

  # Rule: bss policies/contract-signature-by-delegated-authority-or-the-management-team, point 1
  Scenario: Agreed terms bind nobody until the contract is signed
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract has not been signed
    Then the corporation is not bound by the agreed terms
    And the provider is not a team vendor

  # Rule: same policy, point 3; mgmt policies/contracts-above-delegated-limits-signed-in-governance
  Scenario: A contract above the delegated limits goes to the Management Team for signature
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract is above the published delegated signature limit
    When the contract is passed on for signature
    Then the contract goes to the Management Team for signature
    And the contract is not signed under the delegated authority

  # Rule: same policy, point 2
  Scenario: A contract within the delegated limits is not sent to the Management Team
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract is within the published delegated signature limit
    When the contract is passed on for signature
    Then the contract is signed under the delegated authority
    And the contract is not brought to the Management Team for signature

  # Decision: Finance 12.
  Scenario: The signature result comes back to the team
    Given a vendor contract has been passed on for signature
    When it is signed, or returned unsigned with reasons
    Then the result reaches Outside service contracting
    And the provider becomes a team vendor in Purchasing & outside services only if the contract is signed

  # Decision: Finance 12.
  Scenario: A contract returned with reasons leaves the provider outside the team's vendors
    Given a vendor contract has been returned unsigned with reasons
    Then the provider is not a team vendor
    And the team may change the terms and pass the contract on again, or withdraw

  # Decision: Finance 13.
  Scenario: Shared vendors are considered first but do not bind the team
    Given Procurement of the Management Team has published which vendors are shared
    When the Product Team looks for an outside service provider
    Then the Team purchasing coordinator reads the published list first
    And the team considers a shared vendor that covers the need first
    And the team may choose another provider

  # Decisions: Finance 11; Legal 1 and Service Management 7 (Business Support). The limits are not yet defined.
  Scenario: A contract is tested by the one check of the limit
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    When the contract is passed on for signature
    Then it goes to Contract support's signature routing, which checks it once against the limit published in the service catalog
    And no second check of the same limit is made here
    And within the limit a Contract support role on Governance's list of signatories signs it

  # Decision: Product Development 16.
  Scenario: Hosting or a provider chosen in Product engineering is bought here
    Given Product engineering has chosen hosting or a provider as an architecture choice
    When the choice needs a contract with the provider
    Then the Team purchasing coordinator asks for the contract here with the chosen provider

  # Decision: open point 2.
  Scenario: A team's own vendor within its limits needs no supplier risk result from Procurement
    Given the provider is not a vendor every product depends on
    And the contract is within the team's limits
    When the contract is passed on for signature
    Then no supplier risk result from Procurement is required
    And Signature routing checks only that the results that apply to this route are on record
    And Signature routing does not judge those results

  # Decision: open point 2.
  Scenario: The team makes and keeps its own supplier risk result
    Given the team asks Procurement Advisory for supplier-risk guidance on its own vendor
    When Procurement Advisory gives guidance and a checklist
    Then the team makes and keeps its own supplier risk result
    And nobody outside the team approves it
    And the risk of the team vendor reaches Enterprise risk through the team's own risk report

  # Rule: bss contract contract-drafting, guarantee 6; bss policies/procurement-advice-is-advisory
  Scenario: Contract support leaves the deal with the team
    Given the Contract counsel of the Business Support Team has given the team a draft contract
    When the Product Team decides not to enter the deal
    Then no contract is passed on for signature
    And the Business Support Team neither approves nor refuses the team's decision

  # Decision: pt4-054 (fourth open register); P-32 option A (fifth open register, The Board, 11 December 2026)
  Scenario: A changed contract passes signature routing again before it is signed
    Given a signed vendor contract of the team is renegotiated
    And the amendment changes the price, the term, the scope or the terms
    When the amended contract is to be signed
    Then signature routing measures it again as it will stand after the change
    And above either limit it takes the above-limit route

  # Decision: bss3-024 (third open register); bss4-029 (fourth open register)
  Scenario: Asking for a vendor check is the team's choice
    Given the team is choosing a vendor, or renewing one
    When the team asks Security policy & risk for a vendor check, with the vendor's evidence
    Then nothing waits for the request
    And the result the team gets back is advice, never an approval of the purchase
