---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1-collated
status: draft
owner: Management Team (Governance)
---

# Round 1, collated

Collated from `round-1/<agent>.md` and `members.json` for the team-consensus process. Nothing here is decided or chosen: every candidate wording is built from the members' own answers and is a proposal until The Board's answer is recorded. "Stands aside" is as the member says it.

## Conflict 1: Who sends the joiner and leaver signal to Identity & access management

**Positions**
- mgmt-human-resources: HR publishes to Workplace technology & support (WTS) only; joiner-and-leaver-setup passes it to IAM.
- mgmt-shared-operations: same; no direct HR to IAM row.
- bss-data-management-security: same; the WTS row stays, HR rows end at joiner-and-leaver-setup; whether HR also reaches IAM directly is Management's (stands aside).

**Agreed so far.** Reconciliation, both decisions hold; IAM has one sender (WTS); no second sender of the same event.

**Differences**
- HR names the changes: the direct `offboarding triggers bss:capability/access-revocation` edge and two HR-to-IAM context-map rows are not drawn; HR 2's "triggers access revocation" reads "through joiner-and-leaver-setup".
- DMS adds that the identity-before-accounts order (DMS 2) is kept.
- Each could live with a variant: HR (HR also sends to IAM if one event with two receivers); SO (HR copies to IAM for identity retirement only); DMS (HR direct to IAM if joiner-and-leaver-setup leaves the path).

**Candidate wording for consent.** HR publishes the fact to joiner-and-leaver-setup in WTS; that capability sends the one signal to IAM; the existing WTS row stays; no direct HR-to-IAM edge or rows are drawn; identity-before-accounts order is kept.

## Conflict 2: Access revoked at once, or after the handover

**Positions**
- mgmt-human-resources: SO 14 stands; "handover first" is the team's work handover, due by the departure date.
- mgmt-shared-operations: "at once" means at departure time; handover done in notice.
- bss-data-management-security: "at once" governs the effect, "handover first" the plan.

**Agreed so far.** Revocation runs at the effective time of the departure and is not delayed by an unfinished handover or hold check; a sole-held account goes to break-glass custody first; the team continues from custody.

**Differences**
- DMS: `access-revocation` preconditions 1 and 4 read "unless the departure is already effective"; identity retirement still requires revocation.
- HR: order is exit feedback (HR 4), then revocation.
- Live-with: HR ("handover first" for a planned resignation only); SO ("handover first" kept as normal order); DMS (SO 14 alone, handover as reminder).

**Candidate wording for consent.** Access is revoked when the departure takes effect; neither handover nor hold check delays it; the handover is planned to finish before then and, if unfinished, continues from preserved records and break-glass custody; `access-revocation` preconditions 1 and 4 read "unless the departure is already effective".

## Conflict 3: What is kept of a mediation suitability check

**Positions**
- bss-coaching-advice: both hold; only a content-free step fact (team, date, result incl. "not the applicable step"), no person named.
- bss-financial-advisory, bss-procurement-advisory: stand aside; defer to Coaching & Advice.
- mgmt-strategy-governance: only Coaching & Advice keeps fact and outcome, shown on escalation only.
- pt-go-to-market: GTM 19 read as "no content or reasons kept".

**Agreed so far.** No content, reasons or settlement kept anywhere; Coaching & Advice owns the record; Product Team and Management keep nothing; fact shown only on escalation.

**Differences**
- Whether "not the applicable step" is recorded: CA and GTM include it; S&G could drop it (the held widening).
- CA could live with nothing kept beyond "consensus facilitation took place"; FA and PA could live with "nothing kept" if the owner and The Board choose it.
- CA: wall code raised for anything more; S&G: specifications say "Coaching & Advice keeps; the team and Management do not".

**Candidate wording for consent.** Coaching & Advice alone keeps, as process history, that a check was made, on which team and date, and its result, with no person, content or reasons; it is shown on escalation only. Alternatives on the result: A, includes "not the applicable step" (CA, GTM); B, leaves that notice out (S&G could live with).

## Conflict 4: Steps required before escalation

**Positions**
- bss-coaching-advice: CA 1 stands; facilitation is the only required step; direct discussion is information.
- mgmt-strategy-governance: follows CA 1, reading S&G 7 as consistent.

**Agreed so far.** Consensus facilitation is the only step required; direct discussion is expected but never a gate; no refusal or delay for want of earlier steps.

**Differences**
- CA proposes the wording "Governance expects direct discussion; Business Support does not verify it."
- CA could live with Governance's route asking the team about direct discussion; cannot live with Business Support reporting steps beyond the list.
- S&G: S&G 7's other points stand (any member may escalate once facilitation failed; reserved matters referred); could live with S&G 7 stating direct discussion as a recorded step.

**Candidate wording for consent.** The only step Business Support requires or reports as required is consensus facilitation; the escalation readiness guidance says "Governance expects direct discussion; Business Support does not verify it"; any member may escalate once facilitation failed; reserved matters are referred; no escalation is blocked for want of direct discussion. The specification outcome follows CA 1.

## Conflict 5: Whether Financial Advisory receives the spend report

**Positions**
- mgmt-finance-investor-relations: one report to the team only; the team passes it on with a request for advice.
- bss-financial-advisory: same; no standing Payables row.

**Agreed so far.** FA 7 stands; F&IR 1 and other 17 read "to the team, which shares it with its advisor"; `team-spend-reporting` guarantees 7 and 8 lose the standing output; no unrequested standing feed.

**Differences**
- F&IR: the Payables-to-advisory context-map row becomes a team-triggered service; FA: no row.
- Live-with: FA (a copy the team switches on per request); F&IR (F&IR 1 standing, aggregates only, no personal data).
- Each says the other must agree.

**Candidate wording for consent.** Payables sends the spend report to the team; the team shares it with Financial Advisory when it requests advice; guarantees 7 and 8 of `team-spend-reporting` are changed to say so and no standing Payables-to-Pricing, budgeting & expense advisory row is drawn (F&IR would keep a team-triggered service; to be confirmed).

## Conflict 6: Where a team's agreed budget is registered

**Positions**
- pt-finance: Finance 8, 10 stand; the books (Accounting & financial reporting).
- bss-financial-advisory: same; FA 8 amended.
- mgmt-finance-investor-relations: both hold; books hold the record, Payables reads it.

**Agreed so far.** Budget registered once, in Accounting & financial reporting; Payables compares all spend, supplier spend included, against it and does not hold it; "Ends when" in budget planning advice names the books; no two registers.

**Differences**
- pt-finance: row FA 8 reads "Team budget & P&L to Accounting & financial reporting"; F&IR: the row is not drawn to Payables, "Ends when" reads "compared against the budget held in the books".
- Live-with: pt-finance and F&IR (Payables as a read-only consumer or copy); FA (Payables as registrar if Management and the Product Team agree).

**Candidate wording for consent.** The team registers its agreed budget once in Accounting & financial reporting; Payables reads it there and compares all spend against it; the FA 8 row is redrawn to the books and not to Payables; "Ends when" in the budget planning advice entry names the budget held in the books.

## Conflict 7: A placed person and team selection

**Positions**
- mgmt-human-resources: admission by consensus is not a selection; HR 8 stands; the role holder decides the placement.
- tech-talent-development: admission is not selection; the role holder proposes, the team consents.
- tech-team-management: selection and admission are different; Management keeps HR 8 as is.

**Agreed so far.** No vacancy, applicant record, screening or comparison for a placed person; the Technical Team admits by consensus and may decline; the domain-map placement row states it; `tech.undecided.placement-or-own-selection` can be retired (TD, TM).

**Differences**
- HR: if declined, the matter returns to Employment & separation for another proposal.
- TD: name an admission capability (for tech-team-management) and keep the admission stage in the two Technical journeys; could live with "consent to join".
- tech-TM: Technical wording "admission to the team", not "selection".

**Candidate wording for consent.** A placed person needs no further selection; the Technical Team admits the person by consensus; admission carries no comparison. Alternatives on the placement act: A, the role holder decides the placement, no change to HR 8 (HR, tech-TM); B, the role holder proposes it and the guarantee reads "proposes" (TD). Open: how a declined placement returns (HR).

## Conflict 8: Whether team decision recording folds into consensus

**Positions**
- mgmt-team-management: own outcome is the entry; `team-decision-recording` narrowed to the record, not retired.
- pt-management, pt-finance, pt-go-to-market: record stays; Product Team retires nothing.

**Agreed so far.** Recording a consensus outcome is one act with no second step (TM 1); the Product Team's Team decision record stays and holds received binding decisions with stable ids; no Product Team retirement.

**Differences**
- Management side: mgmt-TM keeps the node, narrows entry, contract and tool design, with `consensus-decision-making` `triggers` or `requires` it (edge to confirm); pt-management says Management may fold it since it receives no such decisions; pt-finance takes no side; mgmt-TM could live with a fold if received decisions find another home.
- GTM keeps its `requires` edges to the Product Team record; a full fold only if guarantees stay (Marketing can read).

**Candidate wording for consent.** In every team the consensus outcome is the record entry, with no separate recording act; the Product Team's `team-decision-record` stays, with received decisions and stable ids. Alternatives for `mgmt:capability/team-decision-recording`: A, kept and narrowed, with an edge from `consensus-decision-making` (mgmt-TM); B, folded into `consensus-decision-making` (pt-management's reading).

## Conflict 9: Matching approval

**Positions**
- tech-team-management: Technical TM 4 stands; the member's agreement.
- pt-finance: stands aside; its earlier reading is withdrawn.
- pt-management: the member's agreement approves.

**Agreed so far.** The member's agreement is the approval; Finance 7 covers plans that shape spending, not matching; `pt-finance` is not cited for "the accountable role approves matching".

**Differences**
- pt-management: the Work coordinator's approval in guarantee 8 of `commitment-and-capacity-matching` becomes optional recording; a disagreement goes to the team; which role records is parked (open question 7); an accountable role may approve only where a match changes spending (Finance 7).
- tech-TM: different designs per team are acceptable.

**Candidate wording for consent.** A match or cover arrangement stands on the member's agreement (and the covering member's); a disagreement goes to the team; Finance 7 applies only where a match changes spending; guarantee 8's role approval becomes optional recording.

## Conflict 10: Who signs within the limit, where the limit check sits, edge type

**Positions**
- bss-legal and bss-service-management: one check in `bss:capability/signature-routing`; Product Team capabilities `require` it.
- pt-go-to-market: same, edge `requires`; signing stays in Sales & customer contracts.
- pt-finance: same for vendor purchases; stands aside on customer-contract signature.

**Agreed so far.** One delegated-limit check, in Signature routing, called not duplicated; Signature routing routes and does not approve; above-limit contracts go to Governance; Finance 12's result returns to Outside service contracting; no second check.

**Differences**
- Edge: `requires` proposed by all; Legal and SM could live with `precedes`.
- Wording: SM says GTM 1's "checks the limit" becomes "calls the one check".
- Signer: Legal, a Contract support role on Governance's list (whether a signing capability exists is Governance's call); GTM, Sales signs under delegated authority (role parked); SM could live with a Product Team role.
- pt-finance could live with the check inside GTM's capability if exposed and called for vendor contracts too.

**Candidate wording for consent.** `contract-signature-routing` and `outside-service-contracting` `require` `signature-routing` for the one check and have none of their own. Alternatives on the within-limit signer: A, a Contract support role on Governance's list (Legal); B, Sales under delegated authority (GTM); C, a Product Team role (SM could live with).

## Conflict 11: Where the IP register sits

**Positions**
- mgmt-strategy-governance: one record; Product portfolio management owns it, IP support keeps it.
- bss-legal: same; S&G 13 reads "owns the IP and reads the one record".

**Agreed so far.** One IP record, no second register; Product portfolio management owns the IP and approves registrations and assignments; Intellectual property support keeps the record; `mgmt.undecided.ip-record-holder` is settled.

**Differences**
- S&G corrects S&G 13's knock-on note ("Business Support's own IP record becomes an input"); Legal rewords "keeps the IP register".
- Live-with: Legal (PPM holding the single register, IP support preparing); S&G (Legal 16 alone if approval stays with PPM); S&G needs bss-legal's agreement.

**Candidate wording for consent.** Product portfolio management owns the IP and approves registrations and assignments; the one IP record is kept in Intellectual property support for it; there is no second register; S&G 13's wording and note are corrected and `mgmt.undecided.ip-record-holder` is retired.

## Conflict 12: Whether supplier risk is a condition of signature

**Positions**
- mgmt-shared-operations: supplier risk is Procurement's condition (SO 5, 6); Legal 2 amended.
- bss-legal: SO 6 stands as one more required result.

**Agreed so far.** Signature routing only checks that the vendor results are on record; Legal does not judge them; Legal 2's list does not yet exclude supplier risk; `signature-routing` contract open question 10 closes on this reading.

**Differences**
- SO: Legal 2 adds "for vendors, the results Procurement records"; could not live with signing before an accepted supplier risk.
- Legal: scope (team vendors or the corporation's own purchases) and who produces the result belong to `mgmt-risk-compliance` and `bss-procurement-advisory`; could live with own purchases only if R&C says.

**Candidate wording for consent.** For a vendor contract, supplier risk is among the results Procurement records and Signature routing checks are on record; Legal does not judge it. Open (not answered): whether it covers team vendors, and who produces it.

## Conflict 13: Who publishes mandatory cross-team changes

**Positions**
- bss-legal: Legal 14 stands for legal changes; Shared services management keeps non-legal ones.
- mgmt-risk-compliance: Compliance declares and fixes the date; Shared services management publishes and tracks.
- mgmt-shared-operations: by basis; Compliance for a published obligation, Shared services management for a standard or vendor exit.

**Agreed so far.** Compliance declares a change that comes from a legal obligation (Legal 14); the Management policy wording changes; Shared services management has a role for the other changes.

**Differences**
- Who publishes a legal change: Legal, Compliance; R&C, Shared services management, with Compliance's declaration; Compliance "publishes" acceptable if so read.
- Standards-based change: R&C, Standards declares; SO, Shared services management declares, listing the obligation as a third recorded basis.
- Live-with: Legal and SO (Shared services management declaring all if Compliance's register supplies legal ones); neither accepts Legal advice itself making a change mandatory, or a declaration with no recorded basis; R&C cannot accept Compliance running delivery tracking.

**Candidate wording for consent.** Compliance declares a change that comes from a legal obligation. Alternatives for publishing and tracking: A, Compliance publishes it (Legal); B, Shared services management publishes it, tracks progress and takes later-date requests (R&C); C, declaration by recorded basis, with Shared services management declaring standard and vendor-exit changes (SO).

## Conflict 14: Who approves a switch-over release

**Positions**
- tech-architecture-standards: A&S 15 is the team's go decision; PD 9 approves the release.
- pt-product-development: same two acts.

**Agreed so far.** Each team decides by consensus whether and when to switch; the Product engineer role approves the production change and DevOps deploys it through `release-deployment`; the release needs the team's recorded consensus plus that approval; no Technical, Procurement or Standards approval of a product's release. Needs the other's agreement.

**Differences**
- PD: the Technical Team row reads "each team agrees its switch-over by consensus; its release is approved under PD 9"; Product engineer approval may not override a consensus not to switch.
- A&S: Technical files stay as they are (`shared-vendor-selection` already says the gates are outside it); could live with PD 9 alone, A&S 15 as the go decision.

**Candidate wording for consent.** `release-deployment` says a switch-over release needs the team's recorded consensus to switch and the Product engineer's approval to deploy; the Technical Team's row reads as PD proposes.

## Conflict 15: Card charge with no person present

**Positions**
- mgmt-finance-investor-relations: GTM 4, 5 stand; SO 15 named in the notes.
- pt-go-to-market: a customer-initiated first fee runs unattended; stands aside on whether a card charge is outward.
- mgmt-shared-operations: stands aside on billing; reads "outward" as an effect Durion starts on its own authority.

**Agreed so far.** A customer-initiated self-service first fee within the approved offering runs unattended; a person confirms irreversible or outward effects beyond it (refunds, credits, write-offs, charges outside the plan, supplier payments); workplace user support keeps SO 15.

**Differences**
- F&IR names `billing-service-configuration` and `billing-operations` as keeping unattended first-fee collection, and says a cap on amounts could be accepted.
- GTM could accept a person confirming exceptions or high-value charges.
- SO could not accept unattended AI paying out or disposing.
- No one gives the cap amount (unknown).

**Candidate wording for consent.** A first fee the paying customer starts, within the approved offering, runs unattended; a person confirms any irreversible or outward effect beyond it; SO 15 is named in the billing notes, and a cap on amounts is optional (no figure given).

## Conflict 16: Budget-revision stage 4

**Positions**
- pt-finance: stage 4 drops `team-spending-decisions` and `product-results-reporting` and the gap.
- mgmt-finance-investor-relations: stage 4 uses only `capital-allocation`.
- pt-management: stands aside on which capability.

**Agreed so far.** `team-spending-decisions` (Management's own budget) and `trade-off-reporting` do not return to a Product Team stage; Capital planning is not bypassed.

**Differences**
- pt-finance: the funding request is a separate request, not a stage; if a Management capability is named, `investment-case-management` fits better.
- F&IR: extra funding goes as a request to Product portfolio management; stands aside on `investment-case-management`.
- pt-management: could live with either capability or a stage moved to a separate funding journey.

**Candidate wording for consent.** Stage 4 no longer uses `team-spending-decisions`. Alternatives: A, the stage is removed and the funding request handed off (pt-finance, pt-management); B, the stage uses only `capital-allocation` (F&IR, pt-finance if it stays); C, the stage uses `investment-case-management` (pt-finance if a capability is named; pt-management).

## Conflict 17: Graduate-intake stage 4

**Positions**
- tech-experimentation-innovation: both hold; conditional use.
- tech-talent-development: same.

**Agreed so far.** Stage 4 keeps `research-partnership-coordination` only where a recorded research partnership exists; a hiring university is not treated as a research partner; the feedback gap is closed by TD 11; feedback to a partner needs Management agreement and a research agreement (E&I stands aside on that to `mgmt-strategy-governance`).

**Differences**
- E&I: stage note or `props`, not an unconditional edge; no change to the capability's files.
- TD: the conditional case may instead sit in Graduate intake's entry, if the use is removed from stage 4.

**Candidate wording for consent.** `tech:journey/graduate-intake` stage 4 keeps the use as conditional ("only where a recorded research partnership exists; feedback to that partner needs Management agreement and a research agreement"), recorded in a stage note or `props`; the gap is replaced by the TD 11 rule.

## Conflict 18: Journey `catalog-error-correction`

**Positions**
- pt-product-ontology, tech-knowledge-engineering: both hold; correction method offered, optional.
- mgmt-shared-operations: PO 12 should stand; stage kept but marked optional.

**Agreed so far.** The review method governs the review; the correction method is offered, not required or a blocking check; the Product Team stays accountable; marked optional via `props.optional: true` (if the schema allows) or the stage wording.

**Differences**
- Where the correction method sits: PO, stage 2 `uses` edges to `pt:capability/rule-correctness-review` and `tech:capability/ontology-rule-correction-method`; KE, correction method at stage 5, review method (`tech:capability/rule-correctness-review-method`) at stage 2. The members do not reconcile these.
- PO: Technical files may say "used" where taken up; KE: Technical files stay as they are, and the team may correct without it and record that it did.

**Candidate wording for consent.** The rule correction method is offered coaching, marked optional on the Product Team journey (`props.optional: true`, or in the stage text if the schema does not allow it); the review method is required; no Product Team catalog file changes. Open: the stage and node ids named above.

## Conflict 19: Evidence handoff before team agreement

**Positions**
- pt-product-ontology: move only the evidence-handoff stage before consensus.
- tech-knowledge-engineering: PO 2 and PO 1 both hold; reword the capability's description.

**Agreed so far.** Evidence handoff hands over evidence only; `meaning-approval` stays after the team's agreement; nothing lets evidence become accepted meaning before it; leaving stages as they are is tolerable if the reasoning is recorded.

**Differences**
- PO: new stage before the team's consensus (stage 13), later stages renumbered by one, `parallel_with` note "both at stage 14" revised; stands aside on the graph edit for the knowledge steward.
- KE: reword the description of `pt:capability/evidence-handoff` ("for the catalog to consider as approved knowledge") to evidence with provenance; nothing else in the graph changes.

**Candidate wording for consent.** `meaning-approval` stays after the team's agreement; `evidence-handoff` hands over evidence and approves nothing. Alternatives: A, also move the stage before consensus and renumber (PO); B, leave the stages and record why (both could live with).

## Conflict 20: Consensus before recording a TMLU

**Positions**
- bss-coaching-advice: "consensus" means consensus of the parties to the TMLU.
- tech-team-management: TM 1 stands; consensus of those affected.

**Agreed so far.** Consensus in CA 12 means the member and affected colleagues; whole-team consensus only for a dispute; nothing is recorded before that agreement.

**Differences**
- CA: without agreement nothing is recorded, then facilitation, then escalation; who counts as affected is `tech-team-management`'s (stands aside).
- tech-TM: `tmlu-record-keeping` and `bss.undecided.tmlu-negotiation-without-agreement` say "agreed by those affected".
- CA could live with either group size; tech-TM cannot accept whole-team consensus on each TMLU.

**Candidate wording for consent.** A TMLU is recorded only after agreement of those affected (the member and affected colleagues); whole-team consensus applies only to a dispute; without agreement nothing is recorded, then facilitation, then escalation; `tmlu-record-keeping` and the undecided code say so.

## Conflict 21: Folding standards approval capabilities

**Positions**
- mgmt-shared-operations: SO 1 stands; one decision, review steps before.
- tech-architecture-standards: SO 1 stands; A&S 4 read to fit.

**Agreed so far.** Standards decides every proposal in one approval capability; AI agent and backup and recovery approvals stay as review steps before it; `mgmt:journey/technical-standard-approval` unchanged; Technical subdomains decide nothing.

**Differences**
- A&S gives wording: "Standards decides every proposal in its one decision; the AI agent and backup and recovery approvals are review steps before it", and could live with any step structure Standards chooses if one decision is recorded with reasons.
- SO could not accept removing the review steps.

**Candidate wording for consent.** "Standards decides every proposal in its one decision; the AI agent and backup and recovery approvals are review steps before it"; the graph and files stay as they are.

## Conflict 22: Who selects a vendor every product depends on

**Positions**
- mgmt-shared-operations: Procurement selects through vendor sourcing and holds the contract; Technical recommends.
- tech-architecture-standards: Technical selects as a recommendation; Procurement signs and holds the contract.

**Agreed so far.** Technical recommends build or buy and technical fit; Procurement holds the contract; licence records may merge (SO 7); the domain-map row and `shared-vendor-selection` change; the Technical Team's choice binds on technical fit; no selection that skips the vendor checks; needs a Board record and the other's agreement.

**Differences**
- SO: the CTO agrees the supplier risk assessment and exit plan; proposed row "The Technical Team recommends the vendor; Procurement selects and holds the contract; Legal drafts."
- A&S: if Procurement wants another vendor, it goes back to the Technical Team; wording "recommends" or "selects (as a recommendation)"; Procurement may not choose a vendor Technical has not evaluated.

**Candidate wording for consent.** The Technical Team recommends the vendor (build or buy, technical fit); Procurement holds the contract. Alternatives on the selecting step: A, Procurement selects (SO); B, the Technical Team selects as a recommendation and Procurement signs; a different vendor returns to Technical (A&S).

## Conflict 23: People's assessments in the Management employee record

**Positions**
- mgmt-human-resources and tech-talent-development: HR 9 and TD 5 stand; PE 17 reworded.
- bss-people-enablement: stands aside; supports the same; screening results stay in the applicant record.

**Agreed so far.** Assessments, plans and findings stay with the team that made them; the Management employee record holds only role-changing outcomes (and facts as worded); PE 17 is amended; the Product Team's wording is for `pt-product-evolution`; no assessment content copied into the employee record.

**Differences**
- People Enablement adds that candidate screening results belong to the applicant record held by Candidate screening support and move only if the team or HR asks after a hire (People Enablement 2).
- Wording of PE 17: HR, "the Management employee record holds only role-changing outcomes"; TD, "holds employment facts and role-changing outcomes", a named outcome crossing when employment changes.

**Candidate wording for consent.** PE 17 says people's assessments and plans stay in the team that makes them; the Management employee record holds role-changing outcomes by name (HR 9). Alternatives: A, "only role-changing outcomes" (HR); B, "employment facts and role-changing outcomes" (TD).

## Conflict 24: Where usability material is kept

**Positions**
- pt-go-to-market, pt-product-development: PD 15 stands; the product research repository.
- bss-data-management-security: one place, the team's own restricted store; asks the Product agents to confirm it is one store.

**Agreed so far.** Usability material is kept in the Product Team's own product research repository, held by Product design & UX, restricted access, own retention; GTM 19 and the domain maps are reworded; never a shared, central, sandbox or Technical Team store.

**Differences**
- DMS: retention under Records management & retention's schedule; `research-privacy-safeguards` names the store once.
- PD: with consent, under Research privacy safeguards; could live with a separate store run by Product design & UX with the same safeguards if DMS agrees; retention-rule owner is DMS's.
- GTM: only aggregates leave the store.

**Candidate wording for consent.** Usability material, being personal data, is kept in the Product Team's product research repository, held by Product design & UX, with consent, restricted access, only aggregates leaving it, and retention set under Records management & retention's schedule; `research-privacy-safeguards` names it once.

## Conflict 25: Leaver journey stage order

**Positions**
- bss-data-management-security: order stays; each disposal re-checks holds.
- mgmt-shared-operations: no change to stage order.
- mgmt-human-resources: stands aside; notes the same reading.

**Agreed so far.** Revocation comes first and is not a disposal; each closure, licence release and wipe re-checks holds when it takes effect (DMS 14); no stage moves; no disposal before the hold check or records preserved.

**Differences**
- DMS order: revoke, preserve records on equipment, hold check, then disposals.
- SO order: revoke, custody, hold check, preservation, then disposals.
- DMS could live with one hold check at the start if each disposal still re-checks; SO leaves stage order to the cartographer.

**Candidate wording for consent.** Revocation first, then each disposal re-checks holds when it takes effect; add the re-check to every disposal stage; revocation does not move. Alternatives on the middle stages: A, preservation then hold check (DMS); B, custody, hold check, then preservation (SO).

## Conflict 26: Outside counsel and a fraud case

**Positions**
- mgmt-risk-compliance: RC 14 stays; Finance instructs counsel through Corporate purchasing.
- mgmt-finance-investor-relations: no true conflict; separate route for financing counsel.

**Agreed so far.** RC 14 covers disputes and inquiries only; financing documents and offering filings need a separate route through Corporate purchasing (Procurement); Compliance keeps its gate and leads regulator inquiries; Disputes & claims takes over if a financing becomes a dispute or inquiry; no role id is named by either.

**Differences**
- F&IR: instructed by New investor relations or Capital planning; outside counsel is an external party, not a role; the capital-raise stage 5 `contract-counsel` use stays until agreed; needs R&C, SO and `bss-legal`.
- R&C: Finance & Investor Relations instructs; could live with one shared counsel-engagement capability all three call; cannot accept routing through Disputes & claims.
- F&IR could live with counsel instructed through Disputes & claims.

**Candidate wording for consent.** Financing counsel is engaged through Corporate purchasing, instructed by Finance & Investor Relations (which subdomain within it is open); RC 14 is unchanged; Compliance leads regulator inquiries; a financing that becomes a dispute passes to Disputes & claims; no role id is added.
