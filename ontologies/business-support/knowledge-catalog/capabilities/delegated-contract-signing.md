---
id: bss:catalog/capability/delegated-contract-signing
status: accepted
steward: bss:role/delegated-contract-signatory
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/delegated-contract-signing]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, bss:catalog/capability/signature-routing, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)", ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 27), "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)", "ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-028)", bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit]
---

# Delegated contract signing

A person holding a Contract support role on Governance's list of signatories signs, for the corporation, a final contract that Signature routing found within the delegated authority: a purchase within the delegated signature limit, or a customer contract on the standard terms, and hands the signed result to the team that asked.

A proposal of the open register (bss-013, confirmed by The Board on 9 December 2026), written as a candidate capability: it is not agreed. A subdomain says where the responsibility lives; it does not act.

## Where it sits

Contract support, in the Legal domain of the Business Support Team (`bss:subdomain/contract-support`). Governance's part is the list of who may sign, kept in `mgmt:capability/signing-authority-register`; Governance adds no capability for this step.

## Roles

- Accountable: Delegated contract signatory (`bss:role/delegated-contract-signatory`), "signing external contracts that fall within delegated limits". *Answered by The Board (R-02, bss3-070, third open register, 10 December 2026):* the Delegated contract signatory is the Contract support role on Governance's list and signs within the delegated limit. Who holds it, and whether that person is on the list, is Governance's register; the role is still a candidate, like every role.
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Preparation of the final contract for signature".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate: **human-only**, **in-house**. Signing binds the corporation, so a person signs and no AI agent calls any operation. The step is separate from [Signature routing](signature-routing.md) so that the deterministic check does not blur with a human act.

## Starts when

[Signature routing](signature-routing.md) has found a final contract within the delegated authority (a purchase within the limit, or a customer contract on the standard terms) and recorded the result, and each result the contract's type requires is on record (`bss:journey/contract-request-to-signature`, stage 7).

## Ends when

The contract has been signed under the delegated authority by a person on Governance's list, the record of the signing is kept here, and Sales & customer contracts (or the team that asked) has received the signed result. Or: the contract has been returned to the team that asked with the reason, because a listed signer declined it on the merits or no listed holder could sign (open register 2, bss2-026).

## Exceptions

Settled by a recorded source:

- **Within the limit only.** A contract above the limit is not signed here: nobody in Business Support signs above the limit; it goes to Governance, through the check (Legal 1; bss-017). The Product Team's row to Governance for such a contract stays.
- **Only a person on Governance's list signs.** Nobody who is not on the list signs for the corporation (Legal 1; policy `contract-signature-by-delegated-authority-or-the-management-team`).
- **A sale's terminations and assignments do not come here.** They go straight to Management Team signature (Legal 1).
- **The check is not repeated.** This capability reads the result of Signature routing and never makes the check itself.
- **A listed signer who cannot sign.** If the person on Governance's list cannot sign because they are unavailable, the contract passes to another holder of the Contract support signing role on the list (open register 2, bss2-026, 10 December 2026).
- **A listed signer who declines.** If a listed signer declines on the merits, or no listed holder can sign, the contract returns to the requesting team with the reason (`bss.declined.within-limit-signature-declined`); the team may revise it and ask again. It never goes to Governance as above the limit: only the check sends a contract there (bss2-026; conflict 10).
- **Where the record is kept.** The record of a within-limit signing (who signed, when, under which entry of `mgmt:capability/signing-authority-register` and which limit) is kept here, in Contract support. The signed contract itself goes to the team; for a customer contract, Sales & customer contracts' register keeps the contract and the fact that it was signed and under which authority. Not in `mgmt:capability/corporate-records-keeping`, which holds the corporation's own records. How long the record is kept is set by Records management & retention (bss2-027, 10 December 2026).

Not settled; each is an open question:

- Who is on the list (Governance's register). Which role signs is answered: the Delegated contract signatory (R-02).

## Rules it depends on

- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- [Contracts above a delegated signature limit are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft).

## Used by

- `bss:journey/contract-request-to-signature`, stage 7 (the within-limit signing)

## Specification

[`../specifications/delegated-contract-signing.feature`](../specifications/delegated-contract-signing.feature)

## Contract

[`../contracts/delegated-contract-signing.md`](../contracts/delegated-contract-signing.md) (draft). Cross-domain: [`../contracts/contract-support-to-sales-customer-contracts-signed-contract-within-limit.md`](../contracts/contract-support-to-sales-customer-contracts-signed-contract-within-limit.md) (draft), the signed result to Sales & customer contracts.

## Evidence

The RAG holds no source on what makes a signature bind the corporation (Delaware, US, and the corporate documents), on electronic signature, or on the same points in Canada. This entry states no law.

## Open questions

1. *Closed by The Board (R-02, bss3-070, 10 December 2026):* the Delegated contract signatory signs (bss-014 and bss2-025 answered). Who holds it and is on the list stays with Governance's register.
2. *Closed by bss2-026 (10 December 2026):* an unavailable signer's contract passes to another holder on the list; a decline on the merits, or no holder able to sign, returns it to the team with the reason; never to Governance as above the limit.
3. *Closed by bss2-027 (10 December 2026):* the record of the signing is kept here; the signed contract goes to the team (Sales & customer contracts' register for a customer contract). The retention period is Records management & retention's to set.
4. The delegated signature limit's form is set (P-31: within the outside-buying limit, 12 months or less, standard terms), but its dollar cap is not (the Management Team, at the first operating budget; see Signature routing, open question 3), so the step cannot be carried out today for a purchase. A customer contract on the standard terms is not measured against the limit (K-17, C-01 A).
