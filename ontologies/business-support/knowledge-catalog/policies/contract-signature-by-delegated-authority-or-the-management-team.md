---
id: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/contract-support, bss:capability/contract-drafting, bss:capability/contract-negotiation-support, bss:capability/contract-ending-and-transfer-support, bss:capability/signature-routing]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md]
---

# Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them

Draft. Not agreed until a steward approves it.

1. **Contract support prepares.** Drafting and negotiating customer, partner and vendor contracts sits in Contract support. Drafting, negotiating or preparing a document binds nobody.
2. **Within the delegated limits,** a contract is signed under the delegated authority.
3. **Above the delegated limits,** a contract goes to the Management Team for signature.
4. **The limits are the Management Team's.** The Management Team sets the limit for delegated signature; Business Support publishes it in the service catalog.
5. **Form of the delegated signature limit, and one check with a rule per contract type** (The Board, third open register, P-31, 10 December 2026; K-17; fourth open register, bss4-050, confirmed by The Board as C-01 A and C-02 A, 11 December 2026; draft). Signature routing stays the one check every contract passes (Legal 1), with a different rule for each type:
   1. **Purchase contracts** (vendor contracts, and partner contracts where Durion pays). The delegated signature limit applies: a contract may be signed under the delegated authority when it is within the outside-buying limit (one purchase up to 10% of the team's approved yearly budget), runs 12 months or less, and is on standard terms (P-31). Its value is measured as P-62 measures a customer contract: the total payable over the committed term, one-off and recurring fees together, after discounts; a contract with no fixed term counts 12 months of fees. Terms outside the published standard terms go to the Management Team whatever the value (P-31: a purchase not on standard terms is outside the delegated limit). The Management Team sets an upper dollar cap at the first operating budget; until then no dollar figure applies.
   2. **Customer contracts.** The delegated signature limit does not apply (K-17). Signature routing checks only that Sales & customer contracts' own approval is on record (how that approval is given is the Product Team's: P-41, pt4-083), and still applies P-62's rule that a contract with terms outside the published standard terms goes to the Management Team. It checks no value (C-01 A).
   3. **Partner contracts with no purchase, and other contracts** (NDAs, research agreements, settlements). No delegated limit applies; they go to the Management Team for signature. Until a rule says otherwise, the delegated signatory signs none of them, a standard NDA included; no recorded limit covers contracts with no value (C-02 A).

   The percentages are `mgmt-strategy-governance`'s proposal, accepted by The Board; no source is stated for them.
6. **How a customer contract is measured against the limit** (The Board, third open register, P-62 and P-63, pt3-067; draft). Its value is the total over the committed term, after discounts. A contract with terms outside the published standard terms (liability, indemnity, extra credits, termination rights) goes higher whatever its value. A negotiated discount counts as price against the team pricing limit; a non-price term counts against the signature limit.
7. **Results on record before a team signs its own vendor contract within its limits** (The Board, third open register, P-11, bss3-058; draft). Four results: Compliance's screening of the vendor, always; the vendor security check, where the vendor will receive personal or restricted data; the privacy check, where the contract involves personal data; and any legal obligation the obligations register lists for that kind of contract. Trade advice is needed only where Contract support raised a trade question. Each result is checked only for being on record, never judged. No supplier-risk result is needed on this route (open point 2, 9 December 2026).
8. **Results on record before signature, for the other contract types** (The Board, fourth open register, P-13, bss4-067, 11 December 2026; draft). Each type has its own short list, and each result is only checked for being on record, never judged.
   - *Customer contract:* Compliance's sanctions screening of the customer; the privacy check, where Durion will process personal data for the customer; any obligation the obligations register lists for customer contracts.
   - *Partner contract:* sanctions screening; the vendor security check, where the partner will receive personal or restricted data; the privacy check, where personal data is shared; the obligations the register lists.
   - *Other contracts* (NDAs, research agreements, settlements): sanctions screening; the privacy check, where personal data is shared; the obligations the register lists.
   - For every type, trade advice only where Contract support raised a trade question.
9. **A changed contract passes the check again** (fourth open register, pt4-054; The Board, P-32 A, 11 December 2026; draft). A renegotiated contract or a signed amendment that changes price, term, scope or terms passes signature routing again, measured as it will stand after the change, as a new contract (P-31). Above the limit it takes the above-limit route (R-31). The results that apply are on record again before signature. An amendment that changes none of these (for example a new contact address) does not pass the check again, and a renewal on unchanged terms is not re-measured (R-37).
10. **A contract's ending or transfer is routed as the contract was** (fifth open register, bss5-045 A as narrowed by `bss-legal`, 11 December 2026; draft). A termination or an assignment other than a sale's is routed as the contract it ends or transfers was routed: under the delegated authority if that contract was within the delegated limit, otherwise to the Management Team. A termination that adds a payment or a release of claims beyond the contract's own terms is a settlement and goes to the Management Team. A notice on the existing terms is not measured again. A payment the act commits is measured as a purchase of its own. A change of price, term, scope or terms is a renegotiation (point 9). A sale's terminations and assignments go straight to Management Team signature (Legal 1).

## Where the rule is recorded

- Business Support domain map, Legal: "External contracts are signed, and IP assigned, by the Management Team."; Contract support row: "Drafting and negotiating customer, partner and vendor contracts. Contracts within delegated limits are signed under that authority; those above go to the Management Team for signature." (`ontologies/business-support/domain-models/domain-map.md`)
- Same map, Scope decisions, "Contract signature": "Delegated authority within limits; above the limits, Management Team signature."
- Same map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?": "The **Management Team**. Business Support publishes them in the service catalog."
- Management domain map: "Setting limits for outside buying, delegated contract signature and team pricing | Governance". (`ontologies/management/domain-models/domain-map.md`)
- Context maps: "Contract support | contracts above delegated limits | Out to the team" (Business Support); "Business Support Team | Governance | Contracts above delegated limits, for signature | Into the Management Team" (Management).
- Points 5 to 7: The Board's policy answers P-11, P-31, P-62 and P-63 (`ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4), the recommended options accepted on 10 December 2026.
- Points 5, 8 and 9: the fourth open register (`ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md`): bss4-050 and pt4-054 (team items settled by consent), and The Board's answers C-01, C-02 and P-13 (recommended options accepted on 11 December 2026).
- Points 5, 9 and 10: the fifth open register: bss5-044 B and bss5-045 (team items settled by consent, `ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md`), and The Board's answer P-32 A (`BOARD-ANSWERS.md` in the same folder, 11 December 2026).

## Why it is a policy, not an invariant

It is Durion's choice of where signing authority sits, recorded in domain maps that are themselves `status: draft`. A later decision could change it. It states no law: what makes a signature bind the corporation (Delaware, US, and the corporate documents) is not in the RAG.

## Open questions

1. *Narrowed by P-31 (third open register):* the limit's form is set (point 5); the upper dollar cap waits for the first operating budget, and each team's figure waits for its approved yearly budget. The US basis for screening a counterparty is now in the RAG: US persons may not deal with blocked parties, and OFAC, the US sanctions office, urges due diligence (`mgmt:rag/research-note-sanctions-reporting-dealing-and-compliance-programmes`, finding 4; `bss:rag/research-note-vendor-contracts-sanctions-screening-and-processor-terms`, finding 1). No source makes screening every vendor a legal duty, and Canada's sanctions law is not read. P-11 stays marked "needs evidence" for the security check, the privacy check and the obligations-register result.
2. *Answered for the role (The Board, R-02, bss3-070, 10 December 2026):* within the limits the Delegated contract signatory (`bss:role/delegated-contract-signatory`, Contract support) signs, as the Contract support role on Governance's list. The domain map does not yet say so in words.
3. The signer above the limits is named only as "the Management Team"; which role signs is an open role question (same gap). Governance keeps the list of who may bind the corporation.
4. *Closed (fourth open register, pt4-054; The Board, P-32 A; fifth open register, bss5-045, 11 December 2026):* a renegotiation or amendment that changes price, term, scope or terms passes the check again (point 9); a renewal on unchanged terms does not; notices, terminations and assignments follow point 10.
5. The Management Team may record a rule of its own for signature above the limits; if it does, this entry should point to it and not restate it.
6. *Closed (fifth open register, bss5-044 B and bss5-046, 11 December 2026):* point 5.1 no longer extends P-62 to purchases; P-31's own "on standard terms" keeps a purchase with non-standard terms out of the delegated limit. The "needs agreement" mark on P-13 (point 8) is removed: The Board accepted P-13 A. Still open: the legal basis for sanctions screening of every counterparty (US: OFAC; Canada differs) is not in the RAG.
