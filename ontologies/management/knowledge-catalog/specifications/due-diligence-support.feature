# id: mgmt:catalog/specification/due-diligence-support
# status: accepted
# version: 1.0.0
# steward: mgmt:role/investor-relations-officer
# capability: mgmt:capability/due-diligence-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (New investor relations),
#          ontologies/management/domain-models/context-map.md (Prospective investors; the disclosure gate),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9),
#          second confirmation cycle (Q-088)
# Not covered, because undecided: personal data in an answer; an undertaking of confidence;
# what the disclosure policy allows a prospective investor or a counterparty to see; a withdrawn request.
# See Open questions in capabilities/due-diligence-support.md.
# The second scenario rests on the capability's candidate mode (graph), not on a recorded decision.
# The last three scenarios rest on the third open register, mgmt3-055 (10 December 2026): both
# directions, one capability, the counterparty behind Strategy's anti-corruption layer; the approval
# of findings rests on the candidate mode. Sanctions and export screening of a counterparty is done
# in Compliance, not here (a note, not a condition).
Feature: Due diligence support

  Scenario: A prospective investor's due diligence request is answered with information cleared for release
    Given a prospective investor has made a due diligence request
    And the information asked for has been cleared for release under the disclosure policy
    When the Investor relations officer approves the release
    Then the prospective investor receives the answer
    And the answer holds only the information cleared for release

  @proposed
  Scenario: Nothing is released until a role holder has approved the release
    Given an answer to a due diligence request has been drafted
    When the Investor relations officer has not approved its release
    Then nothing is released to the prospective investor

  Scenario: Information not approved under the disclosure policy does not leave the company
    Given a due diligence request asks for information that is not approved under the disclosure policy
    When the request is answered
    Then that information is not released

  Scenario: Internal plans and the portfolio model are never exposed directly
    Given a due diligence request asks for an internal plan or the portfolio model
    When the request is answered
    Then neither the internal plan nor the portfolio model is handed over as it stands

  Scenario: Answering a request decides nothing about the raise or the transaction
    Given a due diligence request has been answered
    When the answer is released
    Then no term is agreed by the answer
    And the decision on the raise or the transaction remains where it sits

  Scenario: A counterparty's due diligence request on Durion is answered through Strategy
    Given a counterparty's due diligence request on Durion has been passed on through Strategy
    And the information asked for has been cleared for release under the disclosure policy
    When the Investor relations officer approves the release
    Then the answer goes back to Strategy
    And the answer holds only the information cleared for release

  Scenario: Financial diligence findings on a counterparty go back to Strategy once approved
    Given support with diligence on a counterparty has been asked for from Strategy
    And the financial diligence findings on the counterparty have been drafted
    When the Investor relations officer approves the findings
    Then the findings go to Strategy only
    And nothing about the transaction is decided by them

  Scenario: A counterparty is dealt with only through Strategy
    Given a counterparty to a company-level transaction or product sale
    When it sends a request straight to New investor relations, or an answer or finding is to be sent straight to it
    Then nothing is taken in from or sent to the counterparty directly
    And the request, the answer or the finding is routed through Strategy
