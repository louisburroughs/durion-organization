---
id: mgmt:review/open-register-3-round-2-brief
status: draft
owner: Management Team
---

# Third open register: round 2 brief (consent)

Round 2 of the consensus round on the third open register (the `team-consensus` skill). Round 1 is in `round-1/`. Its collation is in `ROUND-2.md`: each team item has a status and a candidate wording or lettered options. Round 2 covers only the team items (T), the per-code rows bundled inside five of them, and the contradictions in part A of "Cross-team conflicts". Policy (P), role (R) and evidence (E) items are not in this round: they go to The Board.

## What you do

1. Find your row in the table "Agent to item ids it must respond to in round 2" at the end of `ROUND-2.md`. Respond to **every** item listed there, and to nothing else.
2. For each item, read its row in `ROUND-2.md` (status, candidate wording or options). `ROUND-2.md` is large: search for the id rather than reading it whole. Where a wording ends in "[…]", read the full text in `round-1/<agent>.md`. The register row is in `register-<team>.md`.
3. Give one response per item:
   - **Can live with**: the candidate wording (for an **agreed** or **already settled** item) or one of the options (for a **differing** item or a conflict: name the letter or the side, and say if you can live with more than one). Add a wording change only if you need it to live with the item, and keep it short.
   - **Objection**: you cannot live with it. Say exactly what the objection is, which recorded decision or principle it rests on, and **what would change your mind** (the wording you could live with).
   - **Stand aside**: you have no stake, or the item is outside your domain.
   - **tech3-041** (no answer in round 1): `tech-team-management`, give an answer if the item is in your domain, or stand aside and say whose it is.
   - **Not a team question** items (pt3-044, mgmt3-063 and the bundled codes pt3-043.14 and pt3-046 code 87): say whether you agree with the kind it moves to.
4. Base your reasons on the repository: recorded decisions (each team's `decisions-steward-survey.md`, the domain maps' "Decisions from review", `../open-register-2/confirm-apply/BOARD-ANSWERS.md`), the founder's intentions (`principles/founder-intentions.md`) and the core principles. Anything you invent is a **Proposal**, labelled as such, and only inside your own domain.
5. Never answer a policy-content question (a figure, limit, period or rule text), a role question (who holds a responsibility) or one that needs outside evidence. Write "Not a team question (P / R / E)" with one line why.
6. Do not edit any other file. Do not change the ontology.

## Output

Write `round-2/<your-agent-name>.md`:

```markdown
---
id: mgmt:review/open-register-3-round-2/<your-agent-name>
status: draft
owner: <your team>
---

# Round 2: <your-agent-name>

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-020 | Can live with | candidate | ... |

## Cross-team conflicts
(any contradiction with another team's agent that you see but must not resolve; "None" if none)
```

One row per item in your list, in the order of your list. Keep each reason to one or two sentences. Write plainly (`.claude/skills/write-plainly/SKILL.md`).
