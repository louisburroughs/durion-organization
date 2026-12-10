---
name: record-decision
description: 'Record a decision the user has made in the owning team''s "Decisions from review" table, and carry its effects into the domain and context maps. Use whenever a question is answered or a proposal is adopted.'
---

# Record a decision

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). Record the user's decision in their terms. Don't widen it, and don't fill in details they didn't give.

1. Find the owning team: the team whose responsibility the decision settles. If it moves a responsibility between teams, record it in **both** teams' domain maps.
2. Add a row to "Decisions from review" in `domain-models/domain-map.md`, using the table's existing columns (Question | Decision). Bold the deciding team, as the existing rows do. Write the row plainly (`write-plainly`): a reader who is not a specialist should see what was decided and what it changes, without changing the user's meaning.
3. Remove the question from "Open questions" or "Grouping decisions to confirm" if it was listed there.
4. Apply the effects: `change-subdomain` for scope changes, `add-context-link` for interfaces. Update the team README or the guidelines if they state the old position.
5. If the decision changes a product-ontology rule's status from Proposed to Established, update the tag in `guidelines/product-ontology/` and cite the decision.
6. A recorded decision is what allows `promote-to-catalog` later. It doesn't promote anything by itself.
