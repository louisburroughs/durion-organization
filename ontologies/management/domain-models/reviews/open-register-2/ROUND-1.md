---
id: mgmt:domain-model/review/open-register-2/round-1
status: draft
owner: Management Team (Governance)
---

# Second open register: round 1 of the one consensus round (brief)

This is step 3 of the `settle-open-items` skill. Every design choice in the second register (the rows of kind **T** in `register-*.md` in this folder) goes through **one** consensus round together. This is round 1 of the `team-consensus` skill: **you answer alone**, without the others' answers.

## Your items

Find your agent name in the table "Agent to T item ids for round 1" at the end of `README.md` in this folder. Answer every item listed there and nothing else. For each one, read:
- its row in `register-<team>.md`;
- the source it cites, which is usually `../open-register/LEFT-OPEN.md`, an apply notes file in `../open-register/apply/`, or `ontologies/technical/domain-models/reviews/journey-branches.md`.

## For each item

Answer from the repository, the recorded decisions and your own domain:
- the recorded decisions are each team's `domain-models/decisions-steward-survey.md` (all sections), `../open-register/FINAL-SET.md` and `../open-register/CONFIRMATIONS.md`;
- the principles are in `principles/`.

You may invent only inside your own domain, and only to answer the question. Label anything invented **Proposal**. Invent no facts, figures, laws or decisions.

Give exactly one of these responses:
- **Answer:** the decision you propose. Word it so it can be carried into the files with no further choice: name the exact capability, stage, edge, subdomain, mode, deviation kind or wording, with ids where they exist. Keep it to one or two sentences. Where the register row gives lettered options, say which one you choose, or give a new one.
- **Already settled:** the decision that settles it, with the file and row.
- **Not a team question:** it is really policy content (P), a role question (R) or needs evidence (E). Say which. Never answer a policy, role or evidence question.
- **Stand aside:** the point is outside your domain, and you leave it to the agents named.

For an item that crosses teams, answer for your own domain only. List any **Cross-team conflict** you see with another agent's recorded position, and don't resolve it.

## Output

Write `round-1/<your-agent-name>.md` in this folder. Start it with front matter:
- `id: mgmt:domain-model/review/open-register-2/round-1/<your-agent-name>`
- `status: draft`
- `owner: <your team>`

Then give one table:

| Id | Response (Answer / Already settled / Not a team question / Stand aside) | The answer, the decision, or the kind | Reason and sources |

End with a list of Cross-team conflicts, or "None". Don't edit any other file, and don't commit.
