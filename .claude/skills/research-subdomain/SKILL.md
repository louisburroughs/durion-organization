---
name: research-subdomain
description: 'Research a domain or subdomain question from the repository and the allow-listed external sites, and report cited findings, gaps and RAG candidates. Use for any question that needs evidence beyond the domain maps.'
---

# Research a subdomain

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). The one exception is a domain agent, which may add labelled proposals after the research.

## Order of work

1. **Repository first:** the team's `domain-map.md`, `context-map.md`, `knowledge-catalog/` and `rag/manifest.yaml`, then the operating model in `ontologies/management/rag/sources/`. Don't search the web for what the repository already decides.
2. **External sources:** only hosts listed in `.claude/research-sources.yaml`, which gives the common list plus the agent's own list. If the evidence is elsewhere, name the site as an allow-list candidate and don't use it.
3. **Authority:** for what binds Durion (law, tax, standards, contracts), cite a regulator, the law itself or the standards body. Practitioner sites are for methods and ideas.
4. **Jurisdiction:** The US is primary, Canada secondary, global goals in the background. For legal, tax, employment, privacy or trade findings, apply US law first (federal law plus the states involved; Delaware for the entity), then say where Canada differs, and say which jurisdiction each finding covers. Never present one country's rule as universal. Durion still aims to act globally: note briefly where going beyond the US and Canada would change the answer, without researching it in depth unless asked.

## Report

Write the report to `write-plainly`: open with the answer in plain words, then the evidence. Readers are not specialists, so say what each source means for Durion in a sentence and link the source for the detail.

- **Findings:** each one a paraphrased claim, the source (title, URL, publisher, date), the jurisdiction it covers and the subdomain it applies to. Keep any quotation under 15 words.
- **Gaps:** what you looked for and didn't find.
- **RAG candidates:** documents worth keeping, with licence status. Add them only with `add-rag-source`, and only when asked.

Research is evidence, not policy. Nothing found here changes a domain map, the catalog or the graph without a recorded decision.
