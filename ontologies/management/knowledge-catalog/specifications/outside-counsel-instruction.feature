# id: mgmt:catalog/specification/outside-counsel-instruction
# status: draft
# steward: TBD
# capability: mgmt:capability/outside-counsel-instruction
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; legal advice from a third-party expert service),
#          ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes &
#          claims; Business Support Team and Disputes & claims),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 5 and 9),
#          ontologies/management/knowledge-graph/graph.yaml (candidate; mode reason)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: whether counsel is bought through Procurement and who signs the engagement; the
# insurer's say in counsel; what choosing a firm tests; who approves counsel's bill for payment; counsel that does
# not deliver. See Open questions in capabilities/outside-counsel-instruction.md.
Feature: Outside counsel instruction

  Scenario: Outside counsel is instructed for a recorded claim on the role holder's choice
    Given a claim is recorded in Disputes & claims
    And firms have been compared and an instruction drafted with AI help
    When the Disputes and claims coordinator chooses the firm and confirms the instruction
    Then the chosen outside counsel is instructed to act for the corporation in the claim
    And the instruction is recorded with the claim
    And Defence direction knows that outside counsel is instructed

  Scenario: Nothing reaches a firm on a comparison or a draft alone
    Given firms have been compared and an instruction drafted with AI help
    And the Disputes and claims coordinator has not chosen the firm or confirmed the instruction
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
    Then the Disputes and claims coordinator's review is recorded with the engagement
    And nothing is paid from Disputes & claims
