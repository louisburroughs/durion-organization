# Round 7 consent, round 1: pt-go-to-market

## 1. My own findings

I consent to `findings/pt-go-to-market-a.md` and `findings/pt-go-to-market-b.md`, with three changes. Each comes from the record, not from a change of mind.

- **One reading for both lists (A5).** List a took a contract row whose only *Proposed* part is its personal-data cell as decided (its rule 2). List b listed such rows as proposed and marked them "(only this)" so they could be lifted. I hold list a's reading for both. I withdraw five kind 1 rows of list b: `pt:event/new-account-handover/new-account-handed-over`, `sales-target-setting/publish-agreed-sales-targets`, `subscription-order-handling/record-subscription-change`, `subscription-order-handling/read-subscription` and `pt:event/usage-analysis/usage-insights-reported`. List b then counts 48 operations proposed (not 51) and 4 events proposed (not 6). Their personal-data flags go to Data Management & Security's review (BRIEF, "Review" and "Data Management & Security, flag review").
- **The other eleven "(only this)" rows of list b stay proposed.** Each rests on a draft "not found" code whose contract row is *Proposed* (see A1).
- **List b's open row on `contracts/errors.md` is no longer open.** List a's row on `campaign-management/propose-campaign-plan` already removes `pt.undecided.product-marketing-disclosure-gate` there, and no Product Team contract cites the code any more (only `errors.md` line 751 names it). So no contract uses it. Under BRIEF kind 2 ("a retired or missing error code must be replaced or removed"), the code's row in `errors.md` is retired once the five operations drop it. That edit is to a round 6 file, so it is a knock-on for the apply step, not a tool-design fix.

## 2. Part A

- **A1: strict.** A draft code's row in the contract is *Proposed*, and BRIEF says "an operation that cites one proposed term among decided ones is still proposed". Both my lists used this. I do not object to the team putting plain "not found" codes forward for acceptance instead, but that is a change to round 6 files and needs its own decision.
- **A2: strict.** The term is the contract's error row, not the code. A row marked *Proposed* is a proposed term (BRIEF, same sentence).
- **A3: strict.** BRIEF lists "an open question (`open: true`)" among what makes an operation proposed, with no exception. `product-launch-coordination/record-launch` stays proposed for this alone (list b, question 1).
- **A4: consent.** Where the note names only settled points, set `open: false`; the operation is decided if nothing else stands against it. I did this for `product-positioning/record-positioning` (list b, kind 3 row).
- **A5: narrow.** See part 1. The flag belongs to Data Management & Security's review (BRIEF).
- **A6: narrow, with a condition.** The operation is decided only where the *Proposed* part is plainly separate and the note says which part is not used. Source: BRIEF, "the number still means what the operation needs". List b used this for `pt:event/revenue-expectation-forecasting/revenue-expectations-approved` (only the by-customer case is *Proposed*). Where the operation uses the *Proposed* part it is proposed, as list a has `campaign-management/approve-campaign-plan`.
- **A7: literal.** BRIEF: "An event is decided when the contract between domains it cites exists, is accepted, and carries the fact in a decided row." It names no condition on the emitting operation. List a's five decided events follow this.
- **A8: leave unflagged.** BRIEF: "Where no decision covers the case, do not flag it." An open cell is not a decision. I defer to Data Management & Security.
- **A9: no reading of my own.** No Go-to-Market finding turns on it. I defer to Data Management & Security and AI & Agent Engineering.

## 3. Part B

- **B21: consent, with one correction.** It is five operations, not four: list a has `campaign-management/propose-campaign-plan` (its line 35) beside list b's four (`marketing-materials-production/approve-material`, `product-brand-management/record-product-brand`, `product-launch-coordination/record-launch-decision`, `product-positioning/record-positioning`). All five files still carry the code. The source for removing it is Marketing & Analytics Enablement 9 (product marketing passes no disclosure gate), as each contract's settled open question records. The second half, that the Management disclosure-gate policy still lists a Product Team's own messages as open, is on Strategy & Governance's side: needs agreement from `mgmt-strategy-governance`. It is an accepted round 5a policy, so I read it as later work (B37), not a change in this round.
- **B37: consent.** List for later work; change nothing outside this round's files.
- **B38: for my own files, read in full.** List b's seven kind 3 rows on `permissions.yaml` and `access-capabilities.yaml` came from reading the Go-to-Market descriptions against the contracts. I cannot speak for other domains' descriptions.
- **B35: open.** For Data Management & Security to word. My files carry the line too.
- No other point names Go-to-Market.

## 4. Other agents' findings on my domain

I read the rows that cite Go-to-Market decisions in the findings of Finance & Investor Relations, Risk & Compliance, Customer Experience, Product Team Finance and Product Development (Go-to-Market 2, 5, 10, 11, 13, 14, 15, 16, 17). None misstates my domain.

One remark, not an objection: `mgmt-finance-investor-relations-b` sets `payment-dispute-handling/request-chargeback-evidence` to `open: false` while keeping it proposed for a draft "not found" code. That is consistent with A1 strict and A4.

## Objections

None. My consent to the round rests on one reading holding in every domain. If the team settles A1, A2, A3 or A5 the other way, I will re-count my lists to match and not object, provided the reading is applied to every domain alike.

## Round 2

No new evidence; my round 1 positions stand.

- **A3-M: no objection.** It keeps my strict reading (`open: true` always means proposed) and adds a fix the home agent makes. For `product-launch-coordination/record-launch` the open point is the operation's own, so it stays proposed.
- **A5-D: no objection.** It is the reading I hold (round 1, part 1 and A5). My withdrawal of the five kind 1 rows of list b stands; retention and "when available" rows follow whichever A6 reading is settled.
- **A6-S: no objection.** I hold narrow, but BRIEF's "an operation that cites one proposed term among decided ones is still proposed" supports strict, so I have no source to object with. If strict is settled and reaches events, `pt:event/revenue-expectation-forecasting/revenue-expectations-approved` moves to proposed with a note naming the by-customer part, and list b is re-counted (5 events proposed, not 4).
- **A6-N: no objection.** It is the reading I hold, with the same condition (the finding names the decided part used and the *Proposed* part is plainly not used).
- **B17:** not addressed to me.

My one condition is unchanged: whichever reading is settled applies to every domain alike.
