---
id: mgmt:review/open-register-2-confirm-round-1-bss-data-management-security
status: draft
owner: bss-data-management-security
---

# Round 1: bss-data-management-security (10 December 2026)

Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name `bss-data-management-security`: Q-003, Q-028, Q-067, Q-082, Q-085, Q-100, Q-101, Q-102, Q-109 and Q-110. Also Q-014, Q-047, Q-126 and Q-130, where they cover codes in this domain. I answered alone and did not read the other agents' round 1 files. Checked first: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Data Management & Security 1, 6, 7, 12, 14, 18; Legal 2 and 3), `../../CONFIRMATIONS.md` (point 5), `../../open-register/ROUND-2-OUTCOME.md` (bss-041), and the Business Support, Technical and Management context maps. Anything I invented is labelled **Proposal**. Nothing here is policy content: no figures, periods, limits or rule text.

Not in this round, but naming me: Q-069 (break-glass access) and Q-073 (device recovery and wipe) are B items that need my agreement. I will give it when they are put to me.

## Q-003: `mgmt.undecided.emergency-closure` in competency question `bss-emergency-01`

**Answer: replace it with the decided closure, and flag the question for a retest.** The code is retired, and the Management contract now states the closure as guarantee 9 of `mgmt:catalog/contract/emergency-declaration-and-coordination`: "An emergency is closed only in Enterprise risk; at closure its binding decisions stop binding and are marked for review afterwards". The operation is `record-emergency-closure`. That guarantee also answers half of the old gap. Proposed wording for the Gap line of `bss-emergency-01` (`ontologies/business-support/domain-models/competency-questions.md`, line 2746):

> Closure of a declared emergency is recorded only in Enterprise risk (`record-emergency-closure`; guarantee 9 of emergency-declaration-and-coordination), and at closure its binding decisions stop binding and are marked for review. The post-incident review rests on the incident's recovery, not on closure, so it may start before closure; no source says whether binding decisions taken after the review began are passed to it. Whether the review covers the Management Team's coordination is undecided (`bss.undecided.declared-emergency-corporate-review`).

The question's "Answered today" stays **partly** until the retest. The Business Support steward makes the edit; the mgmt-099 retest rule applies.

## Q-028: who tells Accounting & financial reporting what to preserve

**Answer, for this domain's half: Compliance tells them, on the row already drawn.** Records management & retention does not tell them directly. Under Confirmation 5, Compliance holds the hold notice in an outside fraud investigation. The cartographer has widened the Management row Compliance → Accounting & financial reporting to carry "which records to preserve under the legal hold (never the hold notice, which Compliance holds)" (`stage3-context-maps.md`, row "20 (with 5)"). Records management & retention sends the notice to suspend disposal to Compliance on the drawn Records management & retention → Compliance row, and that is where its part ends.

Data Management & Security 14 still applies: each disposal in Accounting & financial reporting checks for holds again when it takes effect. That check is a query from the disposing capability to `check-legal-hold` in `bss:capability/legal-hold-handling`. It returns only that a hold applies, never the matter, so guarantee 14 holds. I withdraw my open point from the confirm-apply notes; no Business Support row is needed. The other half, which Accounting & financial reporting capability receives "what to preserve", belongs to `mgmt-finance-investor-relations`, with `mgmt-risk-compliance` agreeing.

## Q-100: vendor check after the settlement of `vendor-check-holder`

**Answer: option (a), with one read-only addition (Proposal).** It builds on Legal 3 ("Security policy & risk assesses a vendor ... and signs off the result (not the purchase)"), bss-041 (the check is held in `bss:capability/vendor-security-requirements`, and Security policy & risk is the sender to the asking party) and Data Management & Security 12.

- Remove `propose-vendor-check-result`, `approve-vendor-check-result` and `decline-vendor-check-result` from `vendor-security-requirements-guidance.yaml`, along with the specification scenario where the Vendor security liaison approves there. A vendor's result is assessed, signed off or not accepted in one place only: `propose-vendor-assessment-result` and `approve-vendor-assessment-result` in `vendor-security-requirements.yaml` (decline: `bss.declined.vendor-assessment-result-not-accepted`). Two approvals of one result would turn a service into a gate, and the decision does not provide for it.
- Vendor security requirements guidance keeps `read-applicable-vendor-security-requirements`, the explanation and the vendor security checklist. It also keeps `read-vendor-check-result`, as a query that reads the signed-off result so Vendor management advice can explain it to the team. That is the read-only addition. It never changes the result.
- Event `bss:event/vendor-security-requirements-guidance/vendor-check-result` moves to `bss:event/vendor-security-requirements/vendor-assessment-result-signed-off` (draft name), emitted by `approve-vendor-assessment-result`. Its consumers are the asking party and Contract support, which receives the recommended terms (Data Management & Security 12).
- Rows: bss-041 already draws Security policy & risk → Recruiting partner sourcing (Business Support map, line 111) and Security policy & risk → Procurement (line 389). A Product Team needs the same shape. One two-way row, **Product Team Purchasing & outside services ↔ Security policy & risk**: "request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase". This replaces the `from: open` inputs of `propose-vendor-assessment-result`. Needs agreement from `pt-finance`, with the cartographer drawing it.

What would change my mind: if `bss-procurement-advisory` shows that teams must have one front door for every vendor matter. In that case I can live with (b), provided Vendor security requirements guidance carries no approval and no decline, only a `hand-over-` of the request and evidence and a read of the result. Needs agreement from `bss-procurement-advisory`.

## Q-067: Business Support edges for the vendor-check move

**Answer (Proposal; it follows my Q-100 answer and changes if (b) is chosen).** Graph: `ontologies/business-support/knowledge-graph/graph.yaml`.

1. Journeys where the check stage uses only the guidance get `uses` `bss:capability/vendor-security-requirements` at the same stage: `bss:journey/recruiting-partner-engagement` stage 3, `bss:journey/recruiting-partner-sourcing-advice` stage 3, and `bss:journey/external-programme-adoption` stage 2 (the "Contract with the provider" stage, which lists the Vendor security liaison). `bss:journey/external-training-programme-adoption` stage 3, `bss:journey/vendor-selection-advice` stage 3 and `bss:journey/vendor-security-check` stage 1 already use both. Whether the guidance stays at those stages, as explanation and checklist, is `bss-procurement-advisory`'s call.
2. Replace `bss:capability/vendor-security-requirements-guidance` `precedes` `bss:capability/vendor-selection-guidance` with `bss:capability/vendor-security-requirements` `precedes` `bss:capability/vendor-selection-guidance`. Basis: Data Management & Security 12, the checks come before the team's choice. The old note ("whether the check must come before the choice is open") is out of date.
3. Re-point `bss:capability/vendor-security-requirements-guidance` `precedes` `pt:capability/team-vendor-management` to come from `bss:capability/vendor-security-requirements`, keeping `precedes` (Data Management & Security 12, Legal 3: the result is signed off, the purchase is not). Needs agreement from `pt-finance`.
4. Re-point `bss:capability/data-protection-impact-checks` `parallel_with` `bss:capability/vendor-security-requirements-guidance` to `bss:capability/vendor-security-requirements`. The security check and the privacy check run side by side (bss-041's two-link shape). Update the note on `data-protection-impact-checks` `precedes` `vendor-selection-guidance` to cite Data Management & Security 12, instead of "no source makes the check a condition of choosing".
5. Leave the stage-order edges from `sourcing-options-advice` and `recruiting-partner-search` to the guidance as they are, while the guidance stays at the stage.

## Q-082: two rows to be agreed

**Answer: agree to both, as worded in the Business Support context map.**

- Records management & retention → Intellectual property support (line 137), "Notice to suspend disposal and the hold check at disposal, for the licence clearance record and the IP record": agreed. It is Data Management & Security 14 (legal hold handling notifies every holder, and each disposal checks again). Intellectual property support goes on the Business Support Team's one list of holders, the same shape as the other teams' rows. Remove "to be confirmed by `bss-data-management-security`" from the row. Needs `bss-legal` to accept being a holder.
- Automation & agent tooling → Security operations & incident response (line 313), "A security-relevant finding about recommended agent tooling, once, ... for vulnerability tracking": agreed. It is Experimentation & Innovation 5 and matches Data Management & Security 6 (one notice, sent from Vulnerability tracking to the owning team). The receiving capability is `bss:capability/vulnerability-tracking`. Remove "to be confirmed by `bss-data-management-security`". The mirror row in the Technical map needs `tech-ai-agent-engineering`.

## Q-085: row Reliability & observability practices → Security operations & incident response

**Answer: draw no run-time row. Draw one finding row instead (Proposal).** Data Management & Security 1 decides that AI agent activity reaches Security monitoring from the holder: the Technical Team's trail tooling records the trail, and the holder's own observability forwards security events. Those events travel on the rows already drawn from the Product Teams' SRE and from Workplace technology & support. The Technical Team runs nothing in production, and the existing row (Business Support map line 310; Technical map line 245) already says "no run-time forwarding by Technical tooling". So a row carrying events from Reliability & observability practices would contradict both.

Proposal: one row, parallel to the Automation & agent tooling row in Q-082, **Reliability & observability practices → Security operations & incident response**: "a security-relevant finding about recommended observability or monitoring tooling, once, for vulnerability tracking (Experimentation & Innovation 5)". It rests on Experimentation & Innovation 5, which covers findings "from Technical Team tooling" in general. Needs agreement from `tech-delivery-practices-tooling`, with the cartographer drawing it in both maps.

## Q-101: does Data Management & Security 12 put the provider check before the trainer's judgment of fit?

**Answer: yes, read as follows.** Data Management & Security 12 puts the security and privacy checks "before the team's choice". People Enablement 9 makes the people-practice trainer's judgment of fit "the decision to adopt or not to adopt", so in `bss:journey/external-training-programme-adoption` that judgment is the choice. Two consequences:

- A comparison at stage 2 may narrow the providers to check. A judgment of fit that adopts a provider comes only after the provider's check result is signed off in Security policy & risk (stage 3), and before contracting (stage 4). A judgment *not* to adopt needs no check.
- Adaptation (stage 5) follows contracting, which follows the check. Read this way, the question `bss.undecided.vendor-check-required` asks has an answer. Retiring it is `bss-people-enablement`'s call.

A training provider is a vendor, so the check applies (Legal 2). Which requirements apply is set by the data classification (Data Management & Security 12); that is policy content and not stated here. The stage order and the edits to `external-training-programme-sourcing` belong to `bss-people-enablement`.

## Q-102: privacy check before an anonymised pattern is shared inside Business Support

**Answer: no separate per-pattern privacy check inside Business Support (Proposal). Do not split the code.** Inside Business Support the safeguards are the coach's judgment that the pattern identifies no person or engagement (guarantee 3 of `anonymised-pattern-sharing`) and the one Business Support rule on what a pattern may hold (guarantee 6; not yet written, policy content). A privacy check by Privacy & data protection stays required where a pattern leaves Business Support for the Management Team's Organizational well-being (guarantee 7; Human Resources 17).

Effect on the code: `anonymised-pattern-sharing` (entry, contract, tool design) drops `bss.undecided.privacy-check-required`, and its open question 3 keeps only "which capability holds the check before Organizational well-being". The code stays in `data-protection-impact-checks`, with its meaning narrowed in `errors.md` to that contract's own question: whether a planned feature or process may go ahead without a check. Needs agreement from `bss-coaching-advice`.

What would change my mind: if a pattern can reach a Business Support capability that decides about a person. Examples are Membership & hiring, the TMLU capabilities of Team Management, or Candidate screening support. In that case I would want the same check as for Organizational well-being, and the code would split.

## Q-109: `notify-breach-decision-to-team` has no error

**Answer: no code is needed (`errors: []` stays).** The operation is an event and fires only when the recorded decision names customers of a product to be told (guarantee 9 of `breach-notification`). A decision that names none sends nothing, so nothing is refused. A missing decision is already caught earlier (`bss.not-ready.notification-decision-not-recorded` on `propose-breach-notices`). Who tells individuals under a business customer's contract stays open (evidence; `bss.undecided.notifying-party-under-contract`).

## Q-110: do usage reports hold personal data?

**Answer: confirmed, with two conditions.** A usage record and a usage report hold no personal data when they keep only the team and the service and name no individual (Team Management other 17).

1. The requester's name, and the request "as the team worded it" (the input of `service-usage-recording`), are never copied into the usage record or the report. Free text can name people.
2. For services whose use can, by itself, point to one person in a small team (individual coaching, conflict coaching, candidate screening), a count per team may identify someone. How such counts are shown follows Business Support's data classification (Data Management & Security 18). That rule is policy content and stays open (P); I give no threshold.

With these, `bss-service-management` can remove "subject to confirmation by Data Management & Security" from `service-usage-recording` (output and guarantee 8), `team-usage-reporting` (guarantee 8, open question 5) and the cross-domain contract `service-usage-demand-reporting-to-team-budget-pl-usage-reports` (line 98). Needs agreement from `bss-service-management`.

## Q-014, Q-047, Q-126, Q-130 (codes in this domain)

- **Q-014, Q-047, Q-130:** **Stand aside.** None of the codes listed is a Data Management & Security code.
- **Q-126:** `tech.undecided.agent-activity-route-to-security-monitoring` is a Technical code, but Business Support decides the route it waits on (`tech-delivery-practices-tooling` note, line 50). My side: Data Management & Security 1 already answers it, as set out under Q-085. Agent activity reaches Security monitoring through the holder's observability, on the drawn Product Team SRE and Workplace technology & support rows, and no Technical row carries it. Whether the code then retires from `agent-action-observability` is for `tech-delivery-practices-tooling` and `tech-ai-agent-engineering`. My doubtful codes (confirm-apply notes, "Doubtful codes kept open") are not in Q-126 and stay open.

## Cross-team points raised

- Q-100 and Q-067 need a new row between Product Team Purchasing & outside services and Security policy & risk (`pt-finance`, cartographer).
- Q-085 needs a Technical-side mirror row (`tech-delivery-practices-tooling`).
- No conflict with a related agent's recorded position was found. Positions taken in other agents' round 1 files were not read.
