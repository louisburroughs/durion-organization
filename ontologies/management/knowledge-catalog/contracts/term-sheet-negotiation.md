---
id: mgmt:catalog/contract/term-sheet-negotiation
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/term-sheet-negotiation
graph_nodes: [mgmt:capability/term-sheet-negotiation]
sources:
  - mgmt:catalog/capability/term-sheet-negotiation
  - mgmt:catalog/specification/term-sheet-negotiation
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/signing-authority-register
  - mgmt:catalog/contract/capital-allocation
  - mgmt:catalog/contract/due-diligence-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-03)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-12)
---

# Term sheet negotiation: capability contract

Promises the corporation that a term sheet is agreed with a prospective investor only after the Management Team's consensus and the board's approval, by a person who may bind the company, with the terms assessed against the capital plan first and the documents supported by outside legal counsel and cleared at the compliance gate, and that modelling or comparing terms agrees nothing. It files no offering and receives no capital. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The terms on offer | The terms a prospective investor puts forward or answers | Prospective investors (external party, through an anti-corruption layer); held in New investor relations | yes: the identity of the prospective investor and of the people acting for it | always |
| The capital plan and the funding need | What the terms are assessed against (context map: "Funding needs") | Capital planning (same domain); Treasurer | no | always |
| The assessment of the terms against the capital plan | The Treasurer's assessment (graph, candidate role edge) | Capital planning (same domain); Treasurer | no | always, before a term sheet is agreed |
| That the person agreeing may bind the company | The answer to a check of signing authority (yes / no) | Governance (signing authority register). *Proposed:* Open: no row carries it to New investor relations, and what the board's authorisation for the CEO to sign financing documents must state (the CEO signs as the board authorises: R-03, K-12) | yes (it is about a person; held in Governance) | always, before a term sheet is agreed |
| Legal support of the term sheet and financing documents | That outside legal counsel has supported them (Finance & Investor Relations 2) | External party: outside legal counsel, engaged through Corporate purchasing and instructed by New investor relations for a raise from new investors (point 5) | no | always, before a term sheet is agreed |
| The Management Team's agreement of the terms | That the Management Team agreed them by consensus (Finance & Investor Relations 2) | Consensus decisions & escalation (Team Management) | no | always, before a term sheet is agreed |
| The board's approval of the terms | That the board approved them, brought back through Board reporting (Finance & Investor Relations 2) | Governance (Board reporting) | no | always, before a term sheet is agreed |
| That the term sheet has cleared the compliance gate | The gate's result for the document (Finance & Investor Relations 14) | Compliance (Outbound disclosure compliance check) and Governance | no | always, before a term sheet goes to the investor |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Modelled terms and compared options | Options for the people who negotiate | Investor relations officer; Chief executive officer; Treasurer | no |
| The agreed term sheet | The terms agreed with the prospective investor | Prospective investors (external party); New investor relations (the offering filing, same subdomain) | yes (the investor's identity) |
| *Proposed.* That the negotiation ended without a term sheet | The outcome | New investor relations | yes (the investor's identity) |
| That the investor is committed | The financing documents are signed (Finance & Investor Relations 15) | New investor relations (the investor stays there until the capital is received) | yes (the investor's identity) |

## Preconditions

1. A prospective investor has put terms forward or is ready to discuss them (context map, external parties: "pitches, due diligence, term sheets"; "Terms on offer are assessed against the capital plan before they are agreed", Given).
2. The capital plan shows the funding need the raise is sized to (context map, Capital planning to New investor relations; made true in stage 1 of the journey).
3. For agreeing: the Treasurer's assessment of the terms against the capital plan is to hand ("Terms on offer are assessed against the capital plan before they are agreed").
4. For agreeing: the signing authority register shows that the person agreeing may bind the company in this matter ("A term sheet is agreed for the company by a person who may bind it", third Given; signing authority policy, point 1).
5. For agreeing: the Management Team has agreed the terms by consensus and the board has approved them through Board reporting ("The terms of a raise are agreed by the Management Team and approved by the board"; Finance & Investor Relations 2).
6. For sending a term sheet to the investor: it has cleared the compliance gate ("The term sheet passes the compliance gate before it goes to the investor"; Finance & Investor Relations 14).

## Guarantees

1. No term sheet is agreed before the terms have been assessed against the capital plan ("Terms on offer are assessed against the capital plan before they are agreed").
2. *Proposed.* Modelling terms and comparing options agrees nothing; the terms are negotiated and agreed by a person ("A person negotiates and agrees; modelling terms agrees nothing"; rests on the capability's candidate mode).
3. A term sheet stands as agreed only when a person who may bind the company in this matter has agreed it ("A term sheet is agreed for the company by a person who may bind it").
4. Agreeing a term sheet files no offering and receives no capital ("Agreeing a term sheet files nothing and receives no capital").
5. No list of who may bind the company is kept here (signing authority policy, points 1 and 2; no scenario).
6. No term sheet stands as agreed without the Management Team's consensus and the board's approval ("Terms the board has not approved are not agreed").
7. Outside legal counsel supports the term sheet and financing documents ("Outside legal counsel supports the financing documents").
8. No term sheet leaves the company without clearing the compliance gate ("The term sheet passes the compliance gate before it goes to the investor").
9. An investor counts as committed once the financing documents are signed, and not before ("An investor counts as committed once the financing documents are signed").

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A term sheet is to be agreed and the terms have not been assessed against the capital plan | `mgmt.not-ready.terms-not-assessed-against-capital-plan` (*new*) | Nothing is agreed (guarantee 1) | Obtains the assessment |
| The capital plan shows no sized funding need | `mgmt.not-ready.funding-need-not-sized` (*new*, shared with investor pitching) | No assessment is made on an assumed plan | Takes it to Capital planning |
| *Proposed.* The terms on offer do not fit the capital plan | `mgmt.undecided.terms-outside-capital-plan` (*new*) | Nothing is agreed on them; the capital plan is not changed here | Stops and raises the open question (entry, open question 4) |
| *Proposed.* What the board's authorisation for the CEO to sign must state is not recorded (R-03, K-12) | `mgmt.undecided.signing-authority-not-defined` | Nothing is agreed on an assumed authority (guarantee 3) | Stops and raises the open question with Governance (entry, open question 1) |
| The person who would agree is not on the signing list for this matter | `mgmt.not-permitted.signatory-not-on-signing-list` | The term sheet does not stand as agreed | Has a person who may bind the company agree it |
| A term sheet is to be agreed and the board has not decided the terms | `mgmt.not-ready.board-decision-not-given` | Nothing is agreed (guarantee 6) | Waits for the board's decision through Board reporting |
| The board did not approve the terms | `mgmt.declined.board-approval-not-given` | No term sheet stands (guarantee 6) | *Proposed:* Open: what follows a refusal is not recorded |
| A term sheet is to go to the investor and has not cleared the compliance gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | It does not leave the company (guarantee 8) | Takes it through the gate |
| *Proposed.* The company's people end the negotiation without agreeing | `mgmt.declined.term-sheet-not-agreed` (*new*) | No term sheet stands; nothing is filed | Open: whether the raise goes on with other prospective investors |
| *Proposed.* The prospective investor withdraws | `mgmt.withdrawn.prospective-investor-withdrew` (*new*, shared with investor pitching) | No term sheet stands with that investor | Open |

## Rules enforced

- `mgmt:catalog/policy/signing-authority-kept-in-governance`: precondition 4, guarantees 3 and 5.
- Management context map, Capital planning to New investor relations, "Raises are sized to the plan" (no catalog entry): preconditions 2 and 3, guarantee 1.
- The capability's candidate mode (graph): guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Raising capital from new investors* (`mgmt:journey/capital-raise`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Term sheet negotiation | requires | Capital allocation (`mgmt:capability/capital-allocation`) | Precondition 2 (the capital plan shows the funding need) holds only because the capital plan produced it (stage 1) |
| Due diligence support (`mgmt:capability/due-diligence-support`) | precedes | Term sheet negotiation | Order only: stage 4 before stage 5. No source says terms wait for every answer |
| Term sheet negotiation | precedes | Offering filings (`mgmt:capability/offering-filings`) | Order only: stage 5 before stage 6. That a filing rests on an agreed term sheet is likely but stated in no source, so no `requires` |
| Term sheet negotiation | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 5 (Finance & Investor Relations 2). Now in the graph |
| Term sheet negotiation | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Precondition 6 (Finance & Investor Relations 14). Now in the graph |

No edge is reported to Signing authority register (`mgmt:capability/signing-authority-register`): precondition 4 rests on it, but it is not a capability of this journey.

## Links

- Capability entry: [`../capabilities/term-sheet-negotiation.md`](../capabilities/term-sheet-negotiation.md)
- Specification: [`../specifications/term-sheet-negotiation.feature`](../specifications/term-sheet-negotiation.feature)
- Rules: [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it"; "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: none. [`governance-to-capital-planning-signing-authority-and-the-bank-mandate`](governance-to-capital-planning-signing-authority-and-the-bank-mandate.md) carries signing authority to Capital planning only.

## Open questions

1. Precondition 4 has no link that carries it to New investor relations. The CEO signs financing documents as the board authorises (R-03, K-12); what the authorisation must state is open (entry, open question 1).
2. Legal support is settled (outside legal counsel, Finance & Investor Relations 2); counsel is engaged through Corporate purchasing and instructed by New investor relations for a raise from new investors, and Legal advises and does not instruct (point 5), and `mgmt.undecided.legal-support-for-financing-documents` is no longer raised here. Leftover L5 (confirmed 9 December 2026): the link to External legal counsel is a two-way external-party link through the anti-corruption layer (instruction from the named instructing subdomain; advice, drafts and filings back); stage 5 of the capital raise uses the Investor relations officer, the Chief executive officer and the Corporate buyer, with Business Support's Regulatory advisor advising on request in place of Contract counsel. Which role instructs for Capital planning and Existing investor relations stays open for Finance & Investor Relations.
3. Approval is settled (Management Team consensus, then the board, Finance & Investor Relations 2); `mgmt.undecided.term-sheet-approval-authority` is no longer raised here. No context-map row carries the matter from New investor relations to Board reporting, or the compliance gate's result to New investor relations.
4. Terms that do not fit the capital plan (entry, open question 4).
5. The edge to Offering filings is `precedes` only; if the steward confirms a filing can be made only on an agreed term sheet it becomes `requires`.
