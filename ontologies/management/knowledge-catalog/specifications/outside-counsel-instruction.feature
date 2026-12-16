# id: mgmt:catalog/specification/outside-counsel-instruction
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/outside-counsel-instruction
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; legal advice from a third-party expert service),
#          ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes &
#          claims; Business Support Team and Disputes & claims),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 5 and 9),
#          ontologies/management/knowledge-graph/graph.yaml (candidate; mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14, 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-18)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: who signs the engagement; the policy's consent terms; what choosing a firm tests; who approves counsel's bill for payment; counsel that does
# not deliver. See Open questions in capabilities/outside-counsel-instruction.md.
Feature: Outside counsel instruction

  Scenario: Outside counsel is instructed for a recorded claim on the role holder's choice
    Given a claim is recorded in Disputes & claims
    And firms have been compared and an instruction drafted with AI help
    When the Disputes and claims lead chooses the firm and confirms the instruction
    Then the chosen outside counsel is instructed to act for the corporation in the claim
    And the instruction is recorded with the claim
    And Defence direction knows that outside counsel is instructed

  @proposed
  Scenario: Nothing reaches a firm on a comparison or a draft alone
    Given firms have been compared and an instruction drafted with AI help
    And the Disputes and claims lead has not chosen the firm or confirmed the instruction
    When the instruction is asked for as sent
    Then no firm is instructed

  Scenario: Counsel for a dispute is instructed from Disputes & claims only
    Given a dispute or claim of the corporation needs outside counsel
    When counsel is to be instructed from Business Support's Legal domain or from another subdomain
    Then no counsel is instructed from there
    And the instruction is made from Disputes & claims

  Scenario: Counsel is briefed with the legal background and earlier advice Business Support supplies
    Given outside counsel is to be instructed for a claim
    And Business Support's Legal domain has supplied the legal background and earlier advice for the case
    When the instruction is drafted
    Then that background and earlier advice is part of the briefing of counsel
    And Business Support's Legal domain instructs nobody

  Scenario: Counsel's bill is reviewed in Disputes & claims and is not paid here
    Given outside counsel acting for the corporation has sent a bill
    When the bill is reviewed against the instruction, with AI help
    Then the Disputes and claims lead's review is recorded with the engagement
    And nothing is paid from Disputes & claims

  Scenario: Counsel for a government inquiry is instructed from Disputes & claims through Procurement
    Given a government inquiry is led in Compliance and needs outside counsel
    When counsel is to be engaged
    Then the counsel is instructed from Disputes & claims
    And the engagement is bought through Corporate purchasing in Procurement
    And no counsel is instructed from Compliance

  Scenario: Counsel for an insured claim follows the policy's consent terms
    Given a claim is insured
    When outside counsel is to be instructed
    Then the policy's consent terms are first checked through Insurance programme management
    And the choice and instruction of counsel follow them
