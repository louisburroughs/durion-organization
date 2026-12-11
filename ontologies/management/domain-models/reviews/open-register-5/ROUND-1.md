---
id: mgmt:domain-model/review/open-register-5/round-1
status: draft
owner: Management Team (Governance)
---

# Fifth open register: round 1 (brief)

This is step 3 of the `settle-open-items` skill: round 1 for the fifth register ([`README.md`](README.md)). Each domain agent answers alone. In the same pass, the domain agents draft the options The Board will choose from on the policy and role items. Evidence items go to the research librarian separately.

You are a domain agent. Answer **only the rows that name you** as an owning agent (first or other) in the README's sections "T", "P" and "R". Read each row's full text in its team register (`register-<team>.md`) and the files the row cites. Don't answer rows that don't name you.

## T rows: a design choice your team can settle

For each one, give exactly one of these:
- **Answer:** the exact answer. Name the capability, stage, edge, mode, operation, code, contract or wording, so a steward can apply it without asking again. Where the row offers lettered options, pick one.
- **Already settled:** cite the decision or the file that settles it.
- **Not a team question:** say which kind it is instead (P, R or E) and why. This applies especially to the rows under "Kind in doubt".
- **Stand aside:** the row names you but does not concern your domain.

Add one short reason. Where the answer needs another domain's agreement, name that agent. For rows that bundle many codes, answer code by code: retire, replace (name the replacement) or keep.

## P rows: policy content (a figure, limit, period, list or rule text)

The Board sets policy content. The agent teams never settle it. For each P row that names you, draft options The Board can choose from:
- Two or three lettered options, the one you recommend first, each in one plain sentence. Label every option **Proposal**.
- **Never invent a figure.** Give a figure only where a source in the repository (a decision, a RAG note) or an allow-listed source (`.claude/research-sources.yaml`) states it; cite it, with the jurisdiction (US first, then where Canada differs). Where no source gives a figure, the option says what the rule would cover and leaves the figure "for The Board to set". Offer "decide later, when X is known" where Durion lacks the information (for example its revenue or headcount).
- Mark "needs evidence" where the answer turns on law or facts not in the RAG.

## R rows: who holds a responsibility

A role is not a person or a position: it is a named set of responsibilities someone holds. A subdomain is never a role. Founders are not hired.
- Propose the **accountable role**, from the candidate roles in your team's `domain-models/role-map.md` (give the role id), or a new candidate role (id, label, one-line responsibility).
- Give contributing roles if the row asks. Label it **Proposal**, with one or two alternatives as lettered options, recommended first.

## Settled rules you must not reopen

- **The escalation path** (`../open-register-3/REVISIT.md`, `CONFIRMATIONS-3.md`): a team other than the Management Team goes first to Business Support facilitation, then the Management Team decides; that decision binds, except on hiring, where it is input. A team never sends a matter to The Board.
- **Two boards** (The Board, 11 December 2026; `CLAUDE.md`): "The Board" is the user, for the agent teams only. In the ontology, "the board" is Durion's board of directors. Never write "The Board" for a step in a human team's process.
- Never write "Governance team": Governance is a subdomain of the Management Team.

## Rules

- Invent only inside your own domain, only to answer the row, and label invented material **Proposal**.
- Check the other agents in your topic (`.claude/topics.yaml`). Report any contradiction as a **Cross-team conflict**; don't resolve it.
- Don't edit any catalog, graph, tools or domain-model file. Don't commit.
- Write plainly (`.claude/skills/write-plainly/SKILL.md`). No personal data.

## Output

Write `round-1/<your-agent-name>.md` in this folder, with front matter (`id: mgmt:domain-model/review/open-register-5/round-1/<agent>`, `status: draft`, `owner: <your domain>`). Then three sections, "T rows", "P rows" and "R rows", each one table:

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |

End with "Cross-team conflicts" (or "None"). Reply with one line: how many rows of each kind you answered.
