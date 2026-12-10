---
name: route-to-domain-agent
description: 'Find which domain agent owns a subdomain or question, and frame the question so the agent answers within the invention rule. Use before delegating any domain or subdomain question.'
---

# Route a question to a domain agent

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`).

1. **Find the owner.** Look the subdomain up in the "Domain agents" table in `.claude/README.md`, or search the domain maps with `grep -rn "<subdomain>" ontologies/*/domain-models/domain-map.md`. Names can repeat across teams: "Management" and "Finance" are both Product Team domains (`pt-management`, `pt-finance`) and Management Team concerns (`mgmt-*`). Go by the team.
2. **Split questions that cross domains.** Give each agent only its part. A link between two domains goes to both owners. Responsibility shifts between teams always go back to the user.
3. **Consult the whole topic.** If the question touches a topic in `.claude/topics.yaml` (money and books, pricing and limits, billing, buying, people, decisions and escalation, legal and risk, security, standards, ontology, marketing and customers, innovation), ask **every** agent in that topic for its side, not just the first owner you found. That way different teams don't get different guidance on the same thing.
4. **Frame the question.** Tell the agent:
   - the question, in one or two sentences;
   - whether design is wanted ("propose options") or only facts ("what do we already have / what does the law say"). The agent may invent only when design is wanted, and only for this question;
   - any constraints the user stated;
   - whether it may write to the repository, and on which branch.
5. **Compare before reporting.** Put the answers side by side. Where they agree, give one combined answer and name the agents behind it. Where they contradict each other, or an agent reported **Cross-team conflicts**, show both positions with their files and leave it as an open question. Don't choose between them yourself. Then sort the conflicts: put one to the user now only if its answer would change a journey's stages, a capability's owner or a specification's outcome, and park the rest as open questions in the owning domain map.
6. **Bring the answers back unchanged in meaning,** written plainly for the user (`write-plainly`). Keep each agent's **Proposals** labelled as proposals when you report them. Don't merge them into facts or decisions. If the user adopts one, record it with `record-decision`, in every team the decision touches.
