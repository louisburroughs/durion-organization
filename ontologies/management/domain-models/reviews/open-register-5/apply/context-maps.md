# Apply notes: `context-map-cartographer` (fifth open register, step 2)

Edited only the four `context-map.md` tables, plus the hand-kept `domain-coupling.dot` of the Product Team and the Technical Team. `generate_diagrams.py` was run (`--check` passes; counts in the image `alt` texts regenerated). Nothing is committed.

**Not done: SVG rendering.** Graphviz (`dot`) is not installed, and an attempt to install a renderer was refused by the permission system. So no SVG was regenerated and no PNG was looked at. All changed `.dot` files are written; the SVGs and the layout check of the two hand-kept diagrams are left to a machine with `dot` (`dot -Tsvg domain-coupling.dot -o domain-coupling.svg` in each `diagrams/` folder, then `generate_diagrams.py`).

## Applied

Management map (M), Business Support map (B), Product Team map (P), Technical map (T).

- mgmt5-001: M row Product portfolio management to Accounting & financial reporting widened with the venture envelope (applied).
- mgmt5-012, mgmt5-014 (X8): M row Compliance to Accounting & financial reporting reworded as settled; M and B rows "Notice to suspend disposal ... fraud" now say Accounting is given nothing about the hold (applied).
- bss5-047 (X8): new two-way row Regulatory & compliance advisory with Compliance, in B and M (applied). The existing legal-hold rows in B and M also got the confirmation back (mgmt5-010), now two-way (applied).
- mgmt5-015: team-level referral row. M has one row per team (Product Teams, Business Support Team, Technical Team) to Compliance, with the mirror in P, B and T (applied; see Open points 2).
- mgmt5-017: new M row Employment & separation to Procurement (applied). The external-party row for the outside investigator was not drawn (not applied: the settled text names only the Procurement row).
- mgmt5-005, X13: new M row Team budget & profit-share allocation to Payables (applied).
- mgmt5-026: widened the Technical row CI/CD practices & pipeline tooling in T and the DevOps row in P (applied).
- mgmt5-028: new row Procurement to Component sourcing in M and T (applied; the pattern is the existing "Shared Operations to Business Support and Technical Teams: open host service" of the Management coupling table).
- mgmt5-038: coaching row in M and B widened with the request for steps already taken (applied).
- E-0 to E-3, pt5-042, tech5-037, bss5-022: the escalation rows were already two-way; added the board of directors' answer to the B, T and one P row (applied).
- Two-boards wording in table cells: "The Board's answer on the Management Team's referral" is now "the board of directors' answer" in M (row 307) and P (row 247), as the coordinator asked; mirrored in the B and T rows above (applied).
- bss5-051: "team and corporate books and actuals" in M and B (applied).
- bss5-052: new internal B row Product economics & profit participation to Team budget & profit-share allocation (applied).
- bss5-034: new internal B row Team & individual coaching with Privacy & data protection, both ways (applied).
- bss5-054: recruiting-partner row widened in P and B (applied). bss5-055, X11: new two-way row in B and M (applied).
- bss5-056, X5: B row to the Technical Team names Mentoring & skill growth; new T row (applied).
- tech5-064, X20: new rows in B and T (applied).
- pt5-065: new two-way rows in B and P (applied).
- pt5-059, bss5-041: new rows SRE to Tools-development sandboxes and SRE to Ontology engineering methods in P and T (applied; receiving subdomains are those of the capabilities in the Technical graph, for confirmation).
- pt5-063: P row Customer success & accounts to Pricing & subscriptions widened (applied).
- P-16: new rows Service usage & demand reporting to Enterprise risk in B and M (applied).
- tech5-045: K-26 row widened in M and T (applied). The C50 row (Business Support, Technical) was already two-way (nothing to do).
- tech5-042 part 2: new rows Employment & separation to Membership & hiring (Technical) in M and T (applied).
- R-01 member count: rows already exist in all four maps; nothing to add.
- X12: wording in the M row Business Support Team / Talent acquisition (applied). The contract and footnote parts are not mine.
- tech5-047, tech5-048: four new internal T rows (applied).
- tech5-049, 050, 051, 054, 055, 056: new rows in the T coupling table and edges in the T `domain-coupling.dot`, which now has Team Management and Business Support Team nodes (applied). tech5-056 point 3: Why of the Delivery Practices & Tooling row widened (applied). tech5-048 also gave a Team Management to Experimentation & Innovation customer-supplier row (applied).
- pt5-051: P coupling table and `domain-coupling.dot`: Customer Experience and Product Evolution two-way; Product Evolution and Go-to-Market partnership; pair 3 unchanged (applied).
- tech5-030 check: the three Why cells (Reliability and Standards; Portability to Component sourcing; Portability to CI/CD) read as plain sentences; no change needed.
- tech5-053, mgmt5-035, tech5-034, mgmt5-008, mgmt5-081, bss5-043, bss5-042: no new row (existing rows).

## Not applied

- tech5-047 coupling: the settled text names no pattern for Project management to CI/CD practices and to Portability methods, so only the subdomain rows are drawn (not applied: no pattern).
- tech5-054, tech5-055 mirrors in the Management and Business Support maps: those maps hold no domain-coupling rows; the subdomain rows for hires, risk, escalation, screening and advice already exist (not applied: carried by existing rows).
- pt5-050 (remove a graph edge): graph file, not mine.

## Open points

1. Cited "R-01" and "R-02" in the agents' wording (judgement on a hold; outside investigator) are not the R-01 and R-02 of this register's `BOARD-ANSWERS.md` (member count; payment run). Kept as the settled text has them; the citation needs checking. Same for "P-15" in the P-16 label.
2. mgmt5-015 says "one team-level row" and "any team"; drawn as one row per team in M and mirrors in P, B and T. The mirrors show as "not drawn" in the generator (subdomain unnamed), as the existing bss-064 rows do. Confirm the three teams.
3. bss5-047: "the existing legal-hold row gets the added wording" names no wording; I used the mgmt5-010 confirmation back and the new two-way row.
4. Neither the clean-up of the P/B/T "not drawn" notes nor the SVGs could be done here (no Graphviz).
