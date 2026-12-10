---
id: mgmt:review/open-register-2-confirm-round-1-bss-legal
status: draft
owner: bss-legal
---

# Round 1: bss-legal

T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent: Q-052 (Legal's part only), Q-082, Q-097, Q-105, Q-106, Q-107, Q-115, Q-129, Q-139. Q-064 also names this agent (agreement) but is a **B** item, so it is not answered here; Legal's note on it: the redraw rests on Legal 11 ("what the vendor contract obliges on data return passes to the capability that recovers the data"), and Legal has no objection to it. Q-133 (`bss.undecided.notifying-party-under-contract`) is an **E** item in Legal's domain and stays open as evidence.

Of Q-014, Q-047, Q-126 and Q-130, none covers a Legal code; see the last section.

Decisions checked: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Legal 5, 6, 11, 12, 14, 16, 17 at lines 85 to 97; People Enablement 17 at line 137; Service Management 1 at line 154; Marketing & Analytics Enablement 6 at line 106; open point 5 at line 213); `ontologies/management/domain-models/decisions-steward-survey.md` (Risk & Compliance 14 at line 75); `ontologies/product-team/domain-models/decisions-steward-survey.md` (Product Ontology 15 at line 150, pt-080 at line 229); `../../CONFIRMATIONS.md`; `../../FINAL-SET.md`; Legal's step 2 note [`../bss-legal.md`](../bss-legal.md).

## Q-052: Product Team rows with no exact receiving operation (Legal's two events only)

**Answer (what Legal needs; the choice is the Product Team's):**

- `bss:event/contract-drafting/contract-draft-for-deal`: Legal 5 says drafting and negotiation alternate (first draft before negotiation, final draft after it). From Legal's side the consumer that fits is the operation in `pt:capability/customer-terms-negotiation` that takes a draft into negotiation, not `opportunity-management` (which already emits the contract request Legal consumes). Needs `pt-go-to-market` to name the operation.
- `bss:event/compliant-path-design/compliant-alternatives-given`: Legal 6 and Marketing & Analytics Enablement 15 say alternatives go to the team subdomain that asked, named in the message. The consumer is the operation in whichever Product Team subdomain asked; for the drawn row to Product roadmap & improvement, that is the `pt-product-evolution` operation that weighs options (for example in `roadmap-prioritization`). Needs `pt-product-evolution` to name it.

The other events in Q-052: stand aside.

## Q-082: two rows for `bss-data-management-security` to agree

**Answer:** Legal agrees to the first row, Records management & retention to Intellectual property support ("Notice to suspend disposal and the hold check at disposal, for the licence clearance record and the IP record", `ontologies/business-support/domain-models/context-map.md` line 137). It is the row Data Management & Security 14 implies, and `licence-clearance-recording` already rests on it (Legal's step 2 note, item 16 #27). The IP record (Legal 16) is held in Intellectual property support, so the same notice must reach it. The decision is `bss-data-management-security`'s; Legal needs only its confirmation that the row stays and that "to be confirmed" is removed from the row's note.

The second row (Automation & agent tooling to Security operations & incident response): **Stand aside.**

## Q-097: how the obligations register reaches Marketing methods & training

**Answer:** option (a), a **Proposal** built on Legal 14 (line 94) and People Enablement 3 (line 123): a row Compliance to Marketing methods & training, with the register read directly, as for People-practice training & materials (`context-map.md` line 371). Regulatory & compliance advisory explains only on request (Legal 6) and still confirms advertising and consent constraints when they are new or changed (Marketing & Analytics Enablement 2).

Legal objects to option (b). It would make Regulatory & compliance advisory a second channel for the register, which contradicts Legal 14 and guarantee 9 of `bss:catalog/contract/legal-obligation-tracking`: changes go only to Compliance, and to Contract support for a template's regulatory terms; every other reader takes them from the register. Option (c) leaves a code open that the decisions already answer.

This agrees with `bss-marketing-analytics-enablement` (its round 1 file, Q-097). It needs agreement from `mgmt-risk-compliance` (Compliance's side and the Management map row) and the row drawn in both maps by `context-map-cartographer`. Once the row is drawn, `bss.undecided.obligation-view-handover-message` can be retired.

## Q-105: outside counsel outside a capacity shortfall (`bss.undecided.outside-counsel-buying-and-budget`)

**Answer:** a **Proposal**, built on Service Management 1 (line 154), People Enablement 17 (line 137), Risk & Compliance 14 (Management line 75), the Business Support scope decision "Buying services from outside: allowed, within limits" (`domain-map.md` line 118), and guarantees 4, 6 and 9 of `bss:catalog/contract/outside-counsel-engagement`:

1. **Who buys.** When outside counsel is engaged for Business Support's own legal advice, drafting or IP work, Business Support buys it the same way in or out of a capacity shortfall. It buys from its own team budget (Team budget & profit-share allocation), through the same purchase stage: sourcing advice from Vendor management advice on request, contract drafting in Contract support, and signature routing. The capacity journey keeps only its own precondition 4 (the team's choice of remedy). The requesting Product Team does not buy it, because Legal's advice is a service given on request (Legal 6) and People Enablement 17 makes outside counsel the source of the legal answer to every request. Management's Procurement does not buy it either, because Corporate purchasing buys for the corporation, and Risk & Compliance 14 and open point 5 already route dispute and financing counsel there, outside this capability.
2. **Against which limit.** The test is the outside-buying limit the Management Team sets and the service catalog publishes, the same input as in a shortfall (contract input "The outside-buying limit"). Its value is policy content and stays under `bss.undecided.delegated-limit-values`.
3. **Who signs the engagement.** Signature routing decides who signs (Legal 1): within the delegated limit, a Contract support role on Governance's list; above it, Management Team signature. Which role that is stays role question bss-014.
4. **Effect.** Precondition 5 of `outside-counsel-engagement` drops "in a capacity shortfall", and `bss.undecided.outside-counsel-buying-and-budget` is retired with no replacement. This rule should also join `bss.undecided.outside-coaching-buyer-and-budget` (see `reviews/capacity-shortfall-response.md` line 160), but only if `bss-coaching-advice` agrees.

**What Legal needs from others:**

- `bss-procurement-advisory`: agreement that its sourcing advice is on request, not a gate, in this route.
- `mgmt-risk-compliance`: People Enablement 17's "one counsel relationship" needs its agreement. If that one relationship is also the firm Disputes & claims instructs through Corporate purchasing, the alternative to point 1 is that Procurement holds the one relationship and Business Support places its own matters under it, paid from its own budget. That alternative needs agreement from `mgmt-shared-operations` and `mgmt-risk-compliance`.

**What would change Legal's mind:** a decision that the one counsel relationship is a corporate contract held by Procurement. Legal would then accept the alternative and keep only the budget and limit parts of the Proposal.

## Q-106: does Marketing & Analytics Enablement 6 also apply to legal awareness training (`bss.undecided.training-participant-record`)?

**Answer:** no, not as an extension of that decision; `bss-marketing-analytics-enablement` agrees (its round 1 file, Q-106). Legal proposes its own row instead, a **Proposal** for `bss:capability/legal-awareness-training`. It records only a count of participants per team and session, held in Regulatory & compliance advisory, with no named participants. The contract's error row and open question 6 close, and `bss.undecided.training-participant-record` is retired.

One condition: where a law requires a named record of who completed required training, that record is an employer's record and is not kept in Regulatory & compliance advisory. Training is required only where the law requires it and Compliance publishes it (Legal 6). Two parts of that condition are not this team's to settle:

- Which US states (and Canadian provinces) require such a record is **evidence (E)**: no source is in the RAG, and the states where people work are not listed.
- Where such a record sits is for `mgmt-human-resources` and `bss-data-management-security`.

Neither part blocks the Proposal for training no law requires.

## Q-107: the drawn IP rows, and the IP assignment cross-domain contract

**Answer:** confirm and retire both codes.

- `bss.undecided.ip-assignment-decision-return-message`: the decision back travels the two-way row "IP assignments and registrations for approval; the decision back" (`ontologies/business-support/domain-models/context-map.md` line 331; `ontologies/management/domain-models/context-map.md` line 342). Retire it. Its rows in `ip-assignment-preparation` (contract and tool design) and in the cross-domain contract are removed with no replacement. Legal needs `mgmt-strategy-governance` to name the event its `ip-ownership-and-assignment-approval` emits for the decision. Until it does, the apply records the missing emitter as a tool-check warning, not as this code.
- `bss.undecided.ip-record-report-to-owner`: the row "Durion's one IP record, kept for Product portfolio management (no second register)" (Business Support line 368; Management line 342) carries it, and Legal 16 makes it one record read where it is kept, with no report message. Retire it, and remove its row from `ip-recording`.

On the contract, Legal prefers to widen it. This is a **Proposal**: widen `bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval` to registrations and the decision back, matching the one drawn row, rather than write a second contract. A prepared registration would be a second message with its own event from `ip-registration-preparation`, and the decision back would be one message for both. This needs agreement from `mgmt-strategy-governance`. If Governance prefers two contracts, Legal can live with that, as long as the row stays one.

## Q-115: graph edge `bss:capability/legal-hold-handling` `relates_to` `mgmt:subdomain/compliance`; `bss:journey/escalation-support` outcome wording

**Stand aside on both.** `legal-hold-handling` is `bss-data-management-security`'s capability, and the journey is `bss-coaching-advice`'s. For the record, Legal has no objection to the edge: Compliance already sends hold requests on a drawn row (`context-map.md` line 345), so the edge would reflect a drawn link, not a new one.

## Q-129: `pt.undecided.bundle-licence-advice` (no Business Support row)

**Answer:** the row exists on Business Support's side: "Intellectual property support | The approved inventory from Catalog stewardship & change control, for recording the bundle as Durion IP by notice | Two-way" (`ontologies/business-support/domain-models/context-map.md` line 270, from Product Ontology 15 and pt-080). The Product Team map has no mirror row. That is a missing other side, which `context-map-cartographer` adds in `ontologies/product-team/domain-models/context-map.md`, and it needs no new decision.

Licence advice for the bundle is not a step of setup: Legal 6 says Legal's advice is given on request and is never a precondition. **Proposal:** widen the same row's wording to "...; licence advice for the bundle on request" instead of drawing a second row. Then `pt.undecided.bundle-licence-advice` can be retired. The bundle's licence stays proprietary by default (guarantee 4 of `ontology-bundle-setup`), so setup does not stop for want of advice. `bss.undecided.ip-asset-notice-route` (`ip-recording`) is then answered for the bundle by the same row; for assets from other sources it stays open. This needs agreement from `pt-product-ontology`.

## Q-139: Legal 12 in `product-retirement-execution`

**Answer: apply now.** Legal 12 (line 92) is a recorded decision, so this item is work fixed by a decision, not a choice to defer. What Legal 12 says should go in:

- Precondition 4 of `pt:catalog/contract/product-retirement-execution`: data kept under a legal hold or under the retention schedule counts as complete.
- `record-retirement-complete`: completion is confirmed by Product portfolio management (Management Team). The Retirement coordinator records the plan and the steps; it does not confirm completion.

Which role in Product portfolio management confirms is a **role question (R)**, not answered here. The operation's approver touches Management's side, so the change needs agreement from `mgmt-strategy-governance`. The Product Team's files are for `pt-product-evolution` to change.

## Q-014, Q-047, Q-126, Q-130

**Stand aside.** None of them covers a Legal code. `mgmt.undecided.ip-assignment-signatory` (Q-047) is `mgmt-strategy-governance`'s: signing an IP assignment is the Management Team's (Legal scope; Legal 16). Legal needs only that, whatever it decides, Intellectual property support's prepared assignment is not held up by Legal, since Legal prepares and does not sign.

Legal's own doubtful codes (step 2 note, list 1b) stay open; Q-107 retires two of them.
