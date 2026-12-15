---
id: mgmt:catalog/capability/signing-authority-register
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/signing-authority-register]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, who keeps the corporation's own records and the list of who may bind it)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability and roles)
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
---

# Signing authority register

Maintains the list of who may sign for or bind the company, including the bank mandate, and keeps it current as people and roles change.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The bank controls that work under the list are operated in Capital planning (`mgmt:capability/treasury-controls-administration`), not here. The corporation's other records (the register of directors and officers, board minutes and resolutions) are kept in Governance too, in `mgmt:capability/corporate-records-keeping`.

## Roles

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; preparing a change to the signatory list and bank mandate for the board, Strategy & Governance 1); Board member (`mgmt:role/board-member`; approval of changes to the list of who may bind the corporation, by the board as a group).
- In the candidate journeys that use it: the Treasurer (bank controls, credit facilities, payment release), Business Support's Contract counsel and Delegated contract signatory (the check of who may sign when a contract is prepared), the Employment and separation officer (the signal when a person with authority leaves).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: the register updates by rule from role and membership changes; changes to the bank mandate need an authorized person's approval.

## Starts when

One of two things happens:

- someone needs to know whether a person may sign for or bind the company before a signature is given (in `mgmt:journey/company-restructuring-or-transaction`, stage 7, "Signature and closing");
- a person with signing authority joins, changes role or leaves, or a delegation changes (trigger of the candidate journey `mgmt:journey/signing-authority-change`).

## Ends when

The question of who may sign is answered from the list; or the list and the bank mandate are current, the change is known to Capital planning, and revoked authority can no longer be used (outcome of the candidate journey `mgmt:journey/signing-authority-change`).

## Exceptions

Settled by a recorded decision:

- A bank control is to be operated (a bank account opened or closed, a payment released): that is not done here. The bank controls are operated in Capital planning under the authority recorded in Governance ([policy](../policies/signing-authority-kept-in-governance.md)).

- A change to the signatories or to the bank mandate is in the board's reserved set: the board approves it (Strategy & Governance 1).
- A person with authority leaves: the authority is removed at once, on the signal, without waiting for an approval (Strategy & Governance 8).
- Who signs within the delegated signature limit: decided on 9 December 2026 (conflict 10, answered by The Board): a Contract support role (Business Support) named on Governance's list of delegated signatories. Business Support's Signature routing makes the one limit check and routes; it never approves. Nobody signs above the limit: that goes to Governance. Sales receives the signed result and does not sign under this rule. Governance's list names the role; whether a signing capability exists for it is Governance's call and none is added here.
- When the listed signatory cannot sign (open register 2, bss2-026; a *Proposal* of `bss-legal` and `mgmt-strategy-governance` carried in the final answer): if the person on the list is unavailable, Contract support passes the contract to another holder of the Contract support signing role on this list; if a listed signer declines on the merits, or no listed holder can sign, the contract returns to the requesting team with the reason. It never comes to Governance as above the limit on that ground. Who is on the list is this register's, and a role question.
- The record of a within-limit signing (who signed, when, under which entry of this register and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing`, not in Governance (open register 2, bss2-027).

Not settled; each is an open question:

- Nobody is recorded as able to sign for the kind of matter in question. Nothing names who may sign an employment agreement, an IP assignment, a company-level transaction, a tax return, a regulatory filing or an insurance binding (gaps in the journeys that use the register).
- A signature was given by someone whose authority had already been removed.

## Rules it depends on

- [The list of who may bind the company is kept in Governance; the bank controls are operated in Capital planning](../policies/signing-authority-kept-in-governance.md) (Management Team, draft).
- [Product-level moves sit in Product portfolio management, company-level ones in Strategy](../policies/product-level-and-company-level-moves.md) (Management Team, draft), point 5: who binds the corporation in a move.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources): the signal that a person with authority leaves comes out of Human Resources. Recorded there; how it applies to that signal is open.

## Used by

- `mgmt:journey/company-restructuring-or-transaction`, stage 7, "Signature and closing".
- `mgmt:journey/signing-authority-change`, stage 2, "Update of the register".
- `mgmt:journey/c-level-role-change`, stage 3, "Update of signing authority and bank mandate".
- `mgmt:journey/above-limit-contract-signature`, stage 3, "Check of signing authority".
- `mgmt:journey/strategic-partnership-planning`, stage 4; `mgmt:journey/ip-assignment-approval`, stage 3: "Signature for the corporation".
- `mgmt:journey/cash-and-payment-run-cycle`, stage 4; `mgmt:journey/credit-facility-lifecycle`, stage 3; `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4; `mgmt:journey/insurance-programme-renewal`, stage 4; `mgmt:journey/regulatory-filing`, stage 4.
- `bss:journey/contract-request-to-signature`, stage 6, "Check against the delegated signature limits".

## Specification

[`../specifications/signing-authority-register.feature`](../specifications/signing-authority-register.feature)

## Contract

[`../contracts/signing-authority-register.md`](../contracts/signing-authority-register.md) (draft). Cross-domain: [`../contracts/governance-to-capital-planning-signing-authority-and-the-bank-mandate.md`](../contracts/governance-to-capital-planning-signing-authority-and-the-bank-mandate.md) (draft).

## Open questions

1. Who is on the list, for which kinds of matter and up to what amount. Nothing is recorded. The delegated signature limit has draft values (P-31); its dollar cap waits for the first operating budget (P-02, P-03). Settled on 9 December 2026 (conflict 10): the within-limit signer is a Contract support role on Governance's list of delegated signatories, so Business Support's delegated contract signatories are on Governance's list, not one of their own. Which role is not named and the list holds no content yet. Settled on 9 December 2026 (open register bss-013): the signing step itself is Business Support's candidate capability `bss:capability/delegated-contract-signing` in Contract support (human-only), which requires the result of `bss:capability/signature-routing`; Governance's part is this list, which names the Contract support role that signs, and Governance adds no capability.
2. The rule by which "the register updates by rule from role and membership changes" (graph): which roles carry authority, and from which facts the register follows them, is not recorded.
3. Settled on 7 December 2026 (Strategy & Governance 1): the board approves a change to the signatories or the bank mandate. The graph's candidate role edge still gives the CEO the approval; the CEO's part is at most preparing the change for the board.
4. Settled on 7 December 2026 (Strategy & Governance 8): removed at once on the signal. The signal still has no context-map row (open question 5).
5. No context-map row carries the signal that a person with authority joins, changes role or leaves from Employment & separation (or Workplace technology & support) to Governance. The rows between Governance and Employment & separation run the other way.
6. No context-map row carries the check of who may sign to Business Support's Contract support. The graph relates the capability to it; the existing rows carry the delegated limits out and contracts above the limits in.
7. Outside law and outside requirements have no source in the RAG: Delaware (US) law and the corporate documents on who may bind the corporation and by what act; what a bank requires for a mandate (US first, then Canada). No rule is stated; see the run notes, evidence needed.
8. The list names people. It is personal data held in Governance; which retention rule covers a past entry is not recorded.
9. What follows a signature given without authority is not modelled.
