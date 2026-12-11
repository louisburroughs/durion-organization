---
id: mgmt:review/open-register-5-round-2-brief
status: draft
owner: Management Team
---

# Fifth open register: round 2 brief (consent)

Round 2 of the consensus round on the fifth open register (the `team-consensus` skill). Round 1 is in `round-1/`. Its collation is in `ROUND-2.md`: each team item (T) has a status and a candidate wording or lettered options. Round 2 covers only the T items, the cross-team conflicts (X1, X2, …) and the items no agent addressed. Policy (P), role (R) and evidence (E) items are not in this round: they go to The Board.

## What you do

1. **Find your items.** In `ROUND-2.md`, search sections 2 ("T items"), 3 ("Cross-team conflicts reported") and 6 ("Items no agent addressed") for your agent name. Respond to **every** item whose row names you (as an answering agent, an owner, or under "agents who must respond"). Respond to nothing else. Search rather than read the file whole. Where a wording ends in "[text cut]", read the full text in `round-1/<agent>.md`; the register row is in `register-<team>.md`.
2. **Give one response per item:**
   - **Can live with:** the candidate wording, or one of the options (name the letter or the side; say if you can live with more than one). Add a wording change only if you need it to live with the item, and keep it short.
   - **Objection:** you cannot live with it. Say exactly what the objection is, which recorded decision or principle it rests on, and **what would change your mind** (the wording you could live with).
   - **Stand aside:** you have no stake, or the item is outside your domain.
   - For an item no agent addressed that you own: give the answer in your own domain, or stand aside and say whose it is.
3. **Reasons.** Base them on the repository: recorded decisions (each team's `decisions-steward-survey.md`, the domain maps' "Decisions from review", `../open-register-4/FINAL-SET.md`, `BOARD-ANSWERS.md`, `CONFIRMATIONS-4.md`), the founder's intentions (`principles/founder-intentions.md`) and the core principles. Anything you invent is a **Proposal**, labelled as such, and only inside your own domain.
4. **Settled rules you must not reopen:**
   - The escalation path (`../open-register-3/REVISIT.md`, `CONFIRMATIONS-3.md`): a team other than the Management Team goes first to Business Support facilitation, then the Management Team decides; that decision binds, except on hiring, where it is input. A team never sends a matter to The Board.
   - Two boards (The Board, 11 December 2026; `CLAUDE.md`): "The Board" is the user, for the agent teams only; in the ontology "the board" is Durion's board of directors.
   - A role is not a person, and a subdomain is not a role. Never write "Governance team".
5. **Never answer** a policy-content question (a figure, limit, period or rule text), a role question or one that needs outside evidence. Write "Not a team question (P / R / E)" with one line why.
6. **Do not edit any other file.** Do not change the ontology. Do not commit or switch branches.

## Output

Write `round-2/<your-agent-name>.md`:

```markdown
---
id: mgmt:review/open-register-5-round-2/<your-agent-name>
status: draft
owner: <your team>
---

# Round 2: <your-agent-name>

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-005 | Can live with | B | ... |

## Cross-team conflicts
(any contradiction with another team's agent that you see but must not resolve; "None" if none)
```

One row per item, T items first in id order, then conflicts (X-numbers). Keep each reason to one or two sentences. Write plainly (`.claude/skills/write-plainly/SKILL.md`). Reply with one line: how many items you answered, and how many objections.
