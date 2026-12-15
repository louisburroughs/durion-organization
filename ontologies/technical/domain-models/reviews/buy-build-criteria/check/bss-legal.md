---
id: bss:review/buy-build-criteria-check-legal
status: draft
owner: bss:domain/legal
reviews: tech:review/buy-build-criteria (v0.3.0)
---

# Check of the buy-or-build criteria draft: Business Support Legal

Read: the draft (`../DRAFT.md`, v0.3.0) and the Business Support domain map (Legal section; Decisions from review). No outside research was done for this check. The Board's inputs are decided; this note checks only how the draft applies them.

## Verdict

**Agree with the direction, object to three points of wording.** Input 4 fits Legal's recorded role. But the draft leaves Legal out of the route to outside experts, says Durion "never" holds legal rules, and treats handing work over as if it handed the duty over too. None of this changes The Board's inputs. Each fix is a few words.

## 1. Is Legal the expert, the one who instructs, or both?

**Both, in a set order. The outside expert gives the legal judgement. Legal instructs the expert and works with the result.** The Business Support domain map has already decided this ("Is legal advice given in-house or by an outside expert service?"). Legal's advice capabilities are provided by outside legal experts: a person, an AI or both. A Business Support role instructs them and approves or works with the result. This is recorded as `provider: third-party`. Input 4 confirms that decision rather than adding to it.

**Object (section 4, row "Outside legal expertise").** The row says "the team that needs it chooses provider hand-over" and that `bss-legal` "supports the terms". That makes Legal sound like a contract reviewer standing next to the hand-over. The recorded decision makes Legal the route itself:

- A Product Team's legal question goes to Legal as a service request.
- Legal instructs the outside expert, then works with the team on the result: a compliant path, a contract, an IP filing.
- The team still decides what to do with the advice. Legal enables; it does not gate.

Corporate matters stay with the Management Team, under the recorded decisions on who instructs counsel (for example financing counsel).

## 2. The legal-expertise criterion (criterion 2) and flag F3

**Agree** that criterion 2 comes second, straight after recorded decisions and binding constraints, and that it points to provider hand-over.

**Object to "never the legal rules".** Durion already holds rules that rest on law:

- the catalog's external-constraint policies, which rest on research notes;
- the retention schedule kept by Records management & retention;
- the published constraints Legal designs with teams.

Input 4 is about where the *judgement* comes from, not a ban on writing a rule down. The draft should say what Durion may keep and what it may not:

- Durion may keep a rule an outside expert has given, if the rule records its source, its jurisdiction and a review date or trigger. The trigger is a change in the law.
- Durion may not write its own reading of the law into its systems.

**Object: a hand-over moves the work, not the duty.** Some duties stay with Durion even when a provider does the work: card data, sales tax, privacy, employment law. Durion may still be the merchant, the seller or the business responsible for the data. Criterion 2 should say that the contract with the provider must set out who carries which duty, and that Contract support advises on those terms. As written, the draft implies that handing the work over clears Durion of the duty.

**F3: agree it is only an approximation, with two fixes.**

- (a) Not every Legal capability is legal judgement. Recording IP, keeping the contract repository and running the customer off-boarding process are record-keeping and process work. Building or buying those is legitimate. F3 should flag only capabilities with `provider: third-party`, plus work the domain agents mark as legal judgement. That also stops F3 duplicating F5.
- (b) Two areas outside Legal should be added: Privacy & data protection (`bss-data-management-security`) and tax and employment work. Each owning agent confirms its own flags. Management's Risk & Compliance is not Legal's side; `mgmt-risk-compliance` must confirm its own part of F3.

## 3. PCI and privacy points

- **Object to calling PCI a "legal duty".** The draft calls PCI (the card industry's data-security standard) a legal duty that "may shift". PCI is an industry standard. As far as Legal can say without research, it usually binds Durion through its contract with the card processor, not through a statute. Whether any US state's law refers to it is an open point needing research, with the states involved listed. The draft's conclusion still holds, because a contractual obligation is one of the binding constraints. The draft should name the obligation correctly and leave the question of statute open. The candidate source the draft names, `www.pcisecuritystandards.org`, would also be needed for this.
- **Privacy: agree.** The policy itself belongs to `bss-data-management-security`; Legal's side is the contract. The phrase "zero data retention in the contract" lands in the vendor or data-processing terms, which Contract support drafts and negotiates. Two points are still open:
  - Which US state privacy laws apply depends on where customers and data subjects are. That stays open, as the record already holds.
  - Canada's federal privacy law (PIPEDA) keeps the business responsible for personal data it passes to a provider. The specific citation needs a research note before it is relied on.

## 4. Other points

- **Open-source licence review.** The draft refers to "Business Support's licence clearance record". The Legal section of the domain map does not name licence clearance. It most likely sits in Intellectual property support. Confirm this before the draft cites it.
- **Outside AI legal services.** An outside AI that gives legal advice counts as a provider hand-over under input 4. Criterion 7's AI-provider rules apply to it as well.

## Proposals (Legal's own; not decided)

- **P1.** Rewrite section 4, row "Outside legal expertise", as: "A Product Team brings its legal need to Legal as a service request. Legal instructs the outside expert (Business Support domain map, outside-expert decision) and works with the team on the result. The team decides what it does with the advice. For the corporation's own matters, the recorded decisions on who instructs counsel apply. Procurement (Management Team) buys outside legal services for the corporation." Builds on: Business Support domain map, Decisions from review. Needs: agreement from `mgmt-shared-operations` on who buys outside counsel for Business Support's own service.
- **P2.** In criterion 2, replace "never the legal rules" with: "Durion holds the hand-over, the record of the result, and any rule the expert has given, with its source, jurisdiction and review trigger. It never holds its own reading of the law. A hand-over moves the work, not the legal duty: the provider contract sets out who carries which duty." Needs: agreement from `bss-data-management-security`, because the retention schedule is a rule of this kind.
- **P3.** Narrow F3 to: a `build` on a capability whose `provider` is third-party, or that an owning domain agent has marked as needing legal judgement. Needs: agreement from `mgmt-risk-compliance` and `bss-data-management-security`.

## Cross-team conflicts

- **Where a Product Team's legal need goes.** The draft (section 4) lets the team choose provider hand-over itself. The Business Support domain map routes legal advice through Legal. **What it changes:** a capability's owner, meaning who instructs outside counsel for a Product Team. Put it to the steward with the draft's question 1.
- **None found with The Board's inputs.**

## Open questions

- Which US states' laws refer to PCI. Which states' privacy laws apply.
- Where open-source licence clearance sits.
- Who buys outside legal services that Business Support uses to serve Product Teams: Business Support's own budget, or Procurement.
