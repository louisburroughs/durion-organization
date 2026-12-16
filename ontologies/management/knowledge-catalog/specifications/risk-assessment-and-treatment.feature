# id: mgmt:catalog/specification/risk-assessment-and-treatment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/risk-assessment-and-treatment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, edges and mode; a proposal),
#          ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance; All domains
#          to Risk & Compliance), ontologies/management/domain-models/journey-map.md (Treating an
#          enterprise risk),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3; Strategy &
#          Governance other 18),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-030)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: the form of the risk input to delegated limits; the scoring and ranking method; a risk with no clear owner.
# See Open questions in capabilities/risk-assessment-and-treatment.md.
Feature: Risk assessment and treatment

  Scenario: A risk not yet in the register is not assessed
    Given a candidate limit, a revenue concentration or another risk is to be assessed
    And it has not been entered in the enterprise risk register
    When an assessment is asked for
    Then nothing is assessed
    And the risk is entered in the register first, and assessed before funding envelopes are set

  Scenario: A risk in the register is assessed and ranked against the risk appetite
    Given a risk is in the enterprise risk register
    And Governance has set a risk appetite
    When the Enterprise risk officer assesses the risk
    Then the risk is ranked among the risks in the register
    And the assessment says how the risk stands against the risk appetite

  Scenario: A treatment is agreed with the domain or team that owns the risk
    Given a risk in the register has been assessed
    When the Enterprise risk officer and the owning domain or team agree how the risk is to be treated
    Then the agreed treatment is recorded against the risk
    And what the owning domain or team owns is changed only by that domain or team

  Scenario: A treatment the owner has not agreed is not recorded as agreed
    Given a treatment has been put to the domain or team that owns a risk
    And the owning domain or team has not agreed it
    When the state of the risk is read
    Then the risk shows no agreed treatment

  Scenario: An agreed treatment is followed up until it is done
    Given a treatment has been agreed for a risk
    When the treatment is reported as done
    Then the register shows the risk's current state

  Scenario: An obligation a treatment creates passes to Compliance
    Given a treatment has been agreed for a risk
    And the treatment creates an obligation or a control
    When the treatment is recorded
    Then the obligation the treatment creates is passed to Compliance
