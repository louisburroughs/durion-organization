---
id: mgmt:review/open-register-4-apply/bss-legal
status: draft
owner: Business Support Team
---

# Apply 4: bss-legal

Items carried through for the Legal domain (Contract support, Regulatory & compliance advisory, Intellectual property support): bss4-049, bss4-050 with C-01 and C-02, bss4-051, P-13 (bss4-067), P-14 (bss4-068), pt4-054, pt4-069, R-01 with C-06 (the Legal domain's own hold requests), R-10 (the drafting side). Checked and needing nothing in Legal's files: bss4-052 (no Legal file names the edges), bss4-058, pt4-046 and C34 (graph check below), pt4-066, tech4-046 and tech4-047 (guarantee 9 of `agent-framework-evaluation` still says unclear terms go to Contract counsel and the trial waits), P-41 (pt4-083; the policy only points to it). Everything written is `status: draft`; no figure was added.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss4-049 | `ontologies/business-support/knowledge-catalog/contracts/compliant-path-design.md` | Output row, guarantee 9 and open question 3 name `mgmt:capability/obligations-register-publication` as the receiver of every reserved matter a team refers; sanctions or export control passes on inside Compliance to `mgmt:capability/trade-compliance-programme`; stage 6's `standards-exception-and-non-conformance-handling` is kept only for an exception to a standard. Error row for `bss.undecided.reserved-matter-referral` removed. Source added. |
| bss4-049 | `ontologies/business-support/tools/operations/compliant-path-design.yaml` | `bss.undecided.reserved-matter-referral` removed from `propose-compliant-alternatives`; output note and open question name the receiver. |
| bss4-049 | `ontologies/business-support/knowledge-catalog/capabilities/compliant-path-design.md` | Exception names the receiver; "Which Compliance capability receives a reserved matter" removed from Not settled; open question 3 closed. |
| bss4-049 | `ontologies/business-support/knowledge-catalog/specifications/compliant-path-design.feature` | Header "Not covered" no longer lists the receiver; new scenario "A reserved matter goes to Compliance's obligations register publication". |
| bss4-050, C-01, C-02, P-13, pt4-054 | `ontologies/business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md` | Point 5 rewritten: one check, a rule per type (purchase: P-31 limit, value = total payable over the committed term after discounts, 12 months of fees with no fixed term, non-standard terms to the Management Team marked "by extension of P-62, to confirm"; customer: no value, the team's own approval on record, P-62's non-standard-terms rule (C-01 A); no purchase or other: Management Team signature, a standard NDA included (C-02 A)). New point 8 (P-13 lists per type) and point 9 (a changed contract passes the check again, pt4-054). Open question 4 narrowed; new open question 6 (the "to confirm" marker; P-13's "needs agreement"). Source added. |
| same | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Input "The contract's value and type" rewritten per type; new input "Sales & customer contracts' own approval"; required-results input and precondition 4 point to P-11 and P-13. Guarantee 15 rewritten (three rules by type); new guarantees 16 (P-13) and 17 (pt4-054). Error rows: new row for a customer contract with no team approval on record (existing `bss.not-ready.required-signature-result-not-on-record`); `bss.undecided.signature-limit-for-contract-change-or-ending` row narrowed to notices and to terminations and assignments other than a sale's. Open questions 4, 5 and 9 updated. Source added. |
| same | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | Header and "Not covered" updated. The P-62 scenario rewritten for a customer contract (no value compared). New scenarios: customer contract checked for the team's approval; customer contract without approval not routed; purchase contract measured by total payable (outline); no fixed term counts 12 months; no-purchase contracts go to the Management Team (outline: partner, standard NDA, research agreement, settlement); results per type (outline, P-13); partner contract needs the vendor security check; changed contract passes the check again; contact-address amendment does not; renewal on unchanged terms not re-measured. |
| same | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | New section "Decided in the fourth open register"; Not settled and open questions 3 and 4 narrowed. Source added. |
| same | `ontologies/business-support/tools/operations/signature-routing.yaml` | `check-contract-against-signature-limit`: input notes per type; new conditional input "Sales & customer contracts' own approval" from `pt:subdomain/sales-customer-contracts`; guarantees 15, 16, 17 added; `bss.not-ready.required-signature-result-not-on-record` added to its errors; open note and open questions updated. |
| bss4-051 | `ontologies/business-support/knowledge-catalog/contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md` | Row for `mgmt.declined.ip-registration-not-approved` added after the assignment row, with the agreed wording; sentence below the table dropped; open question 4 closed. Source added. |
| P-14, R-10, C-02 | `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md` | New guarantee 13 (the eight points of a research agreement; governing law's US state stays an open question per agreement, E-02; signature by the Management Team, C-02). Request input names the Technology researcher as the one who gives the research question, the partner and what would be shared (R-10). Source added. |
| same | `ontologies/business-support/knowledge-catalog/capabilities/contract-drafting.md` | "Research agreements" exception rewritten with P-14, R-10 and C-02. Source added. |
| same | `ontologies/business-support/knowledge-catalog/specifications/contract-drafting.feature` | New scenario "A research agreement settles the eight points". |
| same | `ontologies/business-support/tools/operations/contract-drafting.yaml` | Research request note updated (R-10, P-14, C-02); guarantee 13 added to `hand-over-drafting-instruction` and `propose-contract-draft`; open question updated. |
| pt4-069 | `ontologies/business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design.md` | Owner and Links name the consuming operation `pt:operation/roadmap-prioritization/record-prioritization-proposal` (conditional input, advice never a gate; the team records its own choice in `record-agreed-roadmap`; Legal never chooses). Source added. The emitting side in `compliant-path-design.yaml` already names this contract and counterpart; no change there. |
| R-01, C-06 | `ontologies/business-support/knowledge-catalog/contracts/legal-hold-requests.md` | New input (the Compliance officer's judgement whether Accounting may be implicated), precondition 5, guarantee 10 and an error row with a proposed new code. Source added. |
| same | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-requests.md` | New exception "A hold on finance records: the Compliance officer judges first". Source added. |
| same | `ontologies/business-support/knowledge-catalog/specifications/legal-hold-requests.feature` | Two scenarios: the judgement is recorded in the request; without it nothing goes. |
| same | `ontologies/business-support/tools/operations/legal-hold-requests.yaml` | `approve-hold-request`: conditional input from `mgmt:role/compliance-officer`; output note (who places the hold, C-06); precondition 5, guarantee 10 and the new code added. |

## Graph changes needed

1. **bss4-049**, Business Support graph, `bss:journey/compliant-path-design`:
   - add edge `bss:journey/compliant-path-design` `uses` `mgmt:capability/obligations-register-publication`, `props.stage: 6`;
   - stage 6 ("Referral to the Management Team where the constraint is a reserved matter"): replace the gap with nothing, or reword it to "The team refers a reserved matter to Compliance's Obligations register publication; a sanctions or export-control matter passes on inside Compliance to the trade compliance programme (bss4-049)";
   - keep the stage 6 edge to `mgmt:capability/standards-exception-and-non-conformance-handling`, with a note "only where the matter is an exception to a standard (bss4-049)".
2. **pt4-046 and C34**, Business Support graph, stage 1 of `bss:journey/contract-request-to-signature` (lines 17350 to 17364): checked against bss3-047. Stage 1 uses `bss:capability/service-request-intake`, `pt:capability/opportunity-management` and `pt:capability/outside-service-contracting`. No Business Support mirror of the removed `opportunity-management` `triggers` `service-request-intake` edge exists (the only `opportunity-management` reference in the Business Support graph is this stage 1 `uses` edge). Proposed for the steward: keep all three `uses` edges, and add a note to the `service-request-intake` edge: "for a purchase request only; a deal request goes straight to Contract support (bss3-047; pt4-046)". If the steward reads bss3-047 as removing Service request intake from stage 1 altogether, that would drop the purchase path the kept `outside-service-contracting` trigger uses, so I do not propose it.
3. **R-10**, Technical graph: add `tech:role/technology-researcher` to the roles of stage 3 of `tech:journey/research-partnership` (Contract counsel drafts the agreement), and a contributing `relates_to` edge from `tech:role/technology-researcher` to `bss:capability/contract-drafting`, `props.role: "gives Contract counsel the research question, the partner and what would be shared (R-10)"`. Which graph holds the cross-team edge is the stewards' choice.
4. **R-01**, no new role: `mgmt:role/compliance-officer` exists. If the stewards record it, a contributing `relates_to` edge from `mgmt:role/compliance-officer` to `bss:capability/legal-hold-requests`, role "judges whether Accounting may be implicated in a hold on finance records (R-01)".

## Error codes needed

Business Support `errors.md`:

- **Retire** `bss.undecided.reserved-matter-referral`. Replacement: none (bss4-049, fourth open register, 11 December 2026). No contract or tool design cites it now; `ontologies/business-support/domain-models/competency-questions.md` line 2657 still cites it (flag for retest).
- **Narrow** `bss.undecided.signature-limit-for-contract-change-or-ending` to: "A notice, or a termination or assignment other than a sale's, is to be checked and no source says whether the delegated signature limits for new contracts apply to it." (pt4-054 settles renegotiations, amendments that change price, term, scope or terms, and renewals on unchanged terms.)
- **Widen** `bss.not-ready.required-signature-result-not-on-record` to cover the lists of P-13 and, for a customer contract, Sales & customer contracts' own approval not on record (bss4-050 item 2, C-01 A). Add P-13 and bss4-050 to its source.
- **Add** `bss.not-ready.finance-hold-implication-not-judged`: "A Legal hold request on finance records is to go to Records management & retention and the Compliance officer's judgement whether Accounting may be implicated is not recorded in it." Raised by `bss:catalog/contract/legal-hold-requests`. Caller: asks the Compliance officer, then approves the request again. Source: The Board, R-01 (mgmt4-073), fourth open register. Needed by `legal-hold-requests.yaml` (`approve-hold-request`), so `validate_tools.py` fails until it is added.

Management `errors.md` (Management steward): widen "Raised by" of `mgmt.declined.ip-registration-not-approved` (line 1560) to add `bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval` (bss4-051).

Technical `errors.md` (Technical steward, with `tech-experimentation-innovation`): `tech.undecided.research-agreement-terms-not-defined` (cited in `research-partnership-coordination.yaml`, `record-partner-exchange`) is answered by P-14; retire or narrow it.

## Context-map links implied

| From | To | Teams | Label | Basis |
| --- | --- | --- | --- | --- |
| Automation & agent tooling | Contract support | Technical, Business Support | "unclear licence terms for an evaluation trial; Contract counsel's answer back", two-way | tech4-046 (owner of the row: `tech-ai-agent-engineering`) |
| Technology research & experiments | Contract support | Technical, Business Support | same label, two-way | tech4-046 (owner: `tech-experimentation-innovation`) |
| Compliance | Regulatory & compliance advisory | Management, Business Support | "the Compliance officer's judgement whether Accounting may be implicated in a hold on finance records", into Business Support | R-01. Needs `mgmt-risk-compliance` to confirm the row and its wording; the sources name the role and the step, not the row. Not to be drawn until confirmed. |

No new row for bss4-049: the team refers a reserved matter on its own existing row to Compliance (Q-046); the passing on to `trade-compliance-programme` is inside Compliance (same subdomain). pt4-066's row (Product portfolio management to Product succession & continuity, label A) does not touch a Legal subdomain; Intellectual property support prepares the assignment on its existing row to Product portfolio management.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/knowledge-catalog/contracts/errors.md` line 1560 | Widen "Raised by" of `mgmt.declined.ip-registration-not-approved` (above) | Management steward |
| `ontologies/technical/tools/operations/research-partnership-coordination.yaml` (`record-partner-exchange`) and its contract | P-14 answers what a research agreement must settle; cite P-14 and retire or narrow `tech.undecided.research-agreement-terms-not-defined` | `tech-experimentation-innovation` |
| `ontologies/management/knowledge-catalog/contracts/` (Compliance's obligations register publication contract and tool design) | Name the reserved-matter referral from a team as an input, and the passing on of a sanctions or export-control matter to `trade-compliance-programme` (bss4-049) | `mgmt-risk-compliance` |
| Product Team `outside-service-contracting` (precondition) and `team-vendor-management` (guarantee) | pt4-054 wording; they should point to Signature routing guarantee 17 | `pt-finance` |
| Product Team `contract-signature-routing` contract | Should say it passes on the team's own approval (P-41) as the input Signature routing checks for a customer contract (guarantee 15, item 2) | `pt-go-to-market` |
| `ontologies/business-support/domain-models/competency-questions.md` line 2657 | Cites the retired `bss.undecided.reserved-matter-referral`; retest | steward-bss (bss4-012) |

## W rows done and not done

- **bss4-034** (the `consumes` for the Technical contract on research agreements, and the event): **not done.** No Technical cross-domain contract for the Q-084 row to Contract support exists yet (tech4-019, `tech-experimentation-innovation`); `contract-drafting.yaml` keeps its open question pointing to it.
- **bss4-001** (rerun generators and checks): for the main session. After this apply, `validate_tools.py` will report `bss.not-ready.finance-hold-implication-not-judged` until the steward adds it.
- No other W row names `bss-legal`. The evidence rows naming Legal (bss4-083, bss4-088, bss4-092) follow E-01 and E-02 (licence check first; state law parked) and are the research librarian's.

## Open points

1. **tech4-046, the receiving capability.** The sources name Contract counsel and Contract support, not a capability or operation. No Legal tool design takes "unclear licence terms for an evaluation trial" as an input, so none was added. Which capability receives it (for example contract negotiation support or contract obligation advice) is open.
2. **bss4-058, the sending operation.** A count only, one per team per period, goes to Service usage & demand reporting. The sources do not name which Contract support capability or operation emits it, so no output was added. Also open: taking the parked Proposal off the Business Support domain map's open question 1 (`bss-service-management`, or the steward).
3. **"By extension of P-62, to confirm."** C-01 A confirms the purchase value measure, but the sentence that applies P-62's non-standard-terms rule to purchase contracts stays marked "to confirm" (`mgmt-strategy-governance`). P-31's "on standard terms" already gives the same result for a purchase.
4. **pt4-054 kind.** The register notes it may be policy. It is written as the consent answer, marked "if treated as P, this is the Proposal, with 'no re-check' as the alternative". Notices, and terminations and assignments other than a sale's, stay open.
5. **P-13 and P-14 agreement.** P-13 was marked "needs agreement from `mgmt-risk-compliance`, `bss-data-management-security`, `pt-go-to-market`", and P-14 "from `tech-experimentation-innovation`, `mgmt-strategy-governance`, `bss-data-management-security`". The Board accepted both; the marks are kept in the policy's open questions. P-11's "needs evidence" (the legal basis for sanctions screening of every counterparty: US OFAC rules; Canada differs) still has no source in the RAG.
6. **P-14, governing law.** Which US state's law governs a research agreement is not chosen. It stays open for each agreement (E-02 parks state law).
7. **R-01 route.** No context-map row carries the Compliance officer's judgement to Regulatory & compliance advisory (see Context-map links implied). The new code is a Proposal until the steward adds it.
8. **Delegated contract signing.** C-02 means the delegated signatory signs no contract with no purchase. Delegated contract signing receives only contracts that Signature routing found within the limit, so its files were not changed. If the steward wants the rule stated there too, it is one guarantee in `delegated-contract-signing.md`.
