---
id: mgmt:review/open-register-4-round-2-brief
status: draft
owner: Management Team
---

# Fourth open register: round 2 brief (consent)

Round 2 of the consensus round on the fourth open register (the `team-consensus` skill). Round 1 is in `round-1/`. Its collation is in `ROUND-2.md`: each team item (T) has a status and a candidate wording or lettered options. Round 2 covers only the T items and the "Cross-team conflicts reported" in `ROUND-2.md`. Policy (P), role (R) and evidence (E) items are not in this round: they go to The Board.

## What you do

1. **Find your items.** In `ROUND-2.md`, search the section "T items" (and the section "Cross-team conflicts reported") for your agent name. Respond to **every** T item whose row names you (as an answering agent, an owner, or under "agents who must respond" / "needs agreement from"), and to every numbered conflict (C1 to C54) that names you. Respond to nothing else. `ROUND-2.md` is large: search rather than read it whole. Where a wording ends in "[text cut]", read the full text in `round-1/<agent>.md`. The register row is in `register-<team>.md`.
2. **Items no agent answered in round 1** (see "Items no agent addressed"). These agents give an answer in their own domain, or stand aside and say whose it is:
   - bss4-062 and bss4-064: `bss-team-management` (with `bss-coaching-advice` for bss4-062).
   - tech4-074: `tech-architecture-standards`.
   - pt4-067 and pt4-068: `pt-management` (pt4-067 is the Product Team side of mgmt4-057, answered by `mgmt-strategy-governance`).
   - pt4-070: `pt-product-development` names the sending operation.
3. **Give one response per item:**
   - **Can live with:** the candidate wording (an **agreed** or **already settled** item) or one of the options (a **positions differ** item or a conflict: name the letter or the side, and say if you can live with more than one). Add a wording change only if you need it to live with the item, and keep it short.
   - **Objection:** you cannot live with it. Say exactly what the objection is, which recorded decision or principle it rests on, and **what would change your mind** (the wording you could live with).
   - **Stand aside:** you have no stake, or the item is outside your domain.
   - For mgmt4-059 (moved to "not a team question": a Standards decision by Management Team consensus with the CTO agent's agreement), say whether you agree with that.
4. **Reasons.** Base them on the repository: recorded decisions (each team's `decisions-steward-survey.md`, the domain maps' "Decisions from review", `../open-register-3/CONFIRMATIONS-3.md`), the founder's intentions (`principles/founder-intentions.md`) and the core principles. The escalation path is settled (REVISIT E-0 to E-3, K-01 to K-07): do not reopen it. Anything you invent is a **Proposal**, labelled as such, and only inside your own domain.
5. **Never answer** a policy-content question (a figure, limit, period or rule text), a role question (who holds a responsibility) or one that needs outside evidence. Write "Not a team question (P / R / E)" with one line why.
6. **Do not edit any other file.** Do not change the ontology. Do not commit or switch branches.

## Output

Write `round-2/<your-agent-name>.md`:

```markdown
---
id: mgmt:review/open-register-4-round-2/<your-agent-name>
status: draft
owner: <your team>
---

# Round 2: <your-agent-name>

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-035 | Can live with | B | ... |

## Cross-team conflicts
(any contradiction with another team's agent that you see but must not resolve; "None" if none)
```

One row per item, T items first in id order, then conflicts (C-numbers). Keep each reason to one or two sentences. Write plainly (`.claude/skills/write-plainly/SKILL.md`).
