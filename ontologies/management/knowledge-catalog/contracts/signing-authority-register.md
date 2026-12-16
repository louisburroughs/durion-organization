---
id: mgmt:catalog/contract/signing-authority-register
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/signing-authority-register
graph_nodes: [mgmt:capability/signing-authority-register]
sources:
  - mgmt:catalog/capability/signing-authority-register
  - mgmt:catalog/specification/signing-authority-register
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/policy/product-level-and-company-level-moves
  - mgmt:catalog/contract/corporate-restructuring-and-transactions
  - mgmt:catalog/contract/credit-facility-management
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
---

# Signing authority register: capability contract

Promises whoever is about to rely on a signature for the corporation that the answer to "may this person sign?" comes from the one list kept in Governance, and promises Capital planning that the signing authority and the bank mandate it operates the bank controls under are the ones Governance records. It operates no bank control and signs nothing. It states no law: the RAG holds no source on who may bind the corporation.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The question of authority | Which person is proposed to sign, and for which kind of matter | Whoever prepares the signature: Governance (contracts above delegated limits), Strategy (a company-level transaction), Capital planning (credit facilities, payment release); *Proposed:* Business Support's Contract support (Open: no context-map row) | yes (the person's identity; held in Governance) | for a check |
| The signal that a person with authority joins, changes role or leaves | A fact about a person's employment or role. Open: no context-map row carries it | *Proposed:* Employment & separation (graph edge); Open: Workplace technology & support (candidate journey) | yes (held in Employment & separation) | when the list is to follow a change of people |
| A change of role or delegation | That a role, an officer or a delegation has changed (for a C-level role, the board's decision as recorded) | Governance (corporate records; same subdomain) | yes | when the list is to follow a change of roles |
| The approval of a change | The board's approval (Strategy & Governance 1) | The board, through Board reporting (Governance) | no | for a change that adds or changes a signatory or the bank mandate; never for a leaver's removal (Strategy & Governance 8) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer to a check | Whether the person may sign for the kind of matter (yes / no); never the list | Whoever asked | yes (it is about a person) |
| The list of who may sign for or bind the company, including the bank mandate | *Proposed:* Who may sign, for what. Open: its content (entry, open question 1) | Governance (kept there) | yes |
| Signing authority and the bank mandate | The authority the bank controls are operated under (context-map row) | Capital planning | yes |
| A proposed change to the list | A draft for approval; never the list | Corporate secretary (`mgmt:role/corporate-secretary`); Chief executive officer (`mgmt:role/chief-executive-officer`), who prepares the change for the board (Strategy & Governance 1) | yes |

## Preconditions

1. For a check to be answered "yes": the list shows the person as able to sign for that kind of matter (specification, "Who may sign for the company is answered from the list kept in Governance"). *Proposed:* Open: who is on the list.
2. For a change to be proposed: a signal or a change of role or delegation has been received (entry, Starts when; trigger of the accepted journey `mgmt:journey/signing-authority-change`).
3. For a change that adds or changes a signatory or the bank mandate to take effect in the list: the board has approved it ("A change to the signatories or the bank mandate takes effect only on the board's approval"; Strategy & Governance 1). A leaver's removal needs no approval (guarantee 4).
4. For signing authority and the bank mandate to be made known to Capital planning: the change is in the list.

## Guarantees

1. A check is answered from the list kept in Governance and from nowhere else; nobody the list does not show is confirmed as able to bind the company ("Who may sign for the company is answered from the list kept in Governance").
2. *Proposed.* A check discloses only whether the person may sign; the list stays in Governance ("A check discloses only whether a person may sign"; proposed shape).
3. No bank control is operated here; the bank controls are operated in Capital planning under the authority recorded ("Capital planning operates the bank controls under the authority recorded").
4. When the signal that a person with signing authority leaves is received, the list no longer shows the person as able to sign, at once and without waiting for an approval ("The list is kept current when a person with signing authority leaves"; Strategy & Governance 8).
5. A change that is in the list is made known to Capital planning as signing authority and the bank mandate (same scenario; context-map row).
6. *Proposed.* A proposed change is never shown as the list (rests on the capability's secondary mode; no scenario).
7. The register signs nothing and approves no contract, transaction or payment (entry, Where it sits and open question 1; conflict 10; open register bss-013).
8. A within-limit contract is never taken to Governance as above the limit because the listed Contract support signer cannot sign: another holder of the role on the list may sign it, and otherwise it returns to the requesting team with the reason ("An unavailable within-limit signer is replaced from the list, never by Governance"; open register 2, bss2-026, *Proposal* carried in the final answer). The record of the signing is kept by Contract support, not here (bss2-027).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A check or a change is asked and nothing records who may sign for that kind of matter, or by what rule authority follows a role | `mgmt.undecided.signing-authority-not-defined` | Nobody is confirmed as able to sign (guarantee 1) | Stops and raises the open question (entry, open questions 1 and 2) |
| A change that adds or changes a signatory or the bank mandate is to take effect and the board has not approved it | `mgmt.not-ready.signing-authority-change-not-approved` | The list is unchanged; the proposal is not shown as the list (guarantee 6) | Takes the proposed change to the board through Board reporting |
| *Proposed.* An approval or a decline is given for a change that was never proposed | `mgmt.not-found.signing-authority-change-not-found` | Nothing changes | Checks whether a change was proposed |
| The board does not approve the proposed change | `mgmt.declined.signing-authority-change-declined` | The list is unchanged; *Proposed:* the reasons are recorded | A leaver's removal never comes here: it takes effect at once (guarantee 4) |
| *Proposed.* The signal that a person with authority leaves is needed and no agreed message carries it | `mgmt.undecided.authority-holder-change-signal-not-agreed` | Nothing is drawn on an invented link | Stops and raises the open question (entry, open question 5) |
| A bank control is asked of the register (an account, a payment release) | `mgmt.not-permitted.bank-control-outside-capital-planning` | No bank control is operated here (guarantee 3) | Takes it to Capital planning (`mgmt:capability/treasury-controls-administration`) |

A check answered "no" is an answer, not an error. What a caller does with it is in the caller's own contract (for example `mgmt.not-permitted.facility-signatory-not-authorized` in credit facility management).

## Rules enforced

- `mgmt:catalog/policy/signing-authority-kept-in-governance`: guarantees 1, 3 and 5, and the error for a bank control.
- `mgmt:catalog/policy/product-level-and-company-level-moves` (point 5): the check for a company-level transaction is answered here.
- Management context map, section 2 ("Personal data stays inside this domain", Human Resources; no catalog rule): the input signal about a person. How the statement applies to that signal is open.
- No external constraint is enforced: no law on who may bind the corporation, and no bank's requirement, is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/company-restructuring-or-transaction`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate restructuring and transactions (`mgmt:capability/corporate-restructuring-and-transactions`) | requires | Signing authority register | The completion of a transaction is recorded only when the documents are signed by someone who may bind the company (that contract's precondition 5), and who may is answered here |
| Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | requires | Signing authority register | The contract is signed for the corporation by an authorized signatory (outcome of `mgmt:journey/above-limit-contract-signature`, whose stage 3 is the check of signing authority); both are used in stage 7 here. That capability's contract is being written in the same run by another agent, which may word the edge differently |

No edge to Corporate records keeping inside this journey: it is used in stage 4 for the board's approval, and no source shows that the register draws on that record for a transaction's signature.

## Links

- Capability entry: [`../capabilities/signing-authority-register.md`](../capabilities/signing-authority-register.md)
- Specification: [`../specifications/signing-authority-register.feature`](../specifications/signing-authority-register.feature)
- Rules: [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md), [`../policies/product-level-and-company-level-moves.md`](../policies/product-level-and-company-level-moves.md)
- Decisions: Management domain map, Decisions from review: "Who keeps the corporation's own records and the list of who may bind it ...?"; "Who sets the C-level roles?"
- Cross-domain contracts it relies on: [`governance-to-capital-planning-signing-authority-and-the-bank-mandate`](governance-to-capital-planning-signing-authority-and-the-bank-mandate.md) (draft). None for the signal from Employment & separation or for the check by Business Support's Contract support: no context-map row carries either.

## Open questions

1. Who is on the list and by what rule it follows roles (entry, open questions 1 and 2): precondition 1 leaves it open, so today every check ends in `mgmt.undecided.signing-authority-not-defined`. Three existing codes say the same for one kind of document each (`mgmt.undecided.signing-authority-not-named`, `mgmt.undecided.ip-assignment-signatory`, `mgmt.undecided.transaction-signatory-not-named`); whether they are folded into one is for a consolidation.
2. Settled on 7 December 2026 (Strategy & Governance 1): the board approves a change to the signatories or the bank mandate. `mgmt.undecided.signing-authority-change-approval` is no longer used.
3. Settled on 7 December 2026 (Strategy & Governance 8): a leaver's authority is removed at once. `mgmt.undecided.authority-removal-timing` is no longer used.
4. Two hand-overs cross a boundary with no context-map row (the signal from Employment & separation; the check by Business Support's Contract support). Reported, not invented.
5. Guarantee 2 is a proposed shape; guarantee 6 rests on the candidate mode.
6. Settled (conflict 10, 9 December 2026): the within-limit signer is a Contract support role named on this list; which role, and who holds it, is not yet recorded.
