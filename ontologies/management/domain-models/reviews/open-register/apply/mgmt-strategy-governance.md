---
id: mgmt:domain-model/review/open-register/apply/mgmt-strategy-governance
status: draft
owner: Management Team (Strategy & Governance)
---

# Open register apply: mgmt-strategy-governance

Items carried: from `FINAL-SET.md`, mgmt-057, mgmt-066, mgmt-083, mgmt-085 (Governance's part), mgmt-087, mgmt-088, bss-013, bss-119, pt-022, pt-050, pt-099, and mgmt-048 and mgmt-042 and mgmt-024 (W rows naming me first). Items where I stand aside or hold no file: mgmt-071 (Risk & Compliance's row; wording only), tech-066 (Technical Team's), pt-110 (stays a Proposal), pt-021, bss-017 (no change). The P, R and E items (mgmt-101, mgmt-115, mgmt-125) were not touched. Files edited all keep `status: draft`; the source line `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` was added to each entry or contract changed (the tool designs carry no sources list). No shell was available, so no validator or generator was run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-083 | corporate-records-keeping (tool design, entry, contract) | `record-official-mail-item` has no approval block now, is the deterministic part (`ai_agent: unattended`), and its open note cites the decision. Approval stays on the operations that change the register of directors and officers, board minutes and resolutions, and the registered-agent record. Entry open question 3 and contract open question 2 closed by stating the decision. Mode pair unchanged. |
| mgmt-042 | signing-authority-register (tool design) | Added operation `mgmt:operation/signing-authority-register/record-leaver-authority-removal` (verb record; no approval; leaver signal in, signing authority to Capital planning out; precondition 4, guarantees 4, 5, 7). The two notes that said no such operation existed now point to it. |
| mgmt-066 | risk-appetite-setting (new: entry, specification with 5 scenarios, contract with 5 guarantees, tool design with 4 operations) | New candidate capability "Risk appetite setting" in Governance, mode ai-assisted, provider in-house, mode reason as decided. Operations: propose, request approval, record approved appetite, read. |
| mgmt-066 | delegated-limit-setting (entry, contract, tool design) | The board-approved appetite now comes from Risk appetite setting in Governance (input source changed from Enterprise risk to Governance); the contract's related-capabilities table gets the `requires` row. |
| mgmt-085, mgmt-087, mgmt-088 | executive-decision-list (entry, specification, contract, tool design) | Entry Exceptions state the recorded list (no additions), Governance's classification of the own-deadlock subjects (Option A, board approves a change, no-subject or two-subject matters are direction only), and the both-domains emergency rule. Open question 1 closed. Specification gets 6 scenarios; contract guarantees 10 to 12; the check operation cites them. |
| mgmt-087 | board-reporting (contract, tool design) | Contract guarantee 8: Governance tells the board at once when a shared emergency decision goes to the board. The tool design records, as an open question, that the notice is made by a person and no operation was added. |
| bss-013 | signing-authority-register (entry) | Open question 1 states that the signing step is `bss:capability/delegated-contract-signing` (Contract support, human-only, requires `signature-routing`) and that Governance's part is the list; Governance adds no capability. |
| mgmt-057, bss-119 | corporate-restructuring-and-transactions (entry, contract) | Outside counsel's advice and drafts are stated to cover company-level transactions and product sales only; Governance never instructs financing counsel; the board's resolution and certified vote for a financing stay in Governance; Contract support does not draft financing documents. |
| pt-022 | above-limit-price-decision (new: entry, specification with 5 scenarios, contract with 5 guarantees, tool design with 3 operations) | New candidate capability in Governance, mode ai-led-human-approved, provider in-house. Approves one price, credit or refund as a recorded exception and never changes the limit; the limit changes only through delegated limit setting. |
| pt-050 | corporate-bonus-rule-setting (new: entry, specification with 3 scenarios, contract with 3 guarantees, tool design with 3 operations) | New candidate capability in Governance, mode ai-assisted, provider in-house. Rule content is policy (pt-051) and not stated. |
| pt-099 | conflict-of-interest-rule-setting (entry, contract, tool design) | Entry Exceptions state the candidate, removal and TMLU cases and the wording of `pt.undecided.personal-stake-in-decision`, and that the "not recorded anywhere" statements are out of date; contract guarantee 7 (no scenario); the read operation cites it. The own-TMLU part stays a Proposal. |
| mgmt-048 | emergency-communications-coordination (contract) | The three undecided codes about breach notices, the notification decision and the authority notice are no longer named in the contract, so nothing in a Management contract or tool design cites `bss.undecided.breach-notice-approval-and-delivery`; Business Support retires it. |
| mgmt-024 | none (audit) | Compared Strategy & Governance 1, 2, 10, 11, 12, 14 and other 18 to 20 with the entries: every row is cited and carried in the entries or contracts of its capabilities (SG 2: strategic-theme-setting, investor-feedback-intake, vision-and-mission-stewardship, corporate-performance-measurement, business-model-development, strategic-partnership-planning, market-intelligence-gathering; SG 10: disclosure-policy, corporate-communications, media-relations, emergency-communications-coordination, corporate-brand-stewardship, brand-usage-rules, industry-and-analyst-relations; SG 11: team-failure-determination, product-cover-arrangement, product-succession-and-retirement, investment-case-management; SG 12: new-venture-authorization, venture-establishment, product-team-rebuilding; SG 14: management-member-complaint-intake; SG 1: reserved-authority-definition, executive-decision-list, board-reporting; other 19 and 20 in reserved-authority-definition and product-succession-and-retirement). No row is left unapplied in my files, and none became a T item. Only "other 18, Enterprise risk escalation through Governance" sits outside my files (see Other domains' files). |

## Graph changes needed

Graph: `ontologies/management/knowledge-graph/graph.yaml` unless stated. All three nodes are candidates, proposed by decisions of 9 December 2026; role ids are existing ones and the accountable role of each is a parked role question.

| Item | Change |
| --- | --- |
| mgmt-066 | Add node `mgmt:capability/risk-appetite-setting`, type Capability, label "Risk appetite setting", description "Drafts the risk appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite, and submits it for the board's approval.", `props.status: candidate`, `props.mode: ai-assisted`, `props.provider: in-house`, `props.mode_reason: "The board approves the appetite; people decide, AI models the effect of candidate values."` |
| mgmt-066 | Add edge `mgmt:capability/risk-appetite-setting` `part_of` `mgmt:subdomain/governance`. |
| mgmt-066 | Add edge `mgmt:capability/risk-appetite-setting` `owned_by` `mgmt:role/governance-rules-steward` (the role that owns `delegated-limit-setting`; role question parked). |
| mgmt-066 | Add edge `mgmt:capability/delegated-limit-setting` `requires` `mgmt:capability/risk-appetite-setting`. |
| mgmt-066 | Add edge `mgmt:capability/risk-appetite-reporting` `requires` `mgmt:capability/risk-appetite-setting` (the capability is Risk & Compliance's; `risk-appetite-reporting` stays a report only). |
| mgmt-066 | Add edge `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:capability/board-reporting` (role: "the draft goes to the board; its approval comes back"). |
| mgmt-066 | Optional, if the steward places it: `mgmt:capability/risk-appetite-setting` `relates_to` `mgmt:subdomain/enterprise-risk` (role: "source of the input"). |
| pt-022 | Add node `mgmt:capability/above-limit-price-decision`, type Capability, label "Above-limit price decision", description "Decides a team's request for a price, service credit or refund above the team pricing limit: approves that one case as a recorded exception or declines it, and never changes the limit.", `props.status: candidate`, `props.mode: ai-led-human-approved`, `props.provider: in-house`, `props.mode_reason: "AI checks the request against the limit; an accountable person decides."` |
| pt-022 | Add edge `mgmt:capability/above-limit-price-decision` `part_of` `mgmt:subdomain/governance`. |
| pt-022 | Add edge `mgmt:capability/above-limit-price-decision` `owned_by` `mgmt:role/chief-executive-officer` (as `above-limit-contract-signature`; role question parked). |
| pt-022 | Add edge `mgmt:capability/above-limit-price-decision` `relates_to` `mgmt:capability/delegated-limit-setting` (role: "the limit it works within; changed only there"). |
| pt-022 | Add edge `mgmt:capability/above-limit-price-decision` `relates_to` `mgmt:capability/above-limit-contract-signature` (role: "the counterpart for a contract"). |
| pt-022 | Proposed in my round 1, not in the final answer: edge `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision` in the Product Team graph; the steward and `pt-go-to-market` decide whether it is drawn. |
| pt-050 | Add node `mgmt:capability/corporate-bonus-rule-setting`, type Capability, label "Corporate bonus rule setting", description "Sets and maintains the corporate bonus rules that Payroll & benefits checks (eligibility as a current employee and team member, the bonus portion of a team's allocation); the rules' content is policy.", `props.status: candidate`, `props.mode: ai-assisted`, `props.provider: in-house`, `props.mode_reason: "The rules decide what members earn, so people set them; AI models their effects."` |
| pt-050 | Add edge `mgmt:capability/corporate-bonus-rule-setting` `part_of` `mgmt:subdomain/governance`. |
| pt-050 | Add edge `mgmt:capability/corporate-bonus-rule-setting` `owned_by` `mgmt:role/governance-rules-steward` (role question parked). |
| pt-050 | Add edge `mgmt:capability/bonus-payout` `requires` `mgmt:capability/corporate-bonus-rule-setting` (Human Resources' capability). |
| pt-050 | In `ontologies/product-team/knowledge-graph/graph.yaml`: stage 1 of `pt:journey/bonus-structure-and-payout` `uses` `mgmt:capability/corporate-bonus-rule-setting`. |
| pt-050 | Add edge `mgmt:capability/corporate-bonus-rule-setting` `relates_to` `mgmt:capability/profit-participation-rule-setting` (role: "kept distinct; that one holds the rules for each team's share"). |

## Error codes needed

| Item | Code | Meaning |
| --- | --- | --- |
| mgmt-066 | `mgmt.not-ready.risk-appetite-input-missing` | A risk appetite is to be drafted and Enterprise risk's input has not been received. Used by `risk-appetite-setting`. |
| mgmt-066 | `mgmt.not-ready.risk-appetite-not-approved` | The risk appetite in force is asked for or is to be recorded and the board has approved none; a draft is never given in its place. Used by `risk-appetite-setting`. |
| pt-022 | `mgmt.declined.price-within-team-limit` | A price, credit or refund within the team pricing limit is sent for an above-limit decision; nothing is recorded and the team decides it. Used by `above-limit-price-decision`. |
| pt-022 | `mgmt.declined.above-limit-price-not-approved` | The accountable person declined the request; no exception is recorded and the request is returned with reasons. Used by `above-limit-price-decision`. |
| pt-022 | `mgmt.not-ready.above-limit-price-not-approved` | An exception is to be recorded and nobody has approved it; nothing is recorded. Used by `above-limit-price-decision`. |
| pt-050 | `mgmt.not-found.corporate-bonus-rules-not-set` | Corporate bonus rules are asked for and none is in force; no draft or assumed value is given. Used by `corporate-bonus-rule-setting`. |
| pt-050 | `mgmt.not-ready.corporate-bonus-rules-not-decided` | Drafted bonus rules are to be put in force and nobody has decided them. Used by `corporate-bonus-rule-setting`. |

No code was retired by me. By the rule of mgmt-099 the undecided codes dropped from my files earlier stay in `errors.md` as rows marked retired once nothing in a contract or tool design cites them; the three bss and mgmt breach and authority-notice codes named under mgmt-048 are now cited by no file of mine.

## Context-map links implied

| Item | Row | Change |
| --- | --- | --- |
| mgmt-057 | Management context map, row 187 (External legal counsel to Governance) | Reword to "Legal advice; advice and drafting for company-level transactions and product sales (not financings, which are instructed by the one named Finance & Investor Relations subdomain, rows 214 to 216)", in the table and the `.dot`. |
| mgmt-071 | Management context map, row 102 (Enterprise risk, Procurement both ways) | The row's wording says the appetite is the one Governance has set and the board has approved, applied in Enterprise risk's assessment, and that Enterprise risk does not originate it (Risk & Compliance's row; named here because the wording concerns Governance's appetite). |
| bss-059 | Hold-notice routing, Management Team | Corporate records keeping is added as a holder only if Governance confirms it; Governance has not recorded that confirmation (see Open points). No row is drawn from my side. |

## Domain map

| Item | Open question closed, or text that states an old position |
| --- | --- |
| mgmt-088, mgmt-087 | Open question 6 (decisions that belong to the CEO or the CTO, "Otherwise tabled for now"): close it by stating mgmt-088 (no additions; the recorded list) and mgmt-087 (a both-domains emergency). |
| mgmt-085 | Open question 1 (which matters fall under which subject in the own-deadlock route): close it by stating the Option A classification kept by Governance on the executive decision list (the entry is `mgmt-team-management`'s to close; Governance keeps the list). |
| mgmt-057, bss-119 | Open question 11 (financing counsel overlap with Governance's transaction row): close it by stating that Governance never instructs financing counsel and that `bss.undecided.transaction-contract-support-scope` is retired. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-066 | `mgmt-risk-compliance` | `risk-appetite-reporting` entry and contract | The entry's "Rules it depends on" and open question 1 state that the appetite is now set by `risk-appetite-setting` in Governance; the contract's related capabilities gain the `requires` row. Needs agreement from `mgmt-risk-compliance` (round 2: no objection). |
| pt-050 | `mgmt-human-resources` | `bonus-payout` entry, contract, tool design | `bonus-payout` `requires` `corporate-bonus-rule-setting`; Payroll & benefits checks a bonus against the rules in force. |
| pt-050 | `pt-finance` | `pt:journey/bonus-structure-and-payout` and the Product Team graph | Stage 1 `uses` `mgmt:capability/corporate-bonus-rule-setting`; `pt-finance` and `mgmt-finance-investor-relations` still have to agree, as noted in round 2. |
| pt-022 | `pt-go-to-market` | `price-setting` and `request-price-outside-limit` entries and tools | The request now has a named receiver, `above-limit-price-decision`; the optional `precedes` edge is theirs to agree. `bss-service-management` gave no round 2 response on this item. |
| mgmt-085 | `mgmt-team-management` | `own-deadlock-handling` entry, contract, specification | State that the classification of the subjects is kept by Governance on the executive decision list and that a matter fitting no subject, or two, is direction only (the entry already cites mgmt-085; check the wording matches). |
| mgmt-024 | `mgmt-risk-compliance` | Enterprise risk escalation through Governance (other 18) | The one row of the SG other 18 to 20 group that sits in their files; not checked by me. |

## Open points

| Item | Why it could not be carried through, or what stays open |
| --- | --- |
| mgmt-066 | The answer names no journey stage. `mgmt:journey/delegated-limit-setting` (stage 2) and `mgmt:journey/enterprise-risk-reporting-cycle` (stage 4, whose gap says no capability names the setting of risk appetite) are the candidates; no stage was changed. |
| mgmt-066, pt-022, pt-050 | The accountable role of each new capability is a role question (parked in the Management domain map's open questions); the owners above are proposals only. |
| mgmt-083 | The validator rule that every command of an `ai-led-human-approved` capability carries an approval needs an exception for a secondary-mode (deterministic) operation, or `validate_tools.py` will report `record-official-mail-item` (steward). |
| mgmt-042, mgmt-066, pt-022, pt-050 | `generate_tools.py` must be run for the new operations (permissions, access capabilities, lexicon); realization notes on the three new tool designs are proposals, not Technical Team sourcing. |
| mgmt-087 | No operation tells the board of a shared emergency decision: dealing with the board is done by a person and the form of the notice is not recorded. |
| pt-050 | Who decides the corporate bonus rules and how often they are reviewed is not recorded (default, Management Team consensus); the content is policy (pt-051). |
| pt-022 | The value of the team pricing limit is policy (mgmt-101). The round 1 idea of a recorded count of exceptions as an input to the next review of the limit was not in the final answer and was not added. |
| bss-059 | The board's choice makes Corporate records keeping a holder "only if Governance confirms it"; no recorded confirmation exists, and I did not make one in this apply. It is for The Board or the Management Team to record. |
| pt-099 | The own-TMLU part (c) stays a Proposal. The text of `pt.undecided.personal-stake-in-decision` is Product Team vocabulary, changed by `pt-management`. |
| mgmt-085 | The reserved-matters list may be policy content (P), noted by both agents; not decided here. |
| mgmt-101, mgmt-115, mgmt-125 | P, R and E items that name me were left open and were not answered; where a file states one as settled it was not touched. |
| mgmt-099 | Applied as the rule for any code I retire; none retired in this pass. |
