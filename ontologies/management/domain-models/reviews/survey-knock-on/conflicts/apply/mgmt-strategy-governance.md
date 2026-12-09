---
id: mgmt:domain-model/review/survey-knock-on/conflicts-apply/mgmt-strategy-governance
status: draft
owner: Management Team (Governance)
---

# Conflicts 3, 4, 10 and 11: what `mgmt-strategy-governance` changed

Source of each change: `../OUTCOME.md` (conflict number in the first column). Paths are under `ontologies/management/`. Each changed entry has the OUTCOME.md line added to its `sources` (a specification has it in its header comment; operations files carry it in the changed note).

## Changed

| # | File | Change |
|---|---|---|
| 3 | `knowledge-catalog/capabilities/escalated-deadlock-resolution.md` | Exceptions: Coaching & Advice alone keeps the fact of a suitability check (team, date, result incl. "not the applicable step"; no person, content or reasons), shown on escalation only; the team and Management keep nothing (A). |
| 3 | `knowledge-catalog/specifications/escalated-deadlock-resolution.feature` | New scenario "Only Coaching & Advice keeps the fact of a suitability check, and it is shown on escalation only". |
| 3 | `knowledge-catalog/contracts/escalated-deadlock-resolution.md` | Input "The steps already taken" reworded; new guarantee 3a (kept only by Coaching & Advice, shown on escalation only). |
| 3 | `tools/operations/escalated-deadlock-resolution.yaml` | Note on `record-steps-already-taken`: the fact of a suitability check carries team, date and result only. |
| 4 | `knowledge-catalog/capabilities/escalated-deadlock-resolution.md` | "Starts when" and Exceptions: consensus facilitation is the only required step; direct discussion is asked about and recorded as information, never a gate. |
| 4 | `knowledge-catalog/specifications/escalated-deadlock-resolution.feature` | Scenario "taken up only after direct discussion and consensus facilitation" renamed and narrowed to facilitation; new scenario "Direct discussion is asked about and never blocks an escalation"; two Given lines no longer require direct discussion. |
| 4 | `knowledge-catalog/contracts/escalated-deadlock-resolution.md` | Summary, input "That consensus facilitation has been tried", precondition 3, guarantee 3 and the `mgmt.not-ready.consensus-facilitation-not-tried` row narrowed to facilitation. |
| 4 | `tools/operations/escalated-deadlock-resolution.yaml` | Input on `record-steps-already-taken` is now "That consensus facilitation has been tried", with the direct-discussion note. |
| 10 | `knowledge-catalog/capabilities/signing-authority-register.md` | Exception and open question 1: the within-limit signer is a Contract support role on Governance's list; above the limit goes to Governance; Sales receives the signed result. |
| 10 | `knowledge-catalog/specifications/signing-authority-register.feature` | New scenario "The within-limit signer is a Contract support role on Governance's list". |
| 10 | `knowledge-catalog/capabilities/delegated-limit-setting.md` | Exception: the one limit check is made once in Signature routing, called not duplicated; signer on Governance's list. |
| 11 | `knowledge-catalog/capabilities/ip-ownership-and-assignment-approval.md` | Summary, "Ends when", Exceptions, Personal data and open question 3: Product portfolio management owns and approves; the one record is kept in Intellectual property support; no second register. |
| 11 | `knowledge-catalog/specifications/ip-ownership-and-assignment-approval.feature` | Three scenarios say "the one IP record"; "no second register is kept" added. |
| 11 | `knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md` | Summary, inputs, outputs, guarantees 1 and 8 and open question 3 restated for the one record kept in IP support. |
| 11 | `tools/operations/ip-ownership-and-assignment-approval.yaml` | Two notes restated (one record, kept in IP support). |

## Graph changes needed

| # | Change |
|---|---|
| 11 | Reword the description of `mgmt:capability/ip-ownership-and-assignment-approval` if it says "keeps the IP register" (owns and approves; the record is kept in `bss:subdomain/intellectual-property-support`). |
| 10 | Add `mgmt:capability/signing-authority-register` `relates_to` `bss:role/delegated-contract-signatory` if absent (the Contract support role named on the list). Role id to be confirmed by the knowledge steward. |

## Error codes needed

| # | Change |
|---|---|
| 4 | `mgmt.not-ready.consensus-facilitation-not-tried`: reword its definition in `knowledge-catalog/contracts/errors.md` to facilitation only (direct discussion not held is never a reason). |
| 11 | `mgmt.undecided.ip-record-holder`: confirm retired in `errors.md`. |

## Context-map links implied

| # | Change |
|---|---|
| 11 | Management context map, Product portfolio management and Intellectual property support row: state that IP support keeps the one record (no second register). |
| 4 | Business Support to Governance row on escalation: carry the steps list as facilitation required, direct discussion not verified. |
| 10 | Governance and Business Support's Contract support: a row for the list of delegated signatories (Governance names the role; Signature routing makes the limit check). |

## Domain map

| # | Change |
|---|---|
| 11 | Amend the IP row in Product portfolio management: owns and approves; the record is kept in IP support. |
| 10 | Governance row on the list of who may sign: add that it names the within-limit Contract support role. |

## Other domains' files

| # | Change |
|---|---|
| 3 | `bss-coaching-advice`: specifications and route wording read "Coaching & Advice keeps; the team and Management do not". |
| 4 | `bss-coaching-advice`: escalation readiness guidance reads "Governance expects direct discussion; Business Support does not verify it". |
| 10 | `bss-legal`, `bss-service-management`, `pt-go-to-market`, `pt-finance`: `contract-signature-routing` and `outside-service-contracting` `require` `bss:capability/signature-routing`; the signer is a Contract support role. |
| 11 | `bss-legal`: `bss:capability/ip-recording` and Legal 16 read "keeps the one IP record for Product portfolio management". |

## Open points

| # | Point |
|---|---|
| 3 | Strategy & Governance preferred B (leave out "not the applicable step") and can live with A; applied A as decided. |
| 10 | Which role on the list is the signer is not named, and whether a signing capability exists is Governance's call; none was added. The signing-authority-register contract has no guarantee for the signer (only the scenario). |
| 11 | Whether the Corporate secretary's "Record of executed IP assignments" feeds the one record is not stated. |
| 4 | Contract and operations still cite the policy `escalated-deadlocks-resolved-in-governance` point 3, which mentions direct discussion; the policy was not edited. |
