---
id: bss:catalog/capability/recruiting-partner-search
status: accepted
steward: bss:role/recruiting-partner-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/recruiting-partner-search]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model, bss:rag/research-note-selection-and-applicant-records, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 11), ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)]
---

# Recruiting partner search

Finds outside recruiting partners and agencies that fit a team's hiring need, so the team can choose one.

## Where it sits

Recruiting partner sourcing, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/recruiting-partner-liaison`.
- Contributing: none recorded on the capability. In `bss:journey/recruiting-partner-engagement` the search stage also lists `bss:role/sourcing-advisor`.
- On the team's side, in `pt:journey/member-hiring` stage 4: `pt:role/membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI researches and ranks partners against the team's need; a role approves each recommendation because Durion's name stands behind it."

## Starts when

A team asks for help finding an outside recruiting partner for a hiring need.

## Ends when

The team has been shown the partners that fit its need, with the sourcing advice, in one hand-back (decided 7 December 2026, steward survey People Enablement 11). Choosing one is the team's; engaging the chosen partner is `bss:capability/recruiting-partner-engagement-support`.

## Exceptions

- No partner fits the need. Business Support says so and helps the team look for another way to fill the need; it does not simply say no (domain map, Purpose).
- The partner requirements go to Sourcing & purchasing advice: "Recruiting partners are sourced with the same advice as any other service" (context map, section 1). The advice comes back to Recruiting partner sourcing and reaches the team in the same hand-back as the fitting partners, not separately. A vendor the Management Team's Procurement already holds is listed among them; the team may choose it but need not (People Enablement 11).
- The privacy impact check and the vendor security check are conditions of engaging a partner who will handle personal data (People Enablement 10; [recruiting partner engagement support](recruiting-partner-engagement-support.md)), and they come before the team's choice: the data classification sets which vendor security requirements apply, and the team chooses such a partner only once the check results are known (decided 7 December 2026, steward survey Data Management & Security 12). The search itself does not wait for them and makes neither check; both sit in Data Management & Security. The results go back to the team in the same hand-back as the fitting partners, as passed, not passed or not yet done, with no assessment detail (third open register, bss3-025).
- Recruiting partners & agencies are an external party; they connect through an anti-corruption layer (context map, section 3 and the design rules).

## Rules it depends on

No rule entry of People Enablement's own. This capability depends on rules that belong elsewhere and are not yet written as catalog entries (see Open questions):

- "Recruiting partners are sourced like any other vendor" (context map, People Enablement → Procurement Advisory, customer–supplier): Procurement Advisory domain.
- The team chooses and buys within its limits; the limits are set by the Management Team and published in the service catalog (domain map, Decisions from review).

## Used by

- `pt:journey/member-hiring`, stage 4, "Sourcing of candidates and application intake"
- `bss:journey/recruiting-partner-engagement`, stage 2
- `bss:journey/recruiting-partner-performance-cycle`, stage 4
- `bss:journey/new-team-hiring-readiness`, stage 4
- `bss:journey/recruiting-partner-sourcing-advice`, stage 1
- `bss:journey/member-hiring`, stage 4
- `mgmt:journey/mgmt-member-hiring`, stage 4
- `tech:journey/member-hiring`, stage 4

## Specification

[`../specifications/recruiting-partner-search.feature`](../specifications/recruiting-partner-search.feature)

## Contract

[`../contracts/recruiting-partner-search.md`](../contracts/recruiting-partner-search.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. What makes a partner "fit" a need is not defined in any source (specialism, geography, fee model, candidate-data handling).
2. The outside-buying limit a partner's fee must fit: no separate Business Support limit; the Management Team's outside-buying limit applies, and above it the above-limit route (third open register, P-05). P-31 gives that limit as one purchase up to 10% of the team's approved yearly budget, with an upper dollar cap the Management Team sets at the first operating budget (K-18); the cap has no value yet.
3. *Decided 7 December 2026 (People Enablement 10):* the vendor security and privacy checks are conditions of engaging a partner who handles personal data. They belong to Data Management & Security (which security capability holds the check is for `bss-data-management-security`) and are carried here as conditions of engagement, not of the search. *Decided 7 December 2026 (Data Management & Security 12):* they also come before the team's choice. *Decided 10 December 2026 (third open register, bss3-024 and bss3-025):* the vendor check result reaches Recruiting partner sourcing as `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, and the results reach the team in the same hand-back as the fitting partners; the row "Recruiting partner sourcing to Membership & hiring" is drawn on both maps. *Decided 11 December 2026 (fourth open register, bss4-054, bss4-055 A, bss4-014 and pt4-041):* the privacy impact check result reaches Recruiting partner sourcing as `bss:event/data-protection-impact-checks/privacy-check-result-approved` (for a sole trader, the firm's trading name only); both results are read citing their owners' contracts; the hand-back to the team is the cross-domain contract `bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners`, read by the Product Team's `read-fitting-recruiting-partners`.
4. Whether a partner must hold a licence or registration to place candidates depends on outside law not in the RAG; see the missing-evidence list.
5. Need a catalog entry in the Procurement Advisory domain for "recruiting partners are sourced like any other vendor"; needs agreement from `bss-procurement-advisory`.
