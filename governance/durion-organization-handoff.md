# Session handoff: durion-organization

Paste this as your first message in Claude Code, or save it in the repository (for example as `.claude/session-handoff.md`) and refer to it with `@.claude/session-handoff.md`. It carries over what a long claude.ai session with Louis established that isn't already written in the repository.

---

You are continuing work on **louisburroughs/durion-organization**, the organization ontology of Durion Support Services, with Louis (the owner).

**First:** read `CLAUDE.md`, `.claude/README.md` and the four `ontologies/<team>/domain-models/domain-map.md` files. They are the source of truth. This note adds history, preferences and open items. Where this note and the repository disagree, the repository wins, because other sessions have changed it too: PRs #12 and #14 added how-to guide 08 and the durion appendix, and changed guide 7's "who decides" section.

## State at handoff (3 December 2026)

- `main` is at `7147f54`, with PRs #1 to #14 merged and none open.
- It contains four team ontologies: Management, Business Support, Technical and the generic Product Team. Each has a domain map, context maps, Graphviz diagrams, RAG, a knowledge graph, a catalog and a tools folder.
- `.claude/` holds 26 generated domain agents, 4 support agents, 9 skills, `topics.yaml` (12 cross-team topics) and `research-sources.yaml` (110 allow-listed hosts).
- The product-ontology guidelines are 01–07, how-to guide 08 and an appendix. The vector poster v2 is current.
- Checks: `python3 scripts/validate_graphs.py` (last result: 4 graphs, 26 nodes, 0 errors) and `python3 scripts/generate_agents.py --check`.

## How Louis works

- **Git:** work on a branch, open a PR against `main` and never push to `main`. Louis merges the PRs himself; the claude.ai session wasn't permitted to merge.
- **Commit identity:** `git -c user.name="Claude" -c user.email="noreply@anthropic.com" commit ...`. Use whatever attribution trailers your environment requires.
- **PRs:** in the claude.ai sandbox, `gh pr create` failed, so PRs were opened with `gh api repos/louisburroughs/durion-organization/pulls -f title=... -f head=... -f base=main -F body=@file`. Use `gh pr create` if it works for you.
- **Questions:** Louis answers questions in numbered rounds. Ask when a change shifts responsibility between teams, then record the answer in that domain map's "Decisions from review" table. Otherwise make the call and list knock-on effects in the PR.
- **Diagrams:** check every diagram change visually (`dot -Tpng -Gdpi=60 x.dot -o /tmp/x.png`, then look at it). Louis cares that layouts are untangled and readable.
- **Brand:** never redraw or recolour a logo. Place the supplied artwork as it is.

## Decisions made in conversation (the background to the domain maps)

Most of these are already in the "Decisions from review" tables. They're listed here so that you don't reopen them.

- **Operating model:** Product Teams approximate autonomous enterprises. The member agreement is the TMLU. "Pod" became "Team" everywhere, and the Rev 6 operating model became Rev 7.
- **Portfolio:** "portfolio" always means the *product* portfolio.
- **Finance split:** finance *transactions* (revenue collection, accounting, payables, tax, capital) belong to Management. Financial *advice* to Product Teams (product economics, profit participation, pricing, budgets, expenses) belongs to Business Support.
- **Business Support funding:** it is funded by a percentage of total profits.
- **Billing:** it is automated and embedded in each product. The Technical Team sources or builds it, and it stays standardized, most likely through a third party, to avoid handling PCI compliance and tax. All revenue is reported and collected centrally by Management.
- **Technical Team:** it owns practices and tooling, not execution, and runs nothing. Tools-development sandboxes belong to the Technical Team; product-development sandboxes belong to the Product Team's SRE subdomain. The team that built a tool has governance responsibility for it. Tools are adopted only when a Product Team (or Business Support) selects them.
- **People:**
  - Management Team owns HR, payroll and benefits.
  - Business Support's people work covers training, materials, preliminary screening and finding recruiting partners only.
  - Hiring decisions stay with the Product Teams and Management.
  - Before mediation, Management talks with Business Support about the steps already taken.
  - Teams keep their own agreements; Management holds the originals for termination cases.
  - Insurance is part of enterprise risk.
- **Marketing and analytics:** methods and training come from Business Support; each team produces its own.
- **This repository:** it belongs to Management (Governance).
- **Product Team names:** the domains are Product Development, Go-to-Market, Customer Experience, Product Ontology, Management, Finance and Product Evolution. Inside Product Development the subdomains are Product engineering, DevOps and SRE. Project management sits under the Product Team's Management domain.
- **Agents:**
  - Only domain agents may invent, only for the question asked, and they label it as proposals.
  - Agents on the same topic cross-reference each other and report conflicts.
  - Durion acts globally: compare at least the EU, the US and the UK.
  - Rules 16–18 in the guidelines are tagged *Proposed*.
- **Poster:**
  - The Positivity card shows the light Positivity lockup.
  - The bottom Product Ontology bar was removed, and "From domain knowledge to working software" was merged into the top bar.

## Tools that lived only in the claude.ai session

- **Diagram generators:** Python scripts produced the first `.dot` files, and they were not committed. The `.dot` files are now the source, so edit them directly.
- **Poster rendering:** `poster/v2-vector/source/poster.html` is 2592 × 3840 px (27 × 40 in). To re-render it with Playwright and Chrome:

  ```python
  # python3 render.py <abs path to poster.html> <out.pdf> <out.png>
  import sys
  from playwright.sync_api import sync_playwright
  src, pdf, png = sys.argv[1:4]
  with sync_playwright() as p:
      b = p.chromium.launch(executable_path="/usr/bin/google-chrome")  # or omit for bundled Chromium
      pg = b.new_page(viewport={"width": 2592, "height": 3840}, device_scale_factor=0.5)
      pg.goto("file://" + src); pg.wait_for_timeout(1500)
      pg.screenshot(path=png)
      pg.pdf(path=pdf, width="2592px", height="3840px", print_background=True)
      b.close()
  ```

  The outputs are `poster/v2-vector/durion-organization-ontology-v2-27x40.pdf` and `durion-organization-ontology-v2.png`. Look at the PNG before committing.
- **Brand assets:**
  - The Durion Positivity Design System (Claude Design System artifact) is at https://claude.ai/artifact/94P6UZSbjHvXCvUQrPN1oN. It has the Durion Support Services logos, the Barlow Semi Condensed and Noto Sans fonts, and the tokens.
  - The Positivity product logos are in `louisburroughs/durion-positivity-frontend` under `design/source/images/`; the light lockup is the one on the poster.
  - The brand rules are in that repository's `design/source/durion-style-guide.md`.
- **Out-of-date design canvas:** the poster's earlier Claude Design canvas (https://claude.ai/artifact/VLJxkJCkJJ3NBpeNcKhsbz) no longer matches `poster.html`.
- **Docx edits:** the operating model `.docx` was edited by unpacking it, merging runs, replacing text only inside `<w:t>` elements and `descr` attributes, then re-zipping and validating. Keep the `.md` text copy beside it in step.

## Open items (offered, not started)

1. **Operating Model Rev 8:** put the current poster in as Figure 1 and bring the text up to date with the domain maps. This is the largest remaining inconsistency.
2. **Knowledge graphs:** replace the poster-era capability nodes in each `graph.yaml` with the agreed domains and subdomains. Only do this when Louis asks: it's a deliberate step, using the `promote-to-catalog` skill.
3. **Team READMEs:** their responsibility tables still list the original poster's items.
4. **CI:** add a GitHub Actions workflow that runs both check scripts. The repository has no CI yet.
5. **Allow-list:** Louis is adding the 110 research hosts to the network allow-list. Until he does, agents can't research outside the repository.
6. **Product Team open questions:** pricing, buying and signature limits, the escalation procedure, hiring and transfer, profit definitions, incubation and failure criteria, and the team constitution.
7. **Jurisdictions:** where Durion's entities, teams and customers are located isn't recorded.
8. **Workshop:** the first product ontology, for Positivity. It lives with the product (the durion workspace), not in this repository. Guide 08 and the appendix cover how to build it.
