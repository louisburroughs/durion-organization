---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/round-1/bss-legal
status: draft
owner: bss-legal (open points, round 1; a proposal until The Board confirms)
---

# Open points, round 1: Legal (Business Support), P2 and P5

## P2 (from conflict 12): does supplier risk cover a Product Team's own vendors, and where is it produced?

**Answer.** Legal's check is the same for every vendor contract that reaches Signature routing: it confirms the results the recorded rules require are on record, and does not judge them. Which vendors need a supplier risk result, and who produces it, is for Procurement and Enterprise risk to settle, and I stand aside on both.

**Basis**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/round-1-collated.md`, Conflict 12 (candidate wording; Legal's position that scope and producer belong to `mgmt-risk-compliance` and `bss-procurement-advisory`).
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/round-2/bss-legal.md`: I consented and can live with own purchases only, or team vendors too.
- `ontologies/business-support/domain-models/decisions-steward-survey.md` line 198 (Legal does not judge it; Enterprise risk does not assess individual vendors).
- `ontologies/management/domain-models/context-map.md` line 102: Enterprise risk and Procurement exchange "accepted supplier risk assessment and a team vendor's risk back", decided 7 December 2026 (Shared Operations 5 and 8). This suggests team vendors were already contemplated on the Procurement side; it does not say who produces the result.

**Proposal.** Inside Legal only: Signature routing's required-results list is conditional on the vendor contract's route. Where the recorded rules require a supplier risk result for that route (corporation purchase, shared vendor, or a team vendor), routing checks it is on record. Where they do not, it is not a required result and routing neither asks for it nor blocks on it. Legal then needs no rule of its own on team vendors. A Product Team's own vendor contract signed within its delegated limit would still go through the same check on the results that apply to it. Legal adds no supplier risk test of its own.

**What I could not accept**
- Legal producing, scoring or accepting a supplier risk result, or Signature routing acting as an approval of the vendor.
- Signing a vendor contract that the recorded rules say needs a supplier risk result while none is on record (so I would not accept a reading under which team vendors are covered but the check is skipped).
- Any wording that makes team vendors subject to a gate that Business Support or Legal applies to a Product Team (Product Teams are customers; the constraint must rest on a recorded obligation or an approved standard).

**Changes in my domain if adopted**
- `bss:capability/signature-routing` specification and contract: Legal 2's list of required results names "the supplier risk result, where the rules for that vendor route require one"; open question 10 stays closed.
- Legal and Product Team context-map rows for contract signature: note that the team-vendor case follows whatever Procurement and Enterprise risk record. No new link.
- No change if the others settle on the corporation's own purchases only: the list then simply never requires it for team vendors.

## P5 (from conflict 26): which subdomain of Finance & Investor Relations instructs financing counsel?

**Answer.** Legal does not mind which subdomain it is. My requirement is that one named subdomain instructs per engagement, recorded by matter (Capital planning for a capital raise, New investor relations or Existing investor relations where the matter concerns investors), and that a Business Support role still approves fit to Durion's terms only.

**Basis**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/round-1-collated.md`, Conflict 26 (candidate wording: Corporate purchasing engages, Finance & Investor Relations instructs, subdomain open; RC 14 unchanged).
- `ontologies/business-support/domain-models/decisions-steward-survey.md` lines 97 and 137: outside counsel gives the legal answer, a Business Support role instructs and approves fit to Durion's terms only, one counsel relationship (needs agreement from `mgmt-risk-compliance`).
- Which F&IR subdomain holds financing is in Finance & Investor Relations' own domain map, which I did not restate.

**Proposal.** Inside Legal only. For an engagement Legal supports (contract drafting for financing documents, or an IP or regulatory question inside it), Legal's Contract support or Regulatory & compliance advisory gives advice to the instructing subdomain, and does not instruct the financing counsel or take over the engagement. The instructing subdomain is the one whose matter it is: that choice belongs to `mgmt-finance-investor-relations`, and by-the-matter is acceptable to me. Counsel's work on an offering filing or regulator inquiry stays with Compliance's lead (RC 14 unchanged). This needs agreement from `mgmt-finance-investor-relations`, `mgmt-shared-operations` and `mgmt-risk-compliance`.

**What I could not accept**
- Legal being the instructing party for financing counsel (it would blur Legal's advice role with the Management Team's own corporate activity; Legal's external contracts are signed by the Management Team).
- Two parallel counsel relationships, one through Legal and one through Finance (the "one counsel relationship" decision).
- Routing financing counsel through Disputes & claims before there is a dispute or inquiry.

**Changes in my domain if adopted**
- Legal context-map row to Finance & Investor Relations: advice to the instructing subdomain on financing documents, by the matter, and no instruction of counsel by Legal.
- No change to the capability graph or specifications unless the decision names an exact Legal capability.

## Cross-team conflicts
- P2: `.claude/agents/mgmt-risk-compliance.md` and `.claude/agents/bss-procurement-advisory.md` hold the scope and producer question. The Enterprise risk context-map row (line 102, Management map) already mentions "a team vendor's risk back", while the survey decision says Enterprise risk does not assess individual vendors. These may read differently on who produces a team vendor's result. What its answer would change: a specification's outcome (the signature-routing required-results list). Not a journey stage or a capability owner unless the producer is decided to be a different subdomain.
- P5: none beyond the open choice of subdomain, which changes no journey stage in Legal; the capital-raise journey's `contract-counsel` use (F&IR) is for that agent.
