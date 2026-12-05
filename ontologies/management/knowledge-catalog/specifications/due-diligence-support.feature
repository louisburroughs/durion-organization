# id: mgmt:catalog/specification/due-diligence-support
# status: draft
# steward: TBD
# capability: mgmt:capability/due-diligence-support
# sources: ontologies/management/domain-models/domain-map.md (New investor relations),
#          ontologies/management/domain-models/context-map.md (Prospective investors; the disclosure gate)
# Not covered, because undecided: a request from the other party to a merger, acquisition or exit;
# diligence Durion performs on a target; personal data in an answer; an undertaking of confidence;
# what the disclosure policy allows a prospective investor to see; a withdrawn request.
# See Open questions in capabilities/due-diligence-support.md.
# The second scenario rests on the capability's candidate mode (graph), not on a recorded decision.
Feature: Due diligence support

  Scenario: A prospective investor's due diligence request is answered with information cleared for release
    Given a prospective investor has made a due diligence request
    And the information asked for has been cleared for release under the disclosure policy
    When the Investor relations officer approves the release
    Then the prospective investor receives the answer
    And the answer holds only the information cleared for release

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
