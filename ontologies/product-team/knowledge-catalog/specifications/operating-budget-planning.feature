# id: pt:catalog/specification/operating-budget-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/team-finance-steward
# capability: pt:capability/operating-budget-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: mgmt:rag/organizational-operating-model; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026); mgmt:catalog/specification/common-operating-budget-planning; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11); ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 5); ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7); ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2); ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement other 18)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts, periods or thresholds are stated because none is recorded.
# Decided 7 December 2026 (steward survey, Finance 5 to 9 and 11): draft from the forecast, then Business Support's advice and
#          limit guidance on the draft, then the team's consensus; the agreed budget goes to the books; extra funding is a
#          separate request to Product portfolio management; an item above a limit may be planned, the Management Team decides it.
# Decided 10 December 2026 (open register 2, ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md,
#          pt2-024, Board answer 5): the hiring journey that gave "does not fit" ends; a later check gives "fits" only in a
#          new hiring journey restarted from the need, against the agreed budget in force at the time of that check.
# Not specified because undecided: which alternatives may lead to "fits" in a new journey; how long a "fits" result stands
#          (a Proposal, pt2-024 Q10); how a planned hire is costed;
#          fit with corporate personnel and budget procedures (not defined).
# Decided 5 December 2026: the need is stated, not agreed by a consensus of its own, before the check.
# Decided 5 December 2026: the check is the team's own and gives a result only; nobody approves or confirms it.
# Decided 5 December 2026: the result binds; the vacancy cannot be opened until the hire fits the existing budget.
Feature: Operating budget planning
  Drafting and agreeing the team's operating budget for the product, by consensus,
  with Business Support's budget advice.

  # Rules: pt invariants/consensus-not-voting. Decisions: Finance 5, 6 and 8.
  Scenario: The team agrees its operating budget by consensus
    Given the Team finance steward has approved a revenue and cost forecast
    And the forecast carries the revenue expectations, the capacity cost, the agreed roadmap as it stands and the people the work needs
    And the Team finance steward has drafted the operating budget for the product from the forecast
    And the Business Support Team has given budget advice and limit guidance on the draft
    When the Product Team reaches consensus on the draft
    Then the operating budget is agreed
    And the team records the decision
    And Team budget & P&L sends the agreed budget to Accounting & financial reporting of the Management Team

  # Decision: Finance 6.
  Scenario: The draft budget is not started without an approved forecast
    Given the team has no approved revenue and cost forecast
    When the Team finance steward is to draft the operating budget
    Then no draft is made
    And the inputs reach the draft only through Revenue and cost forecasting

  # Decision: Finance 5.
  Scenario: Business Support's advice and limit guidance come on the draft, before the team's consensus
    Given the Team finance steward has drafted the operating budget
    When the Business Support Team gives budget advice and limit guidance on the draft
    Then the guidance is an input to the draft
    And the Business Support Team neither approves nor refuses the draft
    And the team's consensus is the last step

  # Decisions: Procurement Advisory 2; Financial Advisory 5 and 7 (Business Support).
  Scenario: Limit guidance with values missing does not hold up the budget
    Given the Team finance steward has drafted the operating budget
    And the team has shared its product results, forecast and recorded spend with its request for advice
    And the published limits or the budget have no values yet
    When the Business Support Team gives limit guidance on the draft
    Then the guidance is recorded as "not given, values missing"
    And the stage is not skipped
    And the Product Team goes on to its consensus on the draft without waiting

  # Decision: Marketing & Analytics Enablement other 18 (Business Support).
  Scenario: Sales targets never reach the budget
    Given the Product Team has agreed sales targets in Go-to-Market
    When the Team finance steward drafts the operating budget
    Then the draft takes the revenue expectation carried in the approved forecast
    And the sales targets themselves are not an input to the draft

  # Decision: Finance 7.
  Scenario: A plan that shapes spending commits no spend until the agreed budget holds it
    Given a plan that shapes spending has been approved by its accountable role
    And the agreed operating budget does not hold it
    When spend is to be committed under the plan
    Then no spend is committed
    And the plan needs no consensus decision of its own

  # Decision: Finance 11. The limits are not yet defined.
  Scenario: An item above a limit may be planned, and the Management Team decides it
    Given the draft budget holds an item for outside buying, a contract or a credit
    And the one limit check against the value published in the service catalog says the item is above the limit
    When the Product Team agrees the budget by consensus
    Then the item stays in the plan
    And the item is not committed until the Management Team has decided it, as for signature

  # Decision: Finance 9.
  Scenario: Extra funding is a separate request to Product portfolio management
    Given a need does not fit the agreed budget after reprioritization
    When the Product Team seeks funding beyond its budget
    Then the team sends a funding request to Product portfolio management of the Management Team
    And Product portfolio management decides it with Capital planning
    And the agreed budget is unchanged until the team agrees a revised budget by consensus

  # Rules: mgmt policies/hiring-within-corporate-procedures
  # Journey: pt:journey/member-hiring, stage 2
  Scenario: The cost of a planned hire is set against the team's operating budget
    Given a need for a new member has been stated
    And the Membership coordinator has supplied the cost of the planned hire
    When the Team finance steward sets that cost against the team's operating budget
    Then the Product Team knows whether the planned hire fits its operating budget
    And the Product Team has the result before the vacancy is opened

  # Journey: pt:journey/member-hiring, stage 2. Decision of 5 December 2026 (Management domain map).
  Scenario: A planned hire that does not fit the budget stops the vacancy
    Given the Product Team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the vacancy for the planned hire is to be opened
    Then the vacancy is not opened
    And the Product Team's consensus to open the vacancy cannot be taken on that result
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team approves or confirms the result

  # Decision of 5 December 2026: the two options below were put to the steward and not chosen.
  Scenario: A hire that does not fit is not opened by the team agreeing to open it anyway
    Given the Product Team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the members of the Product Team agree to open the vacancy anyway
    Then the vacancy is not opened

  Scenario: A hire that does not fit is not opened by changing the budget first
    Given the Product Team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the Product Team changes the budget by consensus first so that the hire would fit
    Then the vacancy is not opened

  # Decision: pt2-024 (open register 2; Board answer 5).
  Scenario: A revised budget never opens the vacancy in the hiring journey that gave "does not fit"
    Given the Product Team's own check gives the result that the planned hire does not fit the team's existing operating budget
    And the Product Team later agrees a revised budget by consensus
    When the Product Team wants to hire for the same need
    Then the vacancy of the hiring journey that gave "does not fit" is not opened
    And the team starts a new hiring journey from the need
    And the new check is made against the agreed budget in force at the time of that check

  # Rules: none recorded in the catalog yet. Rests on the operating model, section 09 (evidence, working draft).
  Scenario: A planned hire does not fit the budget and Business Support helps find a path
    Given the cost of a planned hire does not fit the team's operating budget
    When the Product Team asks the Business Support Team for budget advice
    Then the Pricing and budget advisor sets out funding, phasing, pricing or cost alternatives
    And the Business Support Team neither approves nor refuses the hire
    And the Product Team decides which alternative, if any, to take
    And the vacancy stays unopened until the hire fits the existing budget

  # Rules: pt invariants/consensus-not-voting; escalation path E-0 to E-3 (open-register-3/REVISIT.md, The Board, 10 December 2026)
  Scenario: The team cannot reach consensus on the budget
    Given the Team finance steward has drafted the operating budget for the product
    And the members of the Product Team do not reach consensus on the draft
    Then the budget is not agreed
    And the budget is not settled by a majority vote or a tie-breaker
    And the Product Team may ask the Business Support Team to facilitate
    And an issue that stays unresolved is sent by the Consensus facilitator to the Management Team for a decision
    And the Management Team's decision binds the team once the team and facilitation have both failed
