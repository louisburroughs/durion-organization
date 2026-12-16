# Apply notes: tech-experimentation-innovation-a

## Graph edges

- `tech:catalog/contract/adopter-fault-notification`, Related capabilities (tech-experimentation-innovation-a:31): stage 5 of `tech:journey/adopter-fault-notification` also uses `tech:capability/innovation-packaging`; no edge from Adopter fault notification to it is listed or in the graph. Open: whether `precedes`. Contract text left as is.
- `tech:catalog/contract/adopter-fault-notification`, Related capabilities row 4 (tech-experimentation-innovation-a:32): the graph edge note on "Adopter fault notification precedes Component advisory and withdrawal" says "whether both warn adopters is open"; the contract's reason (one warner per item, Experimentation & Innovation 3) is the later reading. Bring the graph note in line. Contract text left as is.

- `tech:catalog/contract/cross-context-validation`, Related capabilities row 1 (tech-experimentation-innovation-a:80): "Agent tooling from methods precedes Cross-context validation"; its reason "Not `requires`: no agreed link brings the tooling to this subdomain" no longer holds (AI & Agent Engineering 11, two-way row). Open: whether the graph edge becomes `requires`. Contract text left as is.

- `tech:catalog/contract/innovation-adoption-register`, Related capabilities row 2 and the closing sentence (tech-experimentation-innovation-a:106): row 2 says a `requires` edge from Shared asset dependency tracking "is now supported" (Knowledge Engineering 4); the closing sentence says no `requires` edge is reported. Open: which edge (graph keeps `precedes`). Contract text left as is.

- `tech:catalog/contract/innovation-generalization`, Related capabilities, all three rows (tech-experimentation-innovation-a:109): they cite stage 6 of `pt:journey/local-innovation-sharing`, which no longer exists (that journey ends at stage 5). Open: restate the edges against `tech:journey/innovation-generalization-and-validation`. Contract text left as is.

- Technical graph, `tech:capability/adoption-support` `relates_to` Product Evolution ("destination of packaged reusable assets") (pt-product-development-b:200): both context maps end the "packaged reusable assets" row in Product engineering; align the graph relation to `pt:subdomain/product-engineering`. Needs agreement from `pt-product-evolution`.

- `tech:catalog/contract/product-team-innovation-intake`, Related capabilities closing paragraph (tech-experimentation-innovation-a:233): the harvest (stage 6 of `pt:journey/product-retirement`) now comes before stages 7 and 8 (Product Evolution 10). Open: whether `precedes` edges to the capabilities of stages 7 and 8 follow. The paragraph's first sentence ("No edge is reported to the capabilities of stages 6, 7 and 9") and Inputs row 4 ("stage 8") still cite the old stage numbers; left as written.

## Error codes

- `tech.undecided.agent-tooling-to-validation-route` (tech-experimentation-innovation-a:78): its row is deleted from `tech:catalog/contract/cross-context-validation` (route settled, AI & Agent Engineering 11). The code stays draft in `errors.md`; check whether any other contract still raises it, and if none does, mark it retired.
- `tech.declined.data-not-allowed-in-sandbox` (tech-experimentation-innovation-a:79): the duplicate row in `tech:catalog/contract/cross-context-validation` merged into one (row 10 kept, "P-78; K-21" in its code cell). Exact wording stays open. The same merge was made in `tech:catalog/contract/non-production-isolation` (rows 4 and 5, row 4 kept; tech-experimentation-innovation-a:169).

- `tech.undecided.innovation-material-data-rules-not-stated` (tech-experimentation-innovation-a:124 and :229): the data rule is settled (P-78, K-21, C-05; sandbox policy point 4); only the masking method is open. Its rows in `tech:catalog/contract/innovation-generalization` (Error behaviour row 9) and `tech:catalog/contract/product-team-innovation-intake` (Error behaviour row 7) are marked proposed and left as written. Open: which code replaces it (perhaps `tech.declined.data-not-allowed-in-sandbox` plus an undecided code for the masking method); then reword or retire it in `errors.md`.

## Other files (not edited here)

- Capability entry `tech:catalog/capability/research-agenda-setting`, open question 9 (tech-experimentation-innovation-a:239): still says the context-map rows carry facilitation and escalation "for hiring only"; the Business Support and Management "Consensus decisions & escalation" rows now carry any matter (E-0 to E-3). Out of date; to be fixed in the entry.

## Glossary

- Technical glossary, "Learning experiment" (line 188; tech-talent-development:243): its note "whether the Technology researcher or the member must agree to it is open" predates Talent Development 8 (the Technology researcher agrees to host) and tech-061 (the member's own agreement, agreed with the Mentor as a revision of the plan). Reword the note accordingly. Per CHANGES.md (tech-talent-development), the term is in the glossary, so the contract's Shared meaning row is no longer marked proposed.

## Open, contract text left

- `tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`, Owner (tech-talent-development:244): settled by CHANGES.md B2, steward `tech:role/mentor`; the script sets it. Owner section left as written (it already names Mentoring & skill growth). "Context-map link realized" paragraph 3 (tech-experimentation-innovation-a:139) was already marked *Proposed:*.

- `tech:catalog/contract/adopter-fault-notification`, Links (tech-experimentation-innovation-a:33): the row "packaged reusable assets" now carries the warning; whether the cross-domain contract is amended to carry it is not recorded. Left as written here. The cross-domain contract now carries the fault warning, corrected package and withdrawal notice in its Exposed table (row :173, applied); the adopter-fault-notification Links sentence can be brought in line in a later pass.

- `tech:catalog/contract/innovation-adoption-register`, Inputs row 2 "An adoption" and Outputs row 2 (tech-experimentation-innovation-a:95): the contract does not cite R-28 (the adopting team's Product engineer records an adoption in the register). Whether adoptions still pass through this capability is open; no text given. Left as written; the row's open clause is marked proposed.
- Product Team context map (tech-experimentation-innovation-a:107): only the Technical map was checked for the two-way "innovations discovered locally; adoption report back" row; the Product Team map's matching row should be checked by the cartographer.

done: tech:catalog/contract/adopter-fault-notification, 18 marked proposed, 8 changes
done: tech:catalog/contract/adoption-documentation, 13 marked proposed, 1 changes
done: tech:catalog/contract/adoption-support, 11 marked proposed, 1 changes
done: tech:catalog/contract/cross-context-validation, 11 marked proposed, 11 changes
done: tech:catalog/contract/cross-team-migration-method, 5 marked proposed, 3 changes
done: tech:catalog/contract/innovation-adoption-register, 10 marked proposed, 2 changes
done: tech:catalog/contract/innovation-generalization, 15 marked proposed, 2 changes
done: tech:catalog/contract/innovation-packaging, 12 marked proposed, 0 changes
done: tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments, 8 marked proposed, 3 changes
done: tech:catalog/contract/migration-method-development, 11 marked proposed, 2 changes
done: tech:catalog/contract/non-production-isolation, 6 marked proposed, 4 changes
done: tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets, 4 marked proposed, 11 changes
done: tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components, 6 marked proposed, 4 changes (tech-architecture-standards-b:229 applied, so the Shared meaning row "Reusable component" is not marked proposed: the term is in the Technical glossary, line 244, superseding tech-experimentation-innovation-a:187; b:230 needs no change)
done: tech:catalog/contract/portability-pattern-capture, 11 marked proposed, 2 changes
done: tech:catalog/contract/practical-experimentation, 10 marked proposed, 4 changes (duplicate `tech.declined.data-not-allowed-in-sandbox` rows 7 and 8 merged into row 7; open questions renumbered 1 to 6; whether the two D-11 rows have cross-domain contracts is open)
done: tech:catalog/contract/product-team-innovation-intake, 13 marked proposed, 4 changes
done: tech:catalog/contract/research-agenda-setting, 15 marked proposed, 7 changes
