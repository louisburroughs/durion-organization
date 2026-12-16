# id: pt:catalog/specification/facilitation-and-mediation-requests
# status: accepted
# version: 1.0.0
# steward: pt:role/consensus-facilitator
# capability: pt:capability/facilitation-and-mediation-requests
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/facilitation-and-mediation-requests);
#          ontologies/product-team/domain-models/context-map.md (Business Support Team row "conflict coaching");
#          ontologies/business-support/domain-models/journey-map.md ("Facilitating a team's consensus decision", stage 1);
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Does Business Support act
#          as a neutral go-between (a mediator) inside a team?");
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          pt:catalog/contract/consensus-decision-making (guarantee 8); bss:catalog/contract/consensus-facilitation
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 11): every
#          request for help in a disagreement goes through this capability, which gains a check of remaining steps; the
#          Consensus facilitator may also offer it after a failed facilitation; any member may ask alone.
#          (ontologies/business-support/domain-models/decisions-steward-survey.md, Coaching & Advice 4): a person asks
#          and AI may only draft; the team's own operation is the request; the team's record closes when Business
#          Support reports that the help has ended.
# Decided (Coaching & Advice 4; Product Team context map, row "Requests for consensus facilitation on any matter
#          ..."): the request reaches Business Support through Service request intake on that row.
#          (ontologies/management/domain-models/decisions-steward-survey.md, Strategy & Governance 7): every matter
#          goes to consensus facilitation before escalation. Carried through 10 December 2026
#          (open-register-2/CONFIRMATIONS.md, point 16).
# Not specified because undecided: what the request says about the matter and the members; what happens when a
#          request is withdrawn or changed. See Open questions in capabilities/facilitation-and-mediation-requests.md.
Feature: Facilitation, coaching and advice requests
  Asking Business Support for consensus facilitation, coaching or advice when the team cannot reach consensus or
  settle a disagreement on its own. The team and its members stay the ones who settle it.

  Scenario: A team that cannot reach consensus asks Business Support for consensus facilitation
    Given the team has not reached consensus on a matter it must decide collectively
    When the team asks Business Support for consensus facilitation
    Then Business Support is asked to facilitate the team's discussion
    And the matter stays undecided until the team itself reaches consensus
    And nothing is decided for the team by the asking

  Scenario: Members in a disagreement ask for conflict coaching and advice
    Given members of the team have not settled a disagreement on their own
    When conflict coaching and advice are asked of Business Support
    Then Business Support is asked to coach the people in the disagreement and to advise them
    And the members stay the ones who settle the disagreement

  Scenario: Business Support is not asked to settle the matter or to act as a go-between
    Given the team has not reached consensus on a matter
    When a request would have Business Support decide the matter or act as a neutral go-between within the team
    Then no such request is made of Business Support
    And the team can still ask for consensus facilitation, coaching or advice

  Scenario: A hiring decision without consensus is taken to consensus facilitation before it is escalated
    Given the team has not reached consensus on opening a vacancy or on selecting a candidate
    When the team takes the matter further
    Then consensus facilitation is asked of Business Support first
    And the matter is escalated to the Management Team only if it stays unresolved after facilitation

  # Management decisions steward survey, Strategy & Governance 7.
  Scenario: Any matter without consensus is taken to consensus facilitation before it is escalated
    Given the team has not reached consensus on a matter that is not a hiring decision and not a reserved matter
    When the team takes the matter further
    Then consensus facilitation is asked of Business Support first
    And the matter is escalated to the Management Team only if it stays unresolved after facilitation

  Scenario: The team decides without asking for help
    Given the team is working on a matter that is not a hiring decision without consensus
    When the team does not ask Business Support for help
    Then the team's own decision-making goes on
    And no approval from Business Support is needed for the team to decide

  # Steward survey, Management 11 (7 December 2026).
  Scenario: Any member may ask for help alone
    Given members of the team have not settled a disagreement on their own
    When one member asks for conflict coaching and advice without the team's agreement
    Then the request is made of Business Support through Facilitation, coaching and advice requests
    And the members stay the ones who settle the disagreement

  # Steward survey, Management 11 (7 December 2026).
  Scenario: A check of remaining steps is asked for through the same route
    Given Business Support's consensus facilitation has been tried and the team has still not reached consensus
    When the Consensus facilitator offers a check of the steps that remain before escalation, or a member asks for one
    Then the check is asked of Business Support through Facilitation, coaching and advice requests
    And the team still decides whether to escalate

  # Business Support steward survey, Coaching & Advice 4 (7 December 2026).
  Scenario: A person asks and AI only drafts the request
    Given a member wants Business Support's help in a disagreement
    When an AI agent has drafted the request
    Then the request is made only when a person asks
    And the team's own request is the request Business Support receives

  # Business Support steward survey, Coaching & Advice 4 (7 December 2026).
  Scenario: The team's record of a request closes when Business Support reports that the help has ended
    Given the team has asked Business Support for help and the request is open
    When Business Support reports that the help has ended
    Then the team's record of the request is closed
    And nothing that was said in the help is added to the team's records
