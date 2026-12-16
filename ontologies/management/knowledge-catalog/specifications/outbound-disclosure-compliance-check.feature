# id: mgmt:catalog/specification/outbound-disclosure-compliance-check
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/outbound-disclosure-compliance-check
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance),
#          ontologies/management/domain-models/context-map.md (sections 2 and 3),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/outbound-disclosure-check;
#          mgmt:journey/capital-raise, stage 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-051)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company, mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: which material other than outward raise documents must pass the gate; material for which no obligation is published; what
# tells returned for change from stopped; material changed after it was cleared; material that left without
# passing the gate.
# See Open questions in capabilities/outbound-disclosure-compliance-check.md.
Feature: Outbound disclosure compliance check

  Scenario: Every outward raise document passes the check before it is submitted
    Given outside counsel has prepared an offering filing or a periodic disclosure
    And New or Existing investor relations is to submit it
    When the document has not been cleared by this check
    Then it is not submitted
    And it is submitted only once Compliance's half of the gate has cleared it

  Scenario: Material that meets the published obligations passes Compliance's half of the gate
    Given material for an outside audience has been brought to the disclosure gate
    And the obligations that apply to it are in the published version of the obligations register
    When the Compliance officer approves the result that the material meets those obligations
    Then Compliance's half of the disclosure gate is passed for that material

  Scenario: Material that does not meet an obligation is not cleared
    Given material for an outside audience has been brought to the disclosure gate
    And the material does not meet an obligation in the published version of the obligations register
    When the Compliance officer approves the result of the check
    Then the material is returned for change or stopped
    And the result goes to Disclosure policy in Governance as the input to the gate's one decision

  @proposed
  Scenario: A result is not given out until a role holder has approved it
    Given a result of the check has been prepared for material brought to the disclosure gate
    And the Compliance officer has not approved the result
    When the result is asked for
    Then the material is not shown as cleared against obligations

  Scenario: Compliance's result is one half of the disclosure gate
    Given Compliance's half of the disclosure gate is passed for material for an outside audience
    And the material has not been cleared under the disclosure policy
    When the material is asked to be released
    Then the material is not shown as having passed the disclosure gate

  Scenario: The check uses the obligations as published
    Given material for an outside audience has been brought to the disclosure gate
    When the material is checked against legal and regulatory obligations
    Then it is checked against the published version of the obligations register
    And no other list of obligations is used

  Scenario: In a product's sale, the check is a step of stage 7 and release waits for it
    Given a product is being sold or spun off
    And material about it is to leave the company at stage 7 of the sale
    When the material is brought to Compliance's half of the gate
    Then the check is made as a step of stage 7
    And the material does not leave the company before the outcome
