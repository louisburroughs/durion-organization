# id: mgmt:catalog/specification/financing-counsel-instruction
# status: draft
# steward: TBD
# capability: mgmt:capability/financing-counsel-instruction
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations),
#          ontologies/management/domain-models/context-map.md (section 3, External legal counsel),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/capital-raise, stage 5),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056, mgmt-057, bss-119, bss-120)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: which role instructs; who signs the engagement; what choosing a firm tests; who approves counsel's bill.
# See Open questions in capabilities/financing-counsel-instruction.md.
Feature: Financing counsel instruction

  Scenario: Financing counsel is instructed from the one named instructing subdomain
    Given a financing needs outside counsel
    And firms have been compared and an instruction drafted with AI help
    When a role holder in the instructing subdomain chooses the firm and confirms the instruction
    Then the chosen counsel is instructed for the financing
    And the instructing subdomain is named and recorded on the engagement

  Scenario: The instructing subdomain follows the matter
    Given a financing needs outside counsel
    When the instructing subdomain is named
    Then it is New investor relations for a raise from new investors
    And it is Capital planning for a credit facility or other planned capital with no investor audience
    And it is Existing investor relations for a matter with existing shareholders

  Scenario: Nothing reaches a firm on a comparison or a draft alone
    Given firms have been compared and an instruction drafted with AI help
    And no role holder has chosen the firm or confirmed the instruction
    When the instruction is asked for as sent
    Then no firm is instructed

  Scenario: The engagement is bought through Corporate purchasing
    Given financing counsel has been chosen
    When the engagement is made
    Then it is handed to Corporate purchasing in Procurement as a purchase
    And Procurement chooses no legal strategy

  Scenario: Governance and Legal do not instruct financing counsel
    Given a financing needs outside counsel
    When counsel is to be instructed from Governance, Legal or Disputes & claims
    Then no financing counsel is instructed from there

  Scenario: Legal explains Durion-side constraints on request
    Given financing counsel is to be instructed
    And a role holder asks Legal for the constraints the corporation's contracts impose
    When Legal explains them
    Then the explanation is part of the briefing
    And Legal instructs nobody

  Scenario: A financing that becomes a dispute is handed to Disputes & claims
    Given financing counsel is instructed for a financing
    When the financing becomes a dispute
    Then the matter is handed to Disputes & claims
    And the instructing subdomain supplies the facts and records
