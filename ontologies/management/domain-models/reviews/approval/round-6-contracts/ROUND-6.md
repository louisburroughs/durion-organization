# Approval round 6: contracts

The method is in [`BRIEF.md`](BRIEF.md) (The Board, 16 December 2026): approval covers only the terms a decision settles; a capability contract's steward is its entry's; a contract between two domains is stewarded by the providing side, and a change still needs the other side's consent; an error code is approved when a term of an approved contract uses it; each home domain's agent reviews its own contracts, and a contract between domains also goes to the other side's agent.

**Scope:** 949 contracts (699 capability contracts, counting the 6 slots, and 250 contracts between domains) and the four error vocabularies.

## Step 1a: review

The 29 domain agents' lists were split into 56 parts of at most 25 contracts of their own (`lists/`); each part wrote its findings as it went (`findings/`). Every contract was read with its capability's accepted entry and specification.

| Kind | Findings |
| --- | --- |
| 1, proposed term | 6,506 |
| 2, contradiction with a decision | 276 |
| 3, header or out-of-date text | 2,808 |
| 4, wording | 105 |
| **All** | **9,695** |

Stewards were named for 241 of the 250 contracts between domains. For the other nine, the Owner section names the side that is not the context-map "from" side: the four team risk report contracts (Enterprise risk), the three emergency access contracts (Workplace technology & support), the data catalog stewardship contract (the Technical side; tech-056) and the learning-through-experiments contract (Mentoring & skill growth).

## Step 1b: team consent

All 29 domain agents answered round 1 ([`CONSENT.md`](CONSENT.md)). Ten objections were raised, each a narrow fix resting on a recorded decision; in round 2 the agents whose rows they touched accepted nine of them. Among them:

- a research agreement with no purchase is signed by the Management Team (C-02 A), not by a Contract support role;
- a customer contract goes to Governance when any term is outside the published standard terms, whatever its value (C-01 A, K-17);
- the reserve in profit participation is set by the board of directors (the accepted profit-participation policy, point 8);
- the long-absence notice into commitment matching is decided (Human Resources 16, mgmt-079);
- Member departure handover sits in Responsibilities & TMLUs (round 3), and its hand-over row exists;
- an edge whose journey basis is gone (outside-service contracting before purchase requirements definition) is left open for the steward.

The tenth, dropping "sent by the team" from the row carrying the applicant record to Talent acquisition, fell in round 3: Human Resources held on bss-067 (confirmed by The Board), and both Business Support agents consented that the rows stand.

Named points, all settled without objection:

- **(a) Stewards of the nine contracts whose Owner section names the other side.** The side the Owner section names is the providing side. The four team risk reports: `mgmt:role/enterprise-risk-officer` (P-32, L3; each report's content and its approval stay with the team). The three emergency access contracts: `mgmt:role/workplace-technology-administrator` (C-17). Data catalog stewardship: `tech:role/semantic-registry-curator` (tech-056). Learning through experiments: `tech:role/mentor`.
- **(b) Bonus contracts.** K-15 settles it: P-58 governs and a leaver is paid pro rata; Payroll's check becomes "a member of the team during the allocation period, on the payroll record", in bonus payout, its specification, bonus structure design and the three teams' allocation contracts.
- **(c) The privacy legal-requirements contract** is corrected and narrowed, not retired: an explanation of a legal requirement, given on request (Legal 14, Legal 6). The read of Compliance's register by Privacy & data protection gets a context-map row in both maps, as work under Legal 14.
- **(d) The dollar cap on pricing advice** is set by rule (open register 4 P-03; K-18), its figure set by the Management Team at the first operating budget and reviewed with each yearly budget. Neither The Board nor the board of directors sets it.

Two agents changed their own findings on new evidence (Business Support Team Management on the accepted conflict-of-interest policy; Legal on Data Management & Security's wording for (c)), and two withdrew a row (Shared Operations on pt-085; Management Team Management its alternative steward).

## Step 2: Governance

The six Management agents agreed for Governance, with no objection. Human Resources listed where (b) must reach (bonus payout guarantees 6 and 7 and its error row, its specification, bonus structure design, and the three teams' allocation contracts, the Technical one included). Finance & Investor Relations asked that (d) read: "an upper dollar cap set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18)". Three points were named for The Board:

1. Team Management: that the side an Owner section names is the providing side is the agents' reading, not a recorded decision.
2. Strategy & Governance: whether the edge from outside-service contracting to purchase requirements definition stays, now that its journey basis is gone.
3. Strategy & Governance: who passes on a team's budget line (Procurement Advisory's row 162). Financial Advisory reads Financial Advisory 7 as settling it: the team carries the line with its own request.

The consistency reviewer checked the findings: all 9,727 rows' contract ids resolve, every steward role is in a graph, and no decision code a contradiction cites is missing from the record (52 contradiction rows cite a policy, a contract row or a conflict number in words, which the script did not read).

## Step 3: The Board

The Board confirmed the round on 16 December 2026 and chose the recommended option on all four points:

- **Contracts:** all 949 accepted, covering their decided terms only; the 6,506 proposed terms are marked and stay proposals; the agents' other findings are applied with the consent rounds' changes.
- **Stewards of the nine contracts whose Owner section names the other side:** the side the Owner section names is the providing side, and its role stewards the contract (Enterprise risk officer, Workplace technology administrator, Semantic registry curator, Mentor); the other side still consents to a change.
- **The edge from outside-service contracting to purchase requirements definition:** left open in the contract, for its steward to settle as a graph change later.
- **A team's budget line:** the team carries its own budget line with its request to Procurement Advisory; Financial Advisory passes nothing on (Financial Advisory 7).

## Step 4: apply

Each domain agent applies every findings row on the contracts it stewards, from its own review and the other side's, with the changes in [`apply/CHANGES.md`](apply/CHANGES.md); the worklists are in `apply/`, and changes to error vocabularies, graphs, context maps and glossaries are noted in `apply/notes/` and carried out after.

**Done.** All 56 worklists were applied: 947 of the 949 contracts changed (two had no row to apply), 7,382 terms or parts of terms are marked *Proposed*, and 931 contracts carry at least one mark (18 have none). The overrides in `apply/CHANGES.md` were applied where the worklists named them; a check afterwards found every one in place, and found one decided guarantee deleted by mistake (Vendor sourcing and selection, guarantee 9, Human Resources 18 and Strategy & Governance 8), which was restored. A script then set the front matter of every contract: `status: accepted`, `version: 1.0.0`, the steward (the capability entry's, or the providing side's, with The Board's nine), and `decision` naming the Management domain map row of 16 December 2026. Error codes: 2,024 are `accepted` because an unmarked error row of an accepted contract uses them and their class is not `undecided`; 2,375 stay `draft` (undecided codes, and codes only proposed rows use); 618 are retired. `scripts/catalog_models.py` now allows `accepted` in an error row's Status.

The changes the apply noted for other files are gathered in [`apply/FOLLOW-UP.md`](apply/FOLLOW-UP.md) and were carried out where the fix was plain and rested on a recorded decision:

- **Graph:** seven `governed_by` edges added for policies a contract now lists under "Rules enforced" (the catalog check, E7, required them); six edges removed, one replaced and one added as the findings settled ([`apply/FOLLOW-UP-STEWARD.md`](apply/FOLLOW-UP-STEWARD.md)). The edge from Outside service contracting to Purchase requirements definition stays (The Board, B3).
- **Error vocabularies and glossaries:** codes retired or reworded, glossary terms reworded or added, as listed in [`apply/FOLLOW-UP-STEWARD.md`](apply/FOLLOW-UP-STEWARD.md). No new code was created.
- **Context maps:** the privacy rows (named point (c)) in the Business Support and Management maps, and the diagrams regenerated ([`apply/FOLLOW-UP-CARTOGRAPHER.md`](apply/FOLLOW-UP-CARTOGRAPHER.md)).

All ten checks pass, with `export_rdf.py` and `catalog_models.py`.

## Later work

Approval leaves these open; none blocks it.

- **The proposed terms.** Each stays a proposal until a recorded decision settles it and its mark is removed.
- **Error codes a decided term needs.** Several decided rows still use an `undecided` code, and some fixes need a new decided code (among them the personal-stake member case, the profit-share pay-run row, a privacy exception request, the responsibility move and the tax registration); the codes are for the owning domain agents to propose. Undecided codes that tool designs still cite stay live until the tool designs change.
- **Items left open in the follow-up:** the left-open lists in `apply/FOLLOW-UP-STEWARD.md` (17) and `apply/FOLLOW-UP-CARTOGRAPHER.md` (4, among them the compliant-path routing row, for Legal and Service Management), and the "Left open or unclear" section of `apply/FOLLOW-UP.md` (71 notes), each with its reason.
- **Open questions renumbered** in some contracts: citations of "<contract>, open question N" in other files are to be checked against the new numbers.
- **Three phrases "any member may escalate"** in Product Team Management contracts that no finding named.
- **The product and delivery risk contract:** Strategy & Governance applied its row over Risk & Compliance's, following context-map line 63; Risk & Compliance to confirm.
- **A journey change** (corporate strategy cycle, stages 6 and 7) found in the review: it changes a journey, not a contract.
- **B4's knock-on** to the expense-advice contract and to the context map.
- **Tool designs** are the next level, and they will meet the event ids, error codes and guarantee numbers this round changed.
