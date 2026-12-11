---
id: mgmt:review/open-register-4-apply/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Fourth open register, apply step 1: bss-procurement-advisory

Items carried: bss4-040 (T, consent), pt4-052 (T, consent; apply note), P-15 (bss4-069), P-16 (bss4-070, C13), and the W rows bss4-020, bss4-022 and bss4-026. bss4-006 is an S row ("nothing to carry here") and needed no change. C22 closed in round 2 with no file change on this side. Nothing was committed. The checks were not run from this agent (no shell); the steward runs them in step 2.

## Changed

All in `ontologies/business-support/`, all still `status: draft`.

**Renewal and exit advice** (bss4-040, bss4-022)
- `knowledge-catalog/contracts/renewal-and-exit-advice.md`: guarantee 7 gains "where the notice date the team states is already fewer than 30 days away, the first warning goes at once; where it is 7 days away or less, a single warning goes at once" (bss4-040). The error row citing `bss.undecided.vendor-check-required` is removed, with a "no longer an error here" note: no security re-check is a precondition of the advice or the renewal; P-13 (third register) governs when one is done, in Security policy & risk (bss4-022). Open questions 5 and 11 are marked settled, and question 13 is reworded. Sources gain FINAL-SET (bss4-040) and README (bss4-022).
- `knowledge-catalog/capabilities/renewal-and-exit-advice.md`: the not-ready exception states the bss4-040 rule. There is a new settled exception, "A security re-check of the vendor", and the matching "not settled" bullet is removed. Open questions 5 and 12 are marked settled. Sources are updated.
- `knowledge-catalog/specifications/renewal-and-exit-advice.feature`: new scenario "A notice date stated fewer than 30 days ahead is warned at once". The header is updated: the bss4-040 and bss4-022 sources are added, and the "no scenario" lines on the first warning and the re-check are dropped.
- `tools/operations/renewal-and-exit-advice.yaml`: `bss.undecided.vendor-check-required` is removed from `propose-renewal-and-exit-advice`. The `when_to_use`, input note and `open_note` of `issue-advice-not-ready-warning` state the bss4-040 rule. The security-standing input note, the propose `open_note` and the re-check open question say no re-check comes first.

**Budget and limit guidance** (bss4-020, pt4-052)
- `knowledge-catalog/contracts/budget-and-limit-guidance.md`: new guarantee 10. When the planned buying is above a published limit, the guidance says so and points the team to `mgmt:capability/above-limit-purchase-decision`, where the CEO decides that one case and the Corporate secretary records it and returns it to the team (D-07, R-31). The guidance sends nothing, decides nothing and waives no limit. There is a new output row, "Above a limit, with the route". The error row `bss.undecided.purchase-above-outside-buying-limit` is removed, with a note. Open question 2 is marked settled. The request input names the team's `request-budget-and-limit-guidance` (pt4-052).
- `knowledge-catalog/capabilities/budget-and-limit-guidance.md`: the above-limit exception states the route, and open question 4 is marked settled. Sources are updated.
- `knowledge-catalog/specifications/budget-and-limit-guidance.feature`: new scenario "Planned buying above a limit is pointed to the above-limit route". The header is updated.
- `tools/operations/budget-and-limit-guidance.yaml`:
  - A new `consumes` entry for `pt:event/product-purchasing/budget-and-limit-guidance-request` on `bss:operation/budget-and-limit-guidance/check-fit-within-budget-and-limits` (counterpart `pt:subdomain/purchasing-outside-services`, cross-domain contract `sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`).
  - The open question "No operation for the team to make the request" is replaced (pt4-052).
  - `bss.undecided.purchase-above-outside-buying-limit` is removed from `propose-budget-and-limit-guidance`.
  - Guarantee 10 is added to propose and approve.
  - A new approve output, "Above a limit, with the route".
  - The above-limit open question is reworded.
- `knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`: open question 1 is settled (the row becomes two-way; the team's request operation and event are named). The "request" Required row names the operation and event. The "team's budget" Required row follows bss3-034 (only what the team shares). The Exposed row gains the above-limit pointer. The error row `bss.undecided.purchase-above-outside-buying-limit` is removed. Sources are updated.

**Quote comparison** (P-15, bss4-069)
- `knowledge-catalog/contracts/quote-comparison.md`: new guarantee 10, The Board's answer (option A of `CHOICES.md`). The comparison is one fixed table, one column per quote and one row per element, and the Procurement guidance curator publishes it as the template. The rows set out:
  - one-off and recurring costs apart, with the total;
  - currency never converted unless the team asks;
  - fit as one sub-row per requirement (met, partly met or not met);
  - taxes, fees and assumptions as each quote states them, or "not stated";
  - "gap" for a missing element.

  The table ranks nothing and recommends no supplier. The agent's flag "internal practice; not checked against outside evidence" is kept. The template input row and open question 1 are updated, and a "Rules enforced" line names P-08 and P-15.
- `knowledge-catalog/capabilities/quote-comparison.md`: new settled exception, "How the comparison is laid out". The no-template exception says the comparison still follows the fixed table. Open question 1 is updated (the layout is settled; the template is not yet written).
- `knowledge-catalog/specifications/quote-comparison.feature`: new scenario "The comparison is one fixed table that ranks nothing".
- `tools/operations/quote-comparison.yaml`: the template input note and the issue output describe the fixed table. Guarantee 10 is added to `issue-quote-comparison` and `issue-corrected-quote-comparison`. The template open question is reworded.

**Sourcing options advice** (P-16, bss4-070, C13)
- `knowledge-catalog/contracts/sourcing-options-advice.md`: new input row, "Procurement's published list of shared vendors". Guarantee 8 adds The Board's definition: a provider is "used across teams" when it is on Procurement's published list, and Procurement adds a provider once a second Durion team uses it or asks to use it for the same kind of service. Until then the first team's account stays its own under P-07. The advice reads the list and decides nothing. The agent's flag that the "second team" trigger has no outside source is kept. There are two new scenario names, and open question 2 is updated (the definition is settled; how the list reaches this subdomain is still open).
- `knowledge-catalog/capabilities/sourcing-options-advice.md`: the "used across teams" and AI model provider exceptions state P-16. The "not settled" bullet and open question 2 are updated.
- `knowledge-catalog/specifications/sourcing-options-advice.feature`: two new scenarios, "A provider on Procurement's list of shared vendors is pointed to Procurement" and "A provider not on the list stays the team's own account". The header is updated.
- `tools/operations/sourcing-options-advice.yaml`: a new conditional input on `issue-sourcing-options`, "Procurement's published list of shared vendors", from `mgmt:subdomain/procurement`. The `open_note` and open question are reworded.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`), from bss4-020 (D-07, R-31):

1. `bss:journey/over-limit-purchase-advice`, stage 3 ("Route for a decision above the team's limits"):
   - add a `uses` edge `bss:journey/over-limit-purchase-advice` to `mgmt:capability/above-limit-purchase-decision`, with `props.stage: 3`;
   - add `mgmt:role/corporate-secretary` to the stage's roles (`mgmt:role/chief-executive-officer` is already there);
   - replace the stage gap "How an above-limit purchase ... route needs confirmation from mgmt-finance-investor-relations." with no gap, or with a note citing D-07 and R-31.

   The source does not settle whether `mgmt:role/financial-controller` stays at the stage, or whether the stage-3 `uses` edges to `mgmt:capability/team-spending-decisions` and `mgmt:capability/above-limit-contract-signature` stay. See Open points 1 and 2; they are not changed here.
2. No new role, node or typed edge is needed for the other items.

## Error codes needed

Business Support `errors.md`:

- **Retire** `bss.undecided.purchase-above-outside-buying-limit`. Replacement: none. It becomes an output ("above a limit, with the route", guarantee 10 of `budget-and-limit-guidance`; D-07, R-31; fourth open register bss4-020). No contract table or tool design cites it any more. Product Team `product-purchasing` already replaced it with `pt.not-ready.above-limit-item-not-decided` (pt3-019). It is still cited in the Business Support and Product Team `competency-questions.md` and the Product Team `errors.md` (a mention, not a citing contract). The steward should check those before marking it retired.
- **Retire, once its last citer drops it,** `bss.undecided.vendor-check-required` (bss4-022). This domain no longer cites it. It is still cited by `external-training-programme-sourcing` (contract line 66, tool design line 159), which is `bss-people-enablement`'s, and in `competency-questions.md`.
- No code to add or widen.

## Context-map links implied

1. **Product Team, Purchasing & outside services, and Business Support, Sourcing & purchasing advice, row "sourcing and vendor advice":** becomes two-way. Inbound: the team's optional request for budget and limit guidance, with its planned buying and, only if it chooses, its budget line and amount. This rests on pt4-052 (FINAL-SET; ROUND-2-OUTCOME section 6). Mirror it in both maps (Business Support context map line 242; the Product Team map's matching row). This is the cartographer's work.
2. **Management Team, Procurement (`mgmt:subdomain/procurement`), to Business Support, Sourcing & purchasing advice (`bss:subdomain/sourcing-purchasing`):** "Procurement's published list of shared vendors (the providers used across teams), read by sourcing options advice; it decides nothing". Out of the Management Team. This rests on P-16 option A ("Sourcing options advice reads the list and decides nothing"; Procurement keeps and publishes the list, ROUND-2-OUTCOME C13). It needs agreement from `mgmt-shared-operations`, which holds no file on the list yet. Mirror it in both maps.

## Other domains' files

- `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md` line 46: the "when" cell of the warning row gains "or at once, if the notice date the team states is already fewer than 30 days away" (bss4-040). This is `pt-finance`'s work.
- `ontologies/product-team/tools/operations/product-purchasing.yaml`: the new `pt:operation/product-purchasing/request-budget-and-limit-guidance` and its emitted event (pt4-052). This is `pt-finance`'s work. The event id I consume is `pt:event/product-purchasing/budget-and-limit-guidance-request`, taken from `pt-finance`'s round-1 answer. If `pt-finance` names it differently, the `consumes` entry in `budget-and-limit-guidance.yaml` must follow.
- `ontologies/business-support/knowledge-catalog/glossary.md` line 198, "Vendor": this domain is asked for a definition (ROUND-3-OUTCOME, bss4-064). **Proposal (needs the steward):** "An outside business from which a Durion team buys a good or an outside service, under a contract the team holds within its limits, or one the Management Team's Procurement holds for anything used across teams (P-16). Whether a vendor can be one individual is not recorded." It builds on the domain map (Procurement Advisory), Procurement Advisory 4 and P-16. Adopting it needs the Business Support steward (glossary) and `bss-data-management-security`, whose vendor-check contract points to the term.
- `ontologies/business-support/tools/operations/external-training-programme-sourcing.yaml` line 159 and its contract line 66: drop `bss.undecided.vendor-check-required` (bss4-022). This is `bss-people-enablement`'s work.

## W rows done and not done

- **bss4-020: done** in the entry, specification, contract, tool design and cross-domain contract. Stage 3 of the journey is listed under Graph changes needed (the steward's).
- **bss4-022: done for this domain.** The code is dropped from `renewal-and-exit-advice` (contract and tool design). People Enablement's two citers remain, so the steward cannot retire it yet.
- **bss4-026: already done for this domain.** `vendor-security-requirements-guidance.yaml` already consumes `bss:event/vendor-security-requirements/vendor-assessment-result-approved` on `read-vendor-check-result`, on the contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, which the emitter's second `emits` entry names (`vendor-security-requirements.yaml` line 272). No change was made. The recruiting-partner designs and `outside-service-contracting.yaml` belong to other agents.

## Open points

1. **Stage 3 roles of `bss:journey/over-limit-purchase-advice`.** R-31 names the CEO (decides) and the Corporate secretary (records). Whether `mgmt:role/financial-controller` stays at the stage is not said by any source. It is not removed.
2. **Stage 3 `uses` edges.** `mgmt:capability/team-spending-decisions` is described as the Management Team's own spending, which does not fit a Product Team's above-limit purchase. `mgmt:capability/above-limit-contract-signature` covers signature, not the purchase decision. Whether either stays beside `above-limit-purchase-decision` is not decided by D-07. For the steward with `mgmt-strategy-governance` and `mgmt-shared-operations`. Neither changes a specification outcome on this side.
3. **The figures behind the limits.** P-03 (fourth register) caps one purchase a team makes alone at the lower of P-31's 10% of its yearly budget and 2.5% of the company's annual operating budget. The guidance states the limits as the service catalog publishes them, so no Procurement Advisory file states the figure. The figures stay unset until the first operating budget. Whether `bss.undecided.delegated-limit-values` (still cited in `sourcing-options-advice` and the cross-domain contract) narrows further is `bss-service-management`'s question.
4. **No operation publishes the quote-comparison template.** P-15 names the publisher (the Procurement guidance curator) but no operation. None was invented.
5. **How Procurement's list of shared vendors reaches Sourcing & purchasing advice.** There is no context-map row (link 2 above) and no Management event id. The input `from: mgmt:subdomain/procurement` has no `consumes` entry until one exists.
6. **Evidence.** P-15 is internal practice that has not been checked against outside evidence. CIPS or ISM guidance on bid comparison (both allow-listed) was not consulted. Sales tax differs by US state and Canada adds GST/HST and provincial taxes. The comparison shows taxes as each quote states them and works none out. Which states apply stays parked (E-02).
7. **Checks not run** by this agent (no shell). Guarantee numbers cited in the tool designs exist: `budget-and-limit-guidance` 10, `quote-comparison` 10. `validate_tools.py` may warn that `pt:event/product-purchasing/budget-and-limit-guidance-request` is consumed but not emitted until `pt-finance` adds it.
