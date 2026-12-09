---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/round-1/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Open points, round 1: Finance & Investor Relations (`mgmt-finance-investor-relations`)

Points P3 and P5. Each answer is a proposal until The Board confirms it.

## P3 (conflict 15): is there a cap on an unattended first fee?

**Answer.** No separate cap is set by the ontology. The first fee is already bounded by the approved offering (the plan and price the customer chose), and a cap on amounts stays an optional parameter of the billing service configuration. If the owner wants one, it is set there, and the figure is policy content for the owner, not for this review.

**Basis.**
- `round-1-collated.md`, "Conflict 15": candidate wording says a cap is optional, no figure given; I could not accept a person confirming every first fee.
- `OUTCOME.md`, row 15, and `ontologies/management/domain-models/decisions-steward-survey.md` (Conflict 15): a first fee the customer starts, within the approved offering, runs unattended; a person confirms irreversible or outward effects beyond it; Shared Operations 15 is named in the billing notes.
- `round-2/mgmt-finance-investor-relations.md`, Conflict 15: consent to the wording, cap optional.
- Domain map: Revenue collection & billing operations holds billing configuration and data; customers pay by card on file or prepayment.

**Proposal.**
- The bound is the approved offering. A charge outside the plan, a refund, credit or write-off is not a first fee and needs a person.
- An optional cap is a parameter held in `billing-service-configuration` (Revenue collection & billing operations). A charge above it is held for a person. The rule that sets it is the owner's: the cap, if any, is recorded as a policy value with a named steward, and no figure is invented here.
- Setting or changing the cap goes through the same agreement as other billing configuration changes. What the offering price and plan limits are is set by the Product Team's side (`pt-go-to-market`), which I do not speak for.

**What I could not accept.** A person confirming every first fee. A cap written into the ontology with an invented figure. Anything that turns the cap into a routine approval gate on Product Teams.

**Changes in my domain if adopted.** The notes of `billing-service-configuration` and `billing-operations` name SO 15, keep unattended first-fee collection and state the optional cap parameter and who sets it. Nothing else changes if no cap is set.

## P5 (conflict 26): which subdomain instructs financing counsel?

**Answer.** By the matter, with no single standing subdomain. New investor relations instructs for a raise (pitch, term sheet, offering filing, investor due diligence). Capital planning instructs for credit facilities and other funding envelopes. Existing investor relations instructs for shareholder matters it runs (votes, disclosures to investors). Each engagement is made through Corporate purchasing (Procurement).

**Basis.**
- `round-1-collated.md`, "Conflict 26": the agreed route is Corporate purchasing, instructed by Finance & Investor Relations, with the subdomain open; Compliance leads regulator inquiries; Disputes & claims takes over if a financing becomes a dispute.
- `round-2/mgmt-finance-investor-relations.md`, Conflict 26: New investor relations or Capital planning left open.
- Domain map, Finance & Investor Relations: New investor relations owns pitches, due diligence, term sheets and offering filings; Capital planning owns credit facilities; Existing investor relations owns reporting and votes.
- `ontologies/management/knowledge-graph/graph.yaml`, journey `mgmt:journey/capital-raise`, stages 5 (term sheet, with a gap on Legal's support of financing documents) and 6 (offering filing).

**Proposal.**
- The subdomain whose matter it is instructs. Where a matter spans two (a raise that also changes a credit facility), the one holding the lead matter instructs and the other is consulted.
- Outside counsel is an external party, not a role. No role id is added.
- Counsel's own engagement terms and conflict checks sit with Procurement and `bss-legal`, not here.

**What I could not accept.** Routing through Disputes & claims for ordinary financing work (R&C cannot accept it; I do not press it). Naming one subdomain as sole instructor, which would leave credit-facility or shareholder-vote matters without a natural instructor.

**Changes in my domain if adopted.** The F&IR 2 and 14 notes, the New investor relations and Capital planning entries (and Existing investor relations if it instructs on a vote), and the capital-raise stage 5 note. The stage 5 `contract-counsel` use stays until all four members agree.

## Cross-team conflicts

- With `mgmt-risk-compliance` (RC 14): none on P5 so long as RC 14 stays limited to disputes and inquiries; their file is not read in this round.
- With `bss-legal` on the "Legal's support of financing documents" gap (`bss:capability/contract-drafting` is framed for product contracts): changes a capability's owner or scope if resolved, so it needs the steward. Needs agreement from `mgmt-shared-operations`, `mgmt-risk-compliance` and `bss-legal`.
- With `pt-go-to-market` on P3: who sets the offering price and plan limits that bound the first fee. I stand aside on it.

## Open questions

- Whether any cap is wanted, and its owner (P3).
- Who holds signature authority for financing documents (journey gap, not decided here).
- Securities-law specifics for the offering filing (US federal, and state notice filings) are not researched in this round.
