---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-2
status: draft
owner: Management Team (Governance)
---

# The leftovers: round 1 collated, and the consent round

Round 1 answers are in `round-1/<agent>.md`. Below, per point: where the members agree, where they differ, and one candidate wording drawn only from their answers. Nothing is decided; each answer is a proposal until The Board confirms it.

## L1: which Technical capability records an admission or a decline (tech-team-management, tech-talent-development, mgmt-human-resources)

**Agreed.** No existing capability fits (`member-selection` compares people; `membership-change-handling` covers leavers; `graduate-intake` starts after admission; `consensus-decision-making` sits in another subdomain). A new capability in Membership & hiring records the admission or the decline with a team-level reason and gives a decline to `mgmt:capability/technical-team-placement`; it uses `tech:capability/consensus-decision-making` to reach the decision.

**Differs (name only).** `tech:capability/placed-person-admission` (both Technical agents) or `tech:capability/placement-admission` (Human Resources).

**Candidate wording.** "A new candidate capability, `tech:capability/placed-person-admission` (Placed person admission), in `tech:subdomain/membership-hiring`, records the Technical Team's admission of a placed person or its decline with a team-level reason and no comparison of people, and gives a decline to `mgmt:capability/technical-team-placement`. It reaches the decision through `tech:capability/consensus-decision-making`; after an admission, the person goes on to `tech:capability/graduate-intake` or onboarding as today."

## L2: a rule on repeated declines or asks (same members)

**Agreed.** There is a rule with no number, held on the Technical Team's side and applied by the new capability: a further ask is a new consensus, and it must say what has changed since the decline. Management gets no cap on the team's declines; any count or waiting period is the Technical Team's policy content, not set here.

**Differs (small).** Human Resources adds that, when it declines, the team states whether it would take another ask and what would have to change, and that Talent acquisition does not put the same person to the same team again until that is met. Talent Development adds that the rule limits the asking, not the person, and keeps no count. Team Management lists as open how long decline records are kept.

**Candidate wording.** "When the Technical Team declines a placed person, its record states whether it would consider another ask and what would have to change. Talent acquisition does not put the same person to the same team again unless the ask states what has changed against that record; the role holder may still place the person elsewhere or leave them where they are. A further ask is a new admission consensus. The rule limits the asking, not the person, and keeps no count of declines; any limit or waiting period is the Technical Team's policy content and is not set here. How long decline records are kept stays open (Records management & retention)."

## L3: the Product Team's risk report (pt-management, pt-finance, mgmt-risk-compliance)

**Agreed.** No Product Team capability produces the one approved risk report per cycle (Business Support and Technical each have `team-risk-reporting`). A new `pt:capability/team-risk-reporting` in the Product Team's Management domain produces it, approved by the team's own consensus, and sends it to Enterprise risk (`mgmt:capability/enterprise-risk-register`). A team vendor's own risk result, kept in Purchasing & outside services (`team-vendor-management`, `team-vendor-exit-planning`), is an input to it; it has no route of its own to Enterprise risk, and nobody outside the team approves it.

**Differs.** Subdomain: Consensus decisions & escalation (Product Team Management) or Project management (Risk & Compliance, as in the other two teams). `pt:capability/financial-risk-reporting`: Product Team Finance makes it an input to the team's report; Risk & Compliance notes it now reports straight to Enterprise risk.

**Candidate wording.** "A new candidate capability, `pt:capability/team-risk-reporting` (Team risk reporting), in `pt:subdomain/project-management` as in the Business Support and Technical Teams, assembles the team's one risk report per cycle ("no risk" when none), approved by the team's consensus, and sends it to `mgmt:capability/enterprise-risk-register`. Its inputs include the team's own vendor risk result from Purchasing & outside services (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`) and the financial risks from `pt:capability/financial-risk-reporting`, which no longer goes to Enterprise risk on its own. The Product Team context map's row from Purchasing & outside services to the Management Team becomes an internal input; the Management map's row is unchanged."

## L4: a vendor that fails Procurement's checks (tech-architecture-standards, mgmt-shared-operations, bss-procurement-advisory)

**Agreed.** "A different vendor Procurement wants" is no longer a reason for a return: Procurement confirms the checks, not the choice. It is struck from Management context map line 365, Technical line 236 (tables and diagrams) and guarantee 8 of the Technical `shared-vendor-selection` contract. The returned recommendation no longer supports a contract; the Technical Team alone decides what follows, in `tech:capability/build-or-buy-evaluation`. The return names the vendor, the failed check and why, and that nothing was contracted, on the existing row; the Technical Team's answer comes back on the existing "Selection of vendors every product depends on" row and restarts the checks. No new link.

**Differs (small).** Architecture & Standards: the recommendation does not fall automatically; it shows as "returned: checks failed" until Build-or-buy evaluation confirms it again once remedied, or approves a changed one. Procurement may offer another vendor as a candidate for evaluation, as an input, not a return. Shared Operations leaves open a vendor that passes the checks but will not sign on acceptable terms.

**Candidate wording.** "A vendor every product depends on that fails the supplier risk assessment or exit plan returns to the Technical Team with the failed check and why; nothing is contracted meanwhile. The recommendation does not fall automatically: it stands as 'returned: checks failed' until `tech:capability/build-or-buy-evaluation` either confirms the same vendor once the failure is remedied or approves a changed recommendation, which comes back on the existing selection row and restarts the checks. A failed check is the only reason for a return; Procurement may suggest another vendor only as a candidate for the Technical Team's evaluation. 'A different vendor Procurement wants' is struck from both context maps and the contract. A vendor that passes the checks but will not sign on acceptable terms is parked as an open question in the Management domain map."

## L5: financing counsel's external link and stage 5 of the capital raise (mgmt-finance-investor-relations, mgmt-shared-operations, bss-legal)

**Agreed.** A two-way link through the anti-corruption layer from each of New investor relations, Capital planning and Existing investor relations to External legal counsel (instruction from the one named subdomain; advice, drafts and filings back), replacing the one-way row 214. Procurement stays the route for the engagement. Stage 5 keeps `mgmt:role/investor-relations-officer` and `mgmt:role/chief-executive-officer` and adds `mgmt:role/corporate-buyer` for the engagement. No new role.

**Differs.** The Business Support role in stage 5: Legal cannot accept keeping `bss:role/contract-counsel` (it implies Legal drafts or negotiates, which `bss.undecided.transaction-contract-support-scope` leaves undecided) and proposes `bss:role/regulatory-advisor` as adviser on request; Finance & Investor Relations would keep contract counsel as adviser; Shared Operations would remove it or keep it as adviser only if Legal agrees. Shared Operations asks where the engagement is drawn (the existing Suppliers row or a new Procurement–counsel row). Finance & Investor Relations flags overlap with Governance's "advice and drafting for transactions" (line 187).

**Candidate wording.** "The Management context map draws a two-way link, through the anti-corruption layer, from each of New investor relations, Capital planning and Existing investor relations to External legal counsel: instruction on a financing from the one named instructing subdomain; advice, drafts and filings back. It replaces the one-way row from External legal counsel to New investor relations. The engagement itself stays on Procurement's existing Suppliers row. Stage 5 of `mgmt:journey/capital-raise` uses `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer` and `mgmt:role/corporate-buyer`; `bss:role/contract-counsel` is replaced by `bss:role/regulatory-advisor`, advising on request. Which role instructs for Capital planning and Existing investor relations, and whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, stay open for Finance & Investor Relations; the overlap with Governance's transaction row is parked for `mgmt-strategy-governance`."

## Round 2 (consent)

For each point you are a member of, read this file and the other members' round-1 files for that point. Then, in `round-2/<your-agent-name>.md` (front matter `status: draft`), write one section per point with exactly one of:

- **Can live with** the candidate wording (you may add a note);
- **Objection**: what you cannot accept in it, why (with the decision or file it rests on), and the smallest change of wording that would let you live with it;
- **Stand aside**: the point is not yours to settle.

A preference is not an objection: object only to what your domain cannot work with. Edit nothing else. Reply with one line per point.
