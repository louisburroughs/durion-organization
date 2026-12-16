# id: mgmt:catalog/specification/collective-separation-measures
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/collective-separation-measures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment &
#          separation; Compliance; Decisions from review, the record of where people work),
#          ontologies/management/domain-models/journey-map.md (Setting the people strategy and
#          workforce plan; Carrying out a collective separation),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description and
#          relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2, 3, 4)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided or without a source: which notices and consultation the law
# requires (no source in the RAG; depends on where each affected person works); what counts as
# many people at once; the criteria for naming who is affected; how long teams have to offer
# places; transfer of people to a buyer. See Open questions in capabilities/collective-separation-measures.md.
Feature: Collective separation measures

  Scenario: A collective measure is planned from a recorded cause
    Given the Management Team has agreed a workforce plan that calls for a collective measure
    When the Employment and separation officer plans the measure
    Then the plan names the workforce plan as the cause of the measure
    And the same holds where the cause is a signalled product retirement, sale, team change or company restructuring

  Scenario: The signal of a measure is sized in aggregate in workforce planning first
    Given a product retirement, sale, team change or company restructuring means many people will leave at once
    When the signal is given
    Then it goes to workforce planning in Talent acquisition, which sizes the measure in aggregate
    And the measure reaches Collective separation measures sized, with no person named

  Scenario: The people affected are named only after teams may offer them other places
    Given a sized collective measure has reached Collective separation measures
    When the people affected are to be named
    Then teams have first had the chance to offer them places in other teams
    And a team's offer is the team's own membership decision
    And a person who has taken a place a team offered is not named as affected

  Scenario: Advance notice is a condition of the separations
    Given the people affected by a collective measure have been named
    And the advance notice that applies has not been given
    When the people affected are to be passed on for the termination decision
    Then nobody is passed on

  Scenario: Notice and consultation obligations are taken for each place an affected person works
    Given a collective measure is planned
    And the employment record states where each affected person works
    When the notices and consultation that apply are determined
    Then the obligations are those Compliance has published for each of those places
    And the notices and consultation are done before the people affected are separated

  Scenario: A place of work is never assumed
    Given a collective measure is planned
    And the employment record does not state where an affected person works
    When the notices and consultation that apply are determined
    Then no place of work is assumed for that person
    And the pay benchmark is not used as the place of work

  Scenario: A collective measure does not itself end anyone's employment
    Given a collective measure has been planned and its notices and consultation are done
    When the people affected are to be separated
    Then each termination is decided as a termination decision of the Management Team
    And no team decides that a member's employment ends

  Scenario: The measure hands nobody to Payroll & benefits
    Given the people affected by a collective measure are being separated
    When their final pay and benefits are due
    Then offboarding hands each person's final pay to Payroll & benefits
    And the measure itself pays nothing and hands nobody to Payroll & benefits

  Scenario: Everyone the measure separates is offered outplacement
    Given a person is separated in a collective measure
    When the person's separation is carried out
    Then the person is offered outplacement support
