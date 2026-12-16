# id: bss:catalog/specification/outside-counsel-engagement
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/outside-counsel-engagement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Decisions from review, disputes and
#          litigation; Scope decisions, Buying services from outside),
#          ontologies/business-support/domain-models/context-map.md (section 3, External law firms),
#          ontologies/business-support/domain-models/journey-map.md (Responding to a capacity shortfall;
#          Engagement of outside counsel for specialist advice),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 2),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-105),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-02, P-05)
# rules: none linked as enforced; bss:catalog/policy/legal-advice-from-third-party-expert-service is related
#        (whether an external law firm is that service is open).
# Which role buys is answered (The Board, R-02, bss3-070: the Regulatory advisor); a fee above the outside-buying
# limit takes the above-limit route (P-05). Not covered, because undecided: a firm that cannot deliver outside a capacity shortfall;
# a brief that identifies a person. See Open questions in
# capabilities/outside-counsel-engagement.md.
Feature: Outside counsel engagement
  Specialist advice is obtained from external law firms and translated into Durion's own terms.

  Scenario: Specialist advice from an external law firm is given in Durion's own terms
    Given a question needs expertise the Legal domain does not hold
    And a person holding the Regulatory advisor role has briefed an external law firm
    When the firm has given its advice
    Then the one who needs it has the advice in Durion's own terms
    And the firm's own terms do not become Business Support's model

  Scenario: An external law firm is instructed only by a person holding the role
    Given a brief for an external law firm has been prepared with AI help
    When no person holding the Regulatory advisor role has instructed the firm
    Then nothing has been put to the firm

  Scenario: Counsel for a dispute or litigation is not instructed here
    Given the need is for counsel on a dispute or litigation
    When outside counsel engagement is asked for
    Then no external law firm is instructed through this capability
    And the need is referred to the Management Team's Disputes & claims, where such counsel is instructed

  Scenario: Counsel for a financing is not instructed here
    Given the need is for counsel on a financing, such as a raise from new investors or a credit facility
    When outside counsel engagement is asked for
    Then no external law firm is instructed through this capability
    And the need is referred to Finance & Investor Relations, where one named subdomain instructs the counsel through Corporate purchasing
    And Legal advises that subdomain on request and does not instruct the counsel

  Scenario: In a capacity shortfall outside counsel follows the team's choice of remedy
    Given demand for the Legal domain's services exceeds Business Support's capacity
    And the Business Support Team has chosen outside help as the remedy by consensus
    When specialist advice is obtained from an external law firm
    Then the advice is given in Durion's own terms to the one who needs it
    And the choice of remedy stays the Business Support Team's

  Scenario: In a capacity shortfall outside counsel takes more of the work and never stands in for the roles
    Given the Business Support Team has chosen outside help for the Legal domain's work in a capacity shortfall
    When outside counsel takes on more of the work
    Then a person holding a Business Support role still instructs it and approves its work
    And no instruction or approval is moved to outside counsel or to the Management Team
    And cover for that role is found in the team's own capacity planning

  Scenario: In a capacity shortfall Business Support buys outside counsel from its own budget before the engagement
    Given the Business Support Team has chosen outside help for the Legal domain's work in a capacity shortfall
    When outside counsel is to be engaged
    Then Business Support has first bought the firm's services from its own team budget, within its limits
    And the purchase went through sourcing advice, a contract and signature routing before the engagement

  Scenario: Outside a capacity shortfall Business Support buys outside counsel for its own legal work the same way
    Given a question or draft in the Legal domain's own advice, drafting or IP work needs an external law firm
    And there is no capacity shortfall
    When outside counsel is to be engaged
    Then Business Support has first bought the firm's services from its own team budget, against the published outside-buying limit
    And Procurement Advisory has given sourcing options advice, quote comparison or vendor selection guidance only where asked, buying nothing and confirming no spend
    And neither the requesting team nor the Management Team's Procurement has bought it

  Scenario: A matter that becomes a claim passes to Disputes & claims
    Given an external law firm has been engaged here for specialist advice
    When the matter becomes a dispute or claim
    Then the matter passes to the Management Team's Disputes & claims
    And no counsel is instructed on the dispute or claim through this capability

  Scenario: The owning role starts the engagement and the work coordinator only coordinates
    Given outside help has been chosen for the Legal domain's work in a capacity shortfall
    When the engagement with the firm starts
    Then a person holding the Regulatory advisor role starts it
    And the Business Support work coordinator only coordinates

  Scenario: A firm that does not deliver returns the matter to the choice of remedy
    Given an external law firm was engaged as outside help in a capacity shortfall
    When the firm does not deliver its advice
    Then no advice is written in its place
    And the matter returns to the Business Support Team's choice of remedy
