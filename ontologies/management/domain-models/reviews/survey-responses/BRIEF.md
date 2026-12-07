---
id: mgmt:domain-model/review/survey-responses-brief
status: draft
owner: Management Team (Governance)
---

# Steward survey: the agent teams' responses (brief)

The Board (the user) asked the agent teams to go through the 544 questions of the [steward survey](../steward-survey.md) and respond, using the agent teams and the `team-consensus` skill (`.claude/teams.yaml`). Where a team cannot respond, the question is sorted by what is missing, so we can see whether a document, a principle or an intention needs updating.

Everything here is a **proposal** from the agent teams. Nothing is a decision until The Board confirms it and it is recorded in a "Decisions from review" table.

## What has changed since the survey was written (6 December 2026)

Read these before answering; they may settle or change a recommendation.

- **Principles** (`principles/principles.md`): The Board ranked them for weight when two pull opposite ways: 3, 4, 9, 12, 5, 8, 6, 11, 10, 7, 1, 2, 15, 13, 14. Principle 10 now reads: when consensus cannot be reached, "we seek advice; when advice doesn't settle it, we raise the matter to get a new perspective, not to force a decision".
- **Founder's intentions** (`principles/founder-intentions.md`): I-1 to I-10, including I-4 (no tie-breakers in teams, tie-breakers for the C-suite), I-5 (CEO and CTO are the founder roles; other C-suite roles are team members), I-6 (products preferred, services allowed), I-7 (the board approves the risk appetite), I-8 (nobody accepts a risk above appetite), I-9 (a position above appetite is reported at once), I-10 (a team may only ask for an exception to a security policy).
- **Recorded decisions of 6 and 7 December 2026** in every team's `domain-models/domain-map.md`, "Decisions from review", among them: the company's name; the founder split; the agent teams; the Durion Product Team producing the organization ontology; the risk appetite decisions (steward survey Finance & Investor Relations 19, risk appetite part; Risk & Compliance 6; Shared Operations 5; Data Management & Security 11); Business Support's own disagreements mediated by a Coaching & Advice member who steps outside the debate.
- **Governance drafts** (`governance/`): evidence of intent, not decisions.

## Round 1: each domain agent responds to its own section

Read your section of the survey (the line range you are given), then for **every numbered question** in it, including those under "Questions that belong to other domains", give one outcome:

| Outcome | When |
| --- | --- |
| `Already decided` | A recorded decision answers it. Cite the team's table and its date. |
| `Answer X` | You can answer it: X is the option letter, or a short modified wording when an option needs changing. Prefer the survey's recommendation unless something above changes it; say when you change it. |
| `Answer X (leaning)` | You lean to X but the record doesn't rule out the others. |
| `Same as <Domain> <n>` | The survey already sends it to another question. |
| `Cannot respond` | You cannot answer it from the domain maps, the decisions, the principles, the intentions and the evidence. Say what is missing (below). |

For `Cannot respond`, say which of these is missing, and be specific:

- **document**: a fact, a piece of evidence or a document is missing (for example the corporate documents, a law, a state). Name it and where it should go (RAG, domain map, governance).
- **principle**: the principles and intentions are silent, or two of them pull opposite ways and the ranking doesn't settle it. Name the principles, and write the intent question The Board would need to answer (about intent, not a policy's content).
- **other team**: the answer belongs to another team's agents. Name the agent and why.
- **policy content**: it only asks for a rate, a threshold, a legal text or a vendor. It is parked (founder intention I-2).

Write your responses to `ontologies/management/domain-models/reviews/survey-responses/round1/<your-agent-name>.md`, with front matter (`id: mgmt:domain-model/review/survey-responses/round1/<your-agent-name>`, `status: draft`, `owner: Management Team (Governance)`) and one table:

```
| # | Outcome | Response | Because | Missing |
| --- | --- | --- | --- | --- |
| 1 | Answer A | one sentence a decision row could use | principles, intentions, decisions, files | (only for Cannot respond: kind: what) |
```

Number questions as the survey does in your section. For a question under "Questions that belong to other domains", write its number as `other <n>`. Write each response so it could go straight into a "Decisions from review" row: say where a responsibility sits (a subdomain) or which role holds it; never name a person. Keep each cell short. Edit no other file. Reply to the main session with only your counts per outcome.

## Round 2: consent inside each team

Each domain agent reads the other members' round 1 files in its own agent team and says whether it can live with each response. Write only objections, to `survey-responses/round2/<your-agent-name>.md`, as a table `| Agent | # | Objection | What would change my mind |`, or the single line "No objections." Object only where a response touches your own domain or contradicts your domain map, a recorded decision, a principle or an intention. Don't block on a point outside your domain: stand aside, and say so if it matters.

## Afterwards

Objections go to facilitation (`bss-coaching-advice`; inside the Business Support agents it mediates from outside the debate), then escalation (Governance, or the Founder agents for the Management agents), then The Board. The founder agents turn every `Cannot respond: principle` into intent questions for The Board. The responses, the objections and their outcomes are gathered in `survey-responses/README.md`.
