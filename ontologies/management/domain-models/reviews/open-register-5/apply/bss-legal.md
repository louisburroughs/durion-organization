---
id: mgmt:review/open-register-5-apply/bss-legal
status: draft
owner: Business Support Team
---

# Apply 5: bss-legal

Items carried through for the Legal domain (Contract support, Regulatory & compliance advisory, Intellectual property support): bss5-042, bss5-043, bss5-044, bss5-045 (X18), bss5-046, bss5-047 (X8), pt5-052 (input side), mgmt5-015 and mgmt5-016 (Legal's side only), The Board's P-32, and the W rows bss5-012, bss5-025, pt5-025 and bss5-092 (two-boards sweep). Checked and needing nothing in Legal's files: bss5-048 (B: no guarantee added), bss5-054 (event ids are `bss-people-enablement`'s), pt5-050 (a Product Team graph edge), C-02 and P-18 (not in Legal's files), bss5-078, bss5-080, bss5-083, bss5-087 (research: `research-librarian`, or parked by E-03). Everything written is `status: draft`; no figure was added. No script was run.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss5-044 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Guarantee 15.1: "(*by extension of P-62, to confirm*)" replaced by "(P-31: a purchase not on standard terms is outside the delegated limit)". Open question 4: the "still to confirm" sentence replaced by "Settled (bss5-044 B)". Sources add open-register-5 FINAL-SET and BOARD-ANSWERS. |
| bss5-044 | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | Same replacement in "One check, one rule per contract type"; open question 3 says P-62 is not extended to purchases. Sources added. |
| bss5-044 | `ontologies/business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md` | Point 5.1: same replacement. Open question 6 closed. |
| bss5-044 | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | Comment above the purchase scenarios cites P-31 and bss5-044 B instead of "to confirm". Source line added. |
| P-32 | `contracts/signature-routing.md` (guarantee 17), `capabilities/signature-routing.md`, policy point 9, `signature-routing.feature` comment | The "may be policy, and if so this is the Proposal" caveat replaced by "The Board, P-32 A, 11 December 2026". |
| bss5-045, X18 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | New guarantee 18 (wording as in ROUND-2-OUTCOME 2.2): a termination or assignment other than a sale's is routed as the contract it ends or transfers was; one that adds a payment or a release of claims beyond the contract's terms is a settlement and goes to the Management Team; a notice on existing terms is not measured again; a payment the act commits is measured as a purchase of its own; a change of price, term, scope or terms is a renegotiation. Error row for `bss.undecided.signature-limit-for-contract-change-or-ending` removed. Open question 5 closed. |
| bss5-045 | `ontologies/business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md` | New point 10 with the same rule; "Where the rule is recorded" cites the fifth register; open question 4 closed. Sources added. |
| bss5-045 | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | Open question 4 closed (points to guarantee 18). |
| bss5-045 | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | "Not covered" no longer lists notices, terminations and assignments. New scenarios: outline "A termination or assignment other than a sale's is routed as the contract it ends or transfers was"; "A termination that adds a payment or a release of claims is a settlement"; "A notice on the existing terms is not measured again"; "A payment that ending or transferring a contract commits is measured as a purchase of its own". |
| bss5-045 | `ontologies/business-support/tools/operations/signature-routing.yaml` | `check-contract-against-signature-limit`: `bss.undecided.signature-limit-for-contract-change-or-ending` removed from errors; guarantee 18 added; open note and open question point to guarantee 18. |
| bss5-046 | `contracts/signature-routing.md` open question 9; policy open question 6 | The P-13 "needs agreement" mark removed (The Board accepted P-13 A). P-14: no "needs agreement" mark is left in any Legal file (searched `contract-drafting` entry, contract, specification and tool design). |
| bss5-042 | `ontologies/business-support/tools/operations/contract-obligation-advice.yaml` | `hand-over-contract-question`: `when_to_use` adds the Technical Team's evaluation-trial licence question; two more inputs "The team's question" from `tech:subdomain/automation-agent-tooling` and `tech:subdomain/technology-research-experiments` (conditional); the Customer success input becomes one of three; guarantee 10 added; open note updated. `approve-obligation-advice`: two more outputs "The approved written advice" to the same two Technical subdomains; open note updated. New `consumes` entry `tech:event/practical-experimentation/unclear-licence-terms-referred` (Technical contract `technology-research-experiments-to-contract-support-unclear-licence-terms`). |
| bss5-042 | `ontologies/business-support/knowledge-catalog/contracts/contract-obligation-advice.md` | Input and output rows name the two Technical subdomains on the tech4-046 two-way rows; new guarantee 10 (a change of terms is a separate request, not negotiation support). Source added. |
| bss5-042 | `ontologies/business-support/knowledge-catalog/capabilities/contract-obligation-advice.md` | "Starts when" adds the Technical Team's evaluation-trial licence question. Source added. |
| bss5-043 | `ontologies/business-support/tools/operations/contract-drafting.yaml` | New operation `bss:operation/contract-drafting/notify-deal-request-count`, kind `event` (Proposal; `bss-legal`'s choice of kind), once per team per period, one fact "Count of deal requests" to `bss:subdomain/service-usage-demand-reporting`, `errors: []`, guarantee 14, caller `bss:role/contract-counsel`, `ai_agent: unattended`. No `events` entry and no cross-domain contract (both sides in Business Support, row note bss4-058). See Open points on the id. |
| bss5-043 | `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md` | New output row "Count of deal requests"; new guarantee 14 (count only, never deal terms, customer names, values or wording). Source added. |
| bss5-043 | `ontologies/business-support/knowledge-catalog/capabilities/contract-drafting.md` | "Ends when" adds the count. Source added. |
| bss5-047, X8 | `ontologies/business-support/tools/operations/legal-hold-requests.yaml` | Note on the Compliance officer's judgement input names the two-way line agreed in round 3 instead of "No context-map row carries it yet". |
| bss5-047 | `ontologies/business-support/knowledge-catalog/contracts/legal-hold-requests.md` | Input row names the two-way line; "(*new*)" taken off `bss.not-ready.finance-hold-implication-not-judged` (it is defined in `errors.md`; the Proposal mark lapses now that the row is settled). |
| pt5-052 | `ontologies/business-support/tools/operations/compliant-path-design.yaml` | `hand-over-path-question` and `read-compliant-alternatives`: input "The team's plan and what blocks it" gets a second entry `from: "pt:subdomain/product-roadmap-improvement"` beside `pt:subdomain/marketing`; both set `required: conditional` (one of the two is always given). The contract already names Product roadmap & improvement; no change there. |
| mgmt5-015, mgmt5-016 | `compliant-path-design.yaml` (reserved-matter output note); `contracts/compliant-path-design.md` guarantee 9 | Name the intake: one team-level row to Compliance, taken in by `mgmt:operation/obligations-register-publication/record-reserved-matter-referral`; a trade matter by `mgmt:operation/trade-compliance-programme/record-referred-trade-matter` (Management Proposals). |
| W bss5-025 | `ontologies/business-support/tools/operations/contract-drafting.yaml` | The Technical contract now exists: new `consumes` entry `tech:event/research-partnership-coordination/research-agreement-requested` on `hand-over-drafting-instruction`; input note and open question updated. |
| W pt5-025 | `tools/operations/signature-routing.yaml` (input note); `contracts/signature-routing.md` (input row) | The team's approval input points to `pt:catalog/contract/sales-customer-contracts-to-contract-support-customer-contract-approval`. |
| W bss5-012 | `ontologies/business-support/tools/permissions.yaml`, `access-capabilities.yaml` | Descriptions written and `described: true` for Legal's TODO entries: the five `delegated-contract-signing` permissions, `ip-recording/read-ip-record-for-product-portfolio-management`, and access capabilities `bss:access/delegated-contract-signing` and `bss:access/ip-recording` (label and description). |
| W bss5-092 | Legal's catalog entries, contracts, specifications, policies and tool designs | Two-boards sweep: grep found only decision citations ("The Board, P-14 …", "The Board's policy answers …", "The Board parked …") and the Management journey's own stage label "Board approval and signature" (board of directors). Nothing changed. |

## Graph changes needed

- None from Legal's items. pt5-050 (remove `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`) is the Product Team graph's, for its steward.

## Error codes needed

- **Retire** `bss.undecided.signature-limit-for-contract-change-or-ending` (bss5-045; replaced by guarantee 18 of Signature routing, no new code; fifth open register, 11 December 2026). After this apply no contract table or tool design cites it; it remains in `business-support/knowledge-catalog/contracts/errors.md` and in older review notes only.
- **Keep** `bss.not-ready.finance-hold-implication-not-judged`: no longer a Proposal (bss5-047 settled the row).
- No code added.

## Context-map links implied

- bss5-047: Business Support map, Management Team section: "Regulatory & compliance advisory | Legal's question whether Accounting may be implicated in a hold on finance records ⇄ the Compliance officer's judgement (R-01) | Two-way", mirrored in the Management map (Compliance, Management Team ⇄ Regulatory & compliance advisory, Business Support); the existing legal-hold row gets the added wording and keeps "never the matter behind it" (L4-21). For `context-map-cartographer`.
- mgmt5-015: one team-level row in the Management map, any team (the referring subdomain) to Compliance, for a reserved matter after compliant-path design named it reserved. For `context-map-cartographer`.
- bss5-043 and bss5-042 use rows already drawn ("count of deal requests per team per period"; the two tech4-046 two-way rows). Nothing new.

## Other domains' files

| File | Change | For |
| --- | --- | --- |
| `ontologies/business-support/tools/operations/service-usage-recording.yaml`, input "Count of deal requests" note | Replace "Which Contract support operation sends it is bss-legal's to name." with the sender `bss:operation/contract-drafting/notify-deal-request-count` (bss5-043). | `bss-service-management` |
| `ontologies/product-team/knowledge-graph/graph.yaml` | pt5-050: remove the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`; keep `requires` `bss:capability/signature-routing`. | Product Team steward |
| `ontologies/technical/knowledge-catalog/contracts/automation-agent-tooling-to-contract-support-unclear-licence-terms.md` | No event is named for this row (its open question 1); Legal's side consumes only Technology research & experiments' `unclear-licence-terms-referred`. Name an event if one is wanted, then Legal adds the `consumes` entry. | `tech-ai-agent-engineering` |
| `ontologies/business-support/tools/permissions.yaml` (after `generate_tools.py`) | The new permission `bss:permission/contract-drafting/notify-deal-request-count` will come out as TODO: description "Pass each team's count of deal requests for the period to Service usage & demand reporting; a count only, never deal terms, names, values or wording." | main session, then `bss-legal` in stage 2 |

## W rows done and not done

- bss5-012: done for Legal's entries.
- bss5-025: done (the Technical contract and event exist now).
- pt5-025: Legal's side done (input points to the contract). Not done: whether an event carries the approval or Signature routing reads it from the team's record; no source says.
- bss5-092: done (nothing to change).

## Open points

1. **bss5-043 operation id.** The consented id is `report-deal-request-count`, but `validate_tools.py` accepts no `report` verb for any kind; an event must use `notify`. Written as `notify-deal-request-count`. To confirm the name, or to add `report` to the tool check's verbs (a Technical Team proposal).
2. **pt5-025:** event or record read for the team's approval of a customer contract (Product Team contract, open question 2). `bss-legal` can live with either; no source decides.
3. The agreement back on the research-agreement row has no event id; no source names one (bss4-034).
4. The new `notify-deal-request-count` and the tech consumes entries were not run through `validate_tools.py` here.
5. Sanctions screening's legal basis (US: OFAC; Canada differs) is still not in the RAG (bss5-078, research under E-01).

## Stage 2

Rows applied:

- `tech-ai-agent-engineering` (bss5-042) (applied): `knowledge-catalog/contracts/contract-obligation-advice.md` output row and Links now name both Technical cross-domain contracts on the receiving side (`automation-agent-tooling-to-contract-support-unclear-licence-terms`, `technology-research-experiments-to-contract-support-unclear-licence-terms`), replacing "no cross-domain contract written". `tools/operations/contract-obligation-advice.yaml`: the two Technical inputs' notes cite their contract ids. `automation-agent-tooling` was already a source of the question in stage 1.
- Own stage 1 row, bss5-043 (applied): `tools/permissions.yaml` `bss:permission/contract-drafting/notify-deal-request-count` description written, `described: true`; `tools/access-capabilities.yaml` `bss:access/contract-drafting` label and description written, `described: true` (warning cleared). Both are generated files that keep hand-written descriptions.
- `pt-product-evolution` (pt5-052) and `pt-finance` (bss5-045 guarantee): already done in stage 1 (compliant-path-design input; signature-routing guarantee 18). Nothing more.

Rows not applied:

- `tech-experimentation-innovation`, `tech-ai-agent-engineering`, `steward-technical`: an event for Contract counsel's answer back on the licence rows (not applied: no source names an event id; the answer goes back on the two-way rows without one).
- `pt-go-to-market` (pt5-025): whether Signature routing reads the team's approval or an event carries it (not applied: no source decides; Legal can live with either).
- `bss-service-management` (bss5-043): receiving side in `service-usage-recording.yaml` is theirs; the sender is `bss:operation/contract-drafting/notify-deal-request-count` (not `report-`, which the tool check rejects).

Checks: `validate_tools.py` OK (0 errors; no warning left in Legal's files); `validate_catalog.py` 0 errors.

Still needed from a steward: Business Support steward, the mirror edge from `bss:subdomain/contract-support` to the Automation & agent tooling licence contract as well as the Technology research & experiments one (graph); confirm the `notify-` id for bss5-043 (open point 1).
