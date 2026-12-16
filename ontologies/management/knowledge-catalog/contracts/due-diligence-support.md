---
id: mgmt:catalog/contract/due-diligence-support
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/due-diligence-support
graph_nodes: [mgmt:capability/due-diligence-support]
sources:
  - mgmt:catalog/capability/due-diligence-support
  - mgmt:catalog/specification/due-diligence-support
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/contract/corporate-restructuring-and-transactions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-088)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055)
---

# Due diligence support: capability contract

Promises a prospective investor that a due diligence request is answered, and promises the corporation that nothing is released until the accountable role holder has approved the release and that only information approved under the disclosure policy leaves. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The due diligence request | What information is asked for, and by which prospective investor | Prospective investors (external party, through an anti-corruption layer); held in New investor relations | yes: the identity of the prospective investor and of the people acting for it | always |
| Financial statements and accounting records | The statements and records asked for (graph, role edge) | Accounting & financial reporting (same domain); Financial controller | no. *Proposed:* Open: accounting records may show persons (entry, open question 4) | when asked for |
| Cash, funding and credit facility information | The information asked for (graph, role edge) | Capital planning (same domain); Treasurer | no | when asked for |
| *Proposed.* Corporate records | Open: no context-map row carries them to New investor relations (entry, open question 5) | Governance | Open | Open |
| That the information is cleared for release | That it is approved under the disclosure policy and has passed the disclosure gate | Governance and Compliance (context map, section 3). *Proposed:* Open: no row carries the disclosure policy to New investor relations | no | always, before a release is approved |
| The request for financial diligence on a counterparty | For diligence Durion performs on the counterparty to a company-level transaction or product sale, which Strategy leads: the counterparty, the transaction or product sale, the financial questions, and when (Strategy & Governance 9; second confirmation cycle, Q-088) | Strategy, on the row Strategy to New investor relations (context-map row Strategy – New investor relations, both ways) | no by kind; open where the counterparty is a person | when Strategy asks for this capability's support |
| A counterparty's due diligence request on Durion | What the counterparty to a company-level transaction or product sale asks to know about Durion. The counterparty stays behind Strategy's anti-corruption layer, so the request comes through Strategy, never straight from the counterparty (third open register, mgmt3-055) | Strategy (context-map row Strategy – New investor relations, both ways) | yes: the identity of the counterparty and of the people acting for it | when a counterparty asks |
| The approval of the release | That the accountable role holder has approved the release | Investor relations officer | no | always, before anything is released |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer released | The information cleared for release that answers the request | Prospective investors (external party, through an anti-corruption layer) | *Proposed:* Open: whether an answer may hold personal data (entry, open question 4) |
| The drafted answer, for approval | The answer as found and drafted | Investor relations officer | *Proposed:* Open, as above |
| *Proposed.* What was released, in the investor record | *Proposed:* shape only; what the record holds is not stated (entry, open question 6) | New investor relations | yes (the investor's identity) |
| Financial diligence findings on the counterparty | The financial side only of the diligence Strategy leads: the counterparty's financial standing and the other financial findings the request asks for, approved by the accountable role holder. It decides nothing about the transaction (Q-088; mgmt3-055) | Strategy, on the same row | no by kind; open where the counterparty is a person |
| The answer released, for the counterparty | The information cleared for release that answers a counterparty's request on Durion; Strategy passes it to the counterparty behind its anti-corruption layer (mgmt3-055) | Strategy (context-map row Strategy – New investor relations, both ways) | *Proposed:* Open, as for an investor's answer (entry, open question 4) |

## Preconditions

1. A prospective investor has made a due diligence request (context map, external parties; specification, "A prospective investor's due diligence request is answered with information cleared for release", first Given), or Strategy has passed on a counterparty's due diligence request on Durion ("A counterparty's due diligence request on Durion is answered through Strategy"; third open register, mgmt3-055).
2. The information asked for has been supplied by the subdomain that holds it (graph, role edges of the Financial controller and the Treasurer).
3. The information has been cleared for release under the disclosure policy (same scenario, second Given; context map, "ACL: disclosure gate").
4. For financial diligence on a counterparty: Strategy has asked for this capability's support on row 167 ("Financial diligence findings on a counterparty go back to Strategy once approved"; Q-088).

## Guarantees

1. A due diligence request is answered with information cleared for release, and with nothing else ("A prospective investor's due diligence request is answered with information cleared for release").
2. *Proposed.* Nothing is released until the accountable role holder has approved the release; a drafted answer releases nothing by itself ("Nothing is released until a role holder has approved the release"; rests on the capability's candidate mode).
3. Information not approved under the disclosure policy does not leave the company ("Information not approved under the disclosure policy does not leave the company").
4. Internal plans and the portfolio model are never exposed directly ("Internal plans and the portfolio model are never exposed directly").
5. Answering a request agrees no term and takes no decision on the raise or the transaction ("Answering a request decides nothing about the raise or the transaction"; entry, Where it sits).
6. A counterparty's due diligence request on Durion is answered under the same disclosure gate and the same approval as an investor's (guarantees 1 to 4), and the answer goes back to Strategy; this capability takes nothing from, and sends nothing to, the counterparty directly ("A counterparty's due diligence request on Durion is answered through Strategy"; "A counterparty is dealt with only through Strategy"; third open register, mgmt3-055).
7. Financial diligence findings on a counterparty go only to Strategy, only once the accountable role holder has approved them, and decide nothing about the transaction ("Financial diligence findings on a counterparty go back to Strategy once approved"; Q-088; mgmt3-055). Sanctions and export screening of a counterparty is done in Compliance, not here (a note, not a condition: mgmt3-055).

## Error behaviour

No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A release is to be approved or made and the information has not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | Nothing is released (guarantee 3) | Take it through the disclosure gate |
| *Proposed.* An answer is to be released and the accountable role holder has not approved the release | `mgmt.not-ready.due-diligence-release-not-approved` | Nothing is released (guarantee 2) | Take the drafted answer to approval |
| *Proposed.* The accountable role holder declines the release | `mgmt.declined.due-diligence-release-not-approved` | The drafted answer does not stand and nothing is released | Change the answer and propose it again |
| *Proposed.* The information asked for is not held, or has not been supplied | `mgmt.not-found.due-diligence-information-not-held` | Nothing is made up to fill the answer | Ask the subdomain that holds it; Open: what the investor is told |
| *Proposed.* What the disclosure policy allows this recipient to see, or whether an undertaking of confidence is needed first, is not recorded | `mgmt.undecided.disclosure-clearance-for-due-diligence` | Nothing is released on an assumption | Stops and raises the open question (entry, open questions 2 and 3) |
| A counterparty's request arrives straight from the counterparty, or an answer or finding is to be sent straight to it | `mgmt.not-permitted.counterparty-contact-outside-strategy` (third open register, mgmt3-055) | Nothing is taken in from, or sent to, the counterparty directly (guarantee 6) | Routes the request, the answer or the finding through Strategy |
| *Proposed.* Financial diligence findings on a counterparty are to go to Strategy and the accountable role holder has not approved them | `mgmt.not-ready.due-diligence-release-not-approved` (meaning to be widened) | Nothing goes to Strategy (guarantee 7) | Take the drafted findings to approval |
| *Proposed.* The request asks for personal data | `mgmt.undecided.personal-data-in-due-diligence` | No personal data is released | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The prospective investor withdraws the request | `mgmt.withdrawn.due-diligence-request-withdrawn` | Nothing further is released. Open: what happens to what was released | Open |

## Rules enforced

- Management context map, section 2 ("ACL: disclosure gate") and section 3 (no catalog entry yet; the disclosure policy sits in Governance): precondition 3, guarantees 3 and 4.
- `mgmt:catalog/policy/product-level-and-company-level-moves`: guarantee 5 (the transaction is led and decided in Strategy, not here).

## Related capabilities

Edges to other capabilities of the journey *Company-level restructuring, merger, acquisition or exit* (`mgmt:journey/company-restructuring-or-transaction`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | precedes | Due diligence support | Order only: stage 2 before stage 3. The Treasurer's information is an input, but no source says it is the cash forecast, so no `requires` |
| Capital allocation (`mgmt:capability/capital-allocation`) | precedes | Due diligence support | Order only: stage 2 before stage 3 |
| Due diligence support | parallel_with | Contract drafting (`bss:capability/contract-drafting`) | Both are in stage 3; no source makes one wait for the other |
| Due diligence support | precedes | Board reporting (`mgmt:capability/board-reporting`) | Order only: stage 3 before stage 4 |

No edge is reported to Disclosure policy (`mgmt:capability/disclosure-policy`, stage 8 in this journey): precondition 3 rests on it, but the journey places it at the communication stage and no row carries the policy to New investor relations (open question 2).

## Links

- Capability entry: [`../capabilities/due-diligence-support.md`](../capabilities/due-diligence-support.md)
- Specification: [`../specifications/due-diligence-support.feature`](../specifications/due-diligence-support.feature)
- Rules: [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"; "Who owns restructuring, mergers, acquisitions and exit?"
- Cross-domain contracts it relies on: [`new-investor-relations-to-strategy-due-diligence-findings-and-answers`](new-investor-relations-to-strategy-due-diligence-findings-and-answers.md) (row 167 with Strategy, both directions; fourth open register, mgmt4-007). Prospective investors are an external party, not a domain. The row "Compliance to New investor relations, Securities and offering rules" is for Compliance to write, as the owner of what is exposed.

## Open questions

1. *Settled* (third open register, mgmt3-055, 10 December 2026): both directions, one capability. A counterparty's diligence on Durion is answered here, under the same gate and approval as an investor's, and diligence Durion performs on a counterparty gets its financial side here (Strategy & Governance 9; Q-088); in both the counterparty stays behind Strategy's anti-corruption layer. Guarantees 6 and 7, two operations and three scenarios are written; `mgmt.undecided.due-diligence-for-transaction-counterparty` is no longer raised (to retire). The row Strategy – New investor relations carries both directions, and the cross-domain contract `new-investor-relations-to-strategy-due-diligence-findings-and-answers` realizes it (mgmt4-007).
2. Precondition 3 has no link that makes it true for New investor relations: the context map carries the disclosure policy to Existing investor relations only (entry, open question 2).
3. Whether an undertaking of confidence comes first (entry, open question 3).
4. Whether personal data may be in an answer (entry, open question 4). The personal-data cells follow from the answer.
5. The record of what was released is *Proposed* shape; no guarantee rests on it (entry, open question 6).
6. `mgmt.not-ready.disclosure-gate-not-passed` is defined in `errors.md` for a covenant report; it is reused here with the same meaning for a due diligence answer, and its wording there needs widening.
