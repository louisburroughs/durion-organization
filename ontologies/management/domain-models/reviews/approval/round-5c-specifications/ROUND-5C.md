# Approval round 5c: specifications (ledger)

The method is in [`BRIEF.md`](BRIEF.md): approval covers only the scenarios whose outcome rests on a recorded decision, an accepted policy or invariant, or the accepted entry's text; every other scenario stays in its file, tagged `@proposed`.

## Step 1a: the owners' review

The agent of each specification's home domain reviewed every specification of its own: 29 domain agents, 699 specifications, 5,447 scenarios ([`findings/`](findings/), [`lists/`](lists/)). The six slots were reviewed with the Management Team Management batch. The findings, 1,264 rows:

| Kind | Rows | What it is |
|---|---|---|
| 1, proposed | 546 | A scenario whose outcome rests only on the mode, an open question, a line the entry marks *Proposed*, or nothing in the record. Most are an approval step that exists only because of the candidate mode. |
| 2, contradiction | 109 | A scenario that goes against a recorded decision or the accepted entry, with the fix. |
| 3, header | 384 | A `capability`, `rules` or `sources` line, or a "Not covered" note, out of date: most often a point a later decision has settled, or "roles are candidates" after round 4a. |
| 4, wording | 225 | A subdomain that acts, mostly; no person, vendor or technology was found. |

Where a fix was not plain from the record, the agent wrote "open" and gave no text; those points stay open.

## Step 1b: team consent

All 29 domain agents answered, and the consistency reviewer checked the findings: every specification id resolves, 771 of 775 scenario names checked match their file (the other four cite a comment, a fragment or a paraphrase), all 369 cited decision codes exist in the record, and no proposed text names a person, a vendor or a technology or states one country's law as universal.

Four objections were raised in round 1. Each was settled in round 2:

- **Common vacancy definition** (Business Support Team Management against Management Team Management): the role-description approval is not mode only. Business Support's Team Management 4 and the Product Team's Management 1 (pt-124) say the team's consensus agrees the role description. Accepted: the first scenario is decided as "approved by the team's consensus"; in the second only the step that asks for the vacancy to be opened stays proposed. The Technical Team's record is silent, and the Management Team's covers only a C-level successor's role description (W-30); see B4.
- **Security incident escalation** (Risk & Compliance against Data Management & Security): under a declared emergency the binding decisions are the Management Team's, not Enterprise risk's (the cross-team emergencies policy, points 1 and 2; Risk & Compliance 1, mgmt-087). Accepted: "Then it runs under the coordination of Enterprise risk, and the binding decisions are the Management Team's".
- **Delegated limits publication** (Strategy & Governance against Service Management): the scenario that publishes a limit as it was set rests on Strategy & Governance 5. Accepted: decided, with that source added.
- **Transfer candidate availability** (Strategy & Governance against Talent Development): Talent Development held, on R-54 (tech3-077, The Board's choice: the CTO is accountable for asking for and reading the view, with the Portfolio steward contributing). Strategy & Governance withdrew its objection on that evidence: "Then the Chief technology officer, with the Portfolio steward, is shown the same view".

Two agents changed a row of their own on new evidence: Product Team Management (an unresolved matter goes to the Management Team, sent by the Consensus facilitator at any member's request; R-40, E-3) and Technical Team Management (a cross-team change "declared mandatory by the Management Team", after conflict 13). One wording the reviewer found three ways was settled by Risk & Compliance with Finance & Investor Relations' consent: "And the Compliance officer instructs an outside investigator" (the accepted controller fraud outside investigation entry; mgmt-065). **No objection is left.**

Points the teams could not settle, or that change an accepted entry, go to The Board:

- **B1, do the CEO's or the CTO's answers bind the Management Team?** The accepted round 2 text for Consensus decisions & escalation says "Either answer binds", except on choosing a candidate. Team Management 2 (7 December 2026), mgmt-085 and the accepted own-deadlock-handling entry say it depends on the subject: it binds on strategy and product direction (the CEO) and on technical matters (the CTO); it is direction only on people and hiring, finance and sales, and on a matter that fits no subject or two; it binds on opening a vacancy (L-29a); a reserved matter needs both; and in an emergency that cannot wait the CEO or the CTO decides by its domain (Risk & Compliance 1). Strategy & Governance, Team Management, Human Resources, Finance & Investor Relations, Risk & Compliance and Shared Operations all read the record as conflicting and none gives way; Team Management, Strategy & Governance and Shared Operations would correct the subdomain text, not the scenarios.
- **B2, retire the own-deadlock-handling scenario** where a CEO or CTO who is party to an escalated matter steps aside: mgmt5-022 and K-03 send a team's escalated matter to the board of directors, with no CEO or CTO step. Team Management, Strategy & Governance, Human Resources and Shared Operations would retire it (and guarantee 12 of its contract with it); Finance & Investor Relations only if mgmt5-022 does not also cover the Management Team's own matters, otherwise tag it `@proposed`. A personal stake in the Management Team's own matter falls under decision conflict handling.
- **B3, correct nine accepted round 5b entries** to version 1.0.1 to carry decisions already recorded: privacy request handling (Data Management & Security 7), security incident response (A5, pt3-047), common consensus decision making and common member selection (Team Management 10), team process improvement (Team Management 4), own deadlock handling (mgmt5-022 only; the subject wording waits on B1), vendor sourcing and selection (L4; Human Resources 4 and 18), company benchmarking and internal capability assessment (mgmt-088). Each owner consents.
- **B4, who approves a role description in the Technical and Management Teams?** Business Support and the Product Team record the team's consensus; the Technical Team's record is silent; the Management Team's covers only a C-level successor (W-30: it goes to the board of directors with the team's proposal). The slot's scenario is written once for all four teams.
- **B5, the reading of "decided"** in [`BRIEF.md`](BRIEF.md) (a recorded decision, an accepted policy or invariant, or the accepted entry's text other than "How it is done" and its open questions).

Parked as an open question, with no fix: for a C-level executive who also works in Governance, whether a complaint goes to complaint intake or to the board of directors (Human Resources, on Coaching & Advice's row).

## Step 2: Governance

All six Management agents **agree** for Governance: accepting the 699 specifications as Steps 1a and 1b leave them breaks no recorded decision. Approval covers only the decided scenarios; the 546 others stay, tagged `@proposed`; the contradiction fixes are applied first. Their views on the points for The Board:

- **B1:** all six lean to **A**, correcting the subdomain text of Consensus decisions & escalation to the subject rule (Team Management 2, mgmt-085, L-29a, Risk & Compliance 1, the accepted own-deadlock-handling entry), not the scenarios. Strategy & Governance notes the round 2 text was approved as wording only; Risk & Compliance asks that the emergency case stay its own binding case; Team Management notes the generated agents carry the text and must be regenerated.
- **B2:** all six would retire the scenario and guarantee 12 of its contract. Finance & Investor Relations' condition is met: the domain map gives the CEO or CTO step only to the Management Team's own matters (mgmt5-022).
- **B3:** all six consent to the nine corrections to version 1.0.1 (own deadlock handling takes only mgmt5-022 now).
- **B4:** none finds a rule for the Technical or Management Teams' role descriptions (Human Resources: Talent acquisition publishes roles and base pay, not role descriptions). Team Management leans to the team's consensus (principle 10) but calls it no decision. All would keep that branch `@proposed` until The Board answers.
- **B5:** all six confirm the reading.

## Step 3: The Board

The Board confirmed the round on 15 December 2026:

- **Specifications:** confirmed as the teams and Governance left them, with the reading of "decided" in the brief (B5). Approval covers the decided scenarios; the others stay as proposals, tagged `@proposed`.
- **B1:** the CEO's or the CTO's answer depends on the subject. The subdomain text of Consensus decisions & escalation is corrected to the subject rule: it binds on strategy and product direction (the CEO) and on technical matters (the CTO), and on opening a vacancy (L-29a); it is direction only on people and hiring, finance and sales, and on a matter that fits no subject or two; a reserved matter needs both; in an emergency that cannot wait, the CEO or the CTO decides by its domain, for its duration, and the decisions are reviewed afterwards (Risk & Compliance 1).
- **B2:** the own-deadlock-handling scenario where a CEO or CTO who is party to an escalated matter steps aside is retired, with guarantee 12 of its contract.
- **B3:** the nine accepted entries are corrected to version 1.0.1.
- **B4:** in the Technical and Management Teams too, the team's consensus approves a role description; for a C-level successor it goes to the board of directors with the team's proposal (W-30). The slot's scenario is decided for all four teams.

## Step 4: Apply

Each of the 29 home domains' agents applied its own findings file: the contradiction, header and wording rows, the outcomes of Step 1b and the shared outside-investigator line, and The Board's answers. It tagged each scenario a decision does not settle `@proposed`. A usage limit stopped 23 of the agents part-way; each resumed after checking its earlier edits, and none reports a change applied twice. A script then set every header to `# status: accepted`, `# version: 1.0.0`, the capability entry's steward and the `# decision` line, and added the `# proposed:` count where a specification has tagged scenarios. It checked that every file keeps its `Feature:` line and that every tag sits directly above a `Scenario:` line: 699 specifications, 544 tags, no problem. The six slots' stewards were taken from their entries. Comments that still called the roles candidates now say they were accepted in round 4a.

- **Scenarios:** 5,431 (5,447 at review: the agents merged or retired some and added others, among them four complaint-route scenarios in Coaching & Advice and the C-level successor's role description from B4). 4,887 are decided, and 544, in 384 specifications, are tagged `@proposed` (Management 139, Business Support 105, Technical 166, Product Team 134).
- **B1:** the Consensus decisions & escalation subdomain text in the Management domain map now gives the subject rule; the domain agents were regenerated. Risk & Compliance cited it in the emergency specification, Strategy & Governance in *New venture authorization*, and Team Management in own deadlock handling, whose scenarios already followed it.
- **B2:** the step-aside scenario of own deadlock handling is replaced by a "Retired" comment, and guarantee 12 of its contract is marked retired, with no renumbering; its references in the error row `deadlock-decider-party-to-matter` and open questions 5 and 6 were removed.
- **B3:** the nine entries are at version 1.0.1, and their `decision` field adds "corrected in approval round 5c (B3)". Data Management & Security also narrowed one point still open in *Security incident response* to "how evidence preservation links to a legal hold", because A5 settles that the evidence is kept.
- **B4:** common vacancy definition says the team's consensus approves the role description and has a new scenario: a C-level successor's role description goes to the board of directors with the team's proposal. B4 settles the approval, so that specification's scenarios are not tagged.

### Later work

These are not approved and stay open:

- For a C-level executive who also works in Governance, whether a complaint goes to intake or to the board of directors (parked in Step 3).
- In common vacancy definition, which role asks for the vacancy to be opened (Step 1b, O1); B4 settled only who approves the role description.
- *Escalated deadlock resolution* still has a scenario in which a CEO or CTO who is party to an escalated matter steps aside. B2 retired only the own-deadlock-handling scenario; Strategy & Governance flagged it after the apply. It was not changed, and goes to the Management agents.
- Points the agents left open in their own specifications: in Financial Advisory, the pricing advice background, the Q-091 profit-participation scenario and the cost allocation feature text; in Legal, the signature routing background, four coverage gaps and the rows where a subdomain acts; in Technical Team Management, the emergency closure scenario; in Shared Operations, the outplacement fix in vendor sourcing; in Product Ontology, how a reworked model is traced in scope change modeling; in Knowledge Engineering, whether the rule correction method gets a notice scenario.
- In Product Team Management, team risk reporting's quarterly cycle and what happens between quarters are decided but not yet specified.
- The role descriptions of the Technical and Management Teams have no recorded rule other than B4; how a role description is drafted stays open.
