---
id: mgmt:domain-model/review/open-register-3/round-1
status: draft
owner: Management Team (Governance)
---

# Third open register: round 1 (brief)

This is step 3 of the `settle-open-items` skill: round 1 for the third register ([`README.md`](README.md)). This time The Board asked for the policy and role items to be addressed too. So in the same pass, the domain agents also draft the Proposals The Board will choose from. Evidence items go to the research librarian separately.

You are a domain agent. Answer **only the rows that name you** as an owning agent (as first or other agent) in the README's lists "T", "P" and "R". Read each row's full text in its team register (`register-<team>.md`), and read the files the row cites. Don't answer rows that don't name you.

## T rows: a design choice your team can settle

For each one, give exactly one of these:
- **Answer:** the exact answer. Name the capability, stage, edge, mode, operation, code or wording, so a steward can apply it without asking again. Where the row offers lettered options, pick one.
- **Already settled:** cite the decision or the file that settles it.
- **Not a team question:** say which kind it is instead (P, R or E) and why. This applies especially to the rows listed under "Rows whose kind is in doubt".
- **Stand aside:** the row names you but does not concern your domain.

Add one short reason. Where the answer needs another domain's agreement, name that agent.

Rows that bundle many codes (for example pt3-043, pt3-046, pt3-047): answer code by code, one line each, with retire, replace (name the replacement) or keep.

## P rows: policy content (a figure, limit, period, list or rule text)

The Board sets policy content. For each P row that names you, draft a **Proposal** The Board can accept or change:
- Give two or three lettered options, the one you recommend first, each in one plain sentence a non-specialist can follow.
- Label every option as a **Proposal**. Never present a figure as a fact.
- Where a figure depends on law (for example a retention period or a notice period), say which law, give the jurisdiction (US first, then where Canada differs), and cite the RAG note or allow-listed source. If you have no source, say that the figure is not checked, and mark the row "needs evidence" as well.
- Where you cannot propose anything sensible without information Durion doesn't have yet (for example its revenue or headcount), say so. Offer "decide later, when X is known" as one of the options.

## R rows: who holds a responsibility

A role is not a person or a position: it is a named set of responsibilities someone holds. For each R row that names you:
- Propose the **accountable role**, choosing from the candidate roles in your team's `domain-models/role-map.md` (give the role id), or propose a new candidate role (id, label, one-line responsibility).
- Give the contributing roles if the row asks.
- Label it **Proposal**, and give one or two alternatives as lettered options, recommended first.

Don't answer a role question with a subdomain.

## Rules

- Invent only inside your own domain, only to answer the row, and label invented material **Proposal**.
- Check the other agents in your topic (`.claude/topics.yaml`). Report any contradiction as a **Cross-team conflict**; don't resolve it.
- Don't edit any catalog, graph, tools or domain-model file.

## Output

Write `round-1/<your-agent-name>.md` in this folder, with front matter (`id: mgmt:domain-model/review/open-register-3/round-1/<agent>`, `status: draft`, `owner: <your domain>`). Then give three sections: "T rows", "P rows" and "R rows". Each section has one table:

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |

End with "Cross-team conflicts" (or "None"). Reply with one line: how many rows of each kind you answered.
