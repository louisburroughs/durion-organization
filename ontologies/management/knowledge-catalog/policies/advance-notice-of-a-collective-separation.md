---
id: mgmt:catalog/policy/advance-notice-of-a-collective-separation
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/collective-separation-measures]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-workforce-reduction-notice
  - mgmt:rag/law-29-2101
  - mgmt:rag/law-29-2102
  - mgmt:rag/law-29-2104
  - mgmt:rag/law-20-639-3
  - mgmt:rag/canada-reports-termination-html
  - mgmt:rag/canada-workplace-federally-regulated-industries-html
---

# Advance notice of a collective separation (US federal; Canada federal)

US federal law (the WARN Act) requires a covered employer to give written notice, a set time ahead, before a plant closing or a mass layoff. This entry states only what the research note `mgmt:rag/research-note-workforce-reduction-notice` records. The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State and provincial law is not covered.** No headcount, share, number of days or amount is given here: the note holds them (findings 1 to 12).

**Whether the rule applies to Durion is not known.** It depends on Durion's headcount, which is not recorded, and on how a "single site" is read for a workforce that works remotely, which the text fetched does not settle.

## US federal

1. **Who is covered.** The duty falls on a business at or above the employee threshold the statute sets, counted without part-time employees, or at or above that number of employees who together work at least the weekly hours the statute sets, overtime excluded (finding 1). The statute defines part-time by average weekly hours or by months employed in the previous twelve (finding 2).
2. **What brings the duty.** A plant closing: a shutdown of a single site, or of units within it, that causes employment loss for at least the number of employees the statute sets within the period it sets (finding 3). A mass layoff: employment loss at a single site, within the same period, for at least the number and share of the workforce the statute sets, or for a larger number whatever the share (finding 4).
3. **Employment loss.** A termination other than for cause, voluntary departure or retirement; a layoff longer than the time the statute sets; or a cut in hours of more than the share and for the time the statute sets (finding 5).
4. **The notice.** Written notice, the number of days ahead the statute sets, to the employees' representative or to each affected employee, to the state's rapid-response entity and to the chief elected official of the local government (finding 6).
5. **Shorter notice.** Allowed for a faltering company, for business circumstances that could not be foreseen and for a natural disaster, with as much notice as is practicable and a statement of the reason (finding 7).
6. **Losses counted together.** Smaller groups of employment losses at one site within the period the statute sets count together, unless the employer shows that they have separate causes (finding 8).
7. **Liability.** Back pay and benefits for each day of violation, up to the limit the statute sets, and a civil penalty for each day of failing to notify the local government (finding 9).
8. **Single site.** Workers who travel, are outstationed or work outside the employer's regular sites are counted at their home base, at the site that assigns their work or at the site they report to. The rule does not address fully remote workers by name (finding 10).

## Canada (federal), where it differs

1. Under the Canada Labour Code a group termination is the termination of at least the number of employees the Code sets at one industrial establishment within the period it sets (finding 11).
2. It requires written notice to the Labour Program, the number of weeks ahead the Code sets, with copies to the union or the employees, and a joint planning committee (finding 12).
3. The Code covers listed federally regulated industries, among them banks, telecommunications and interprovincial transport; other employers are referred to provincial or territorial standards (finding 13). Software companies are not named on the list: this is read from context, not stated by the source. If so, the federal points above would not reach Durion and provincial law, which was not researched, would.

## Classification

`external-constraint`: law that binds a covered employer whatever it decides. Whether Durion is a covered employer is not known (headcount not recorded). The Canadian points apply only if Durion employs people in Canada and only if its work is federally regulated there.

## Open questions

- Durion's headcount, and how employees are counted (part-time, across teams), are not recorded, so whether US point 1 is met is unknown.
- How "single site" reads for a fully remote workforce is not settled by the text fetched (note, Gaps). Until it is, whether a measure reaches the numbers in point 2 at any one site cannot be said. The work-location record sits in Employment & separation; whether it holds a home base or a site that assigns work is not recorded.
- State "mini-WARN" laws and Canadian provincial group-termination rules were not researched; the US states where people work are not listed.
- Individual termination notice and severance under the Canada Labour Code were not researched.
- The collective separation measures contract takes the notice and reporting obligations from Compliance as published for each place people work and states no law itself (its "Rules enforced" says no external constraint is enforced). Advance notice is a precondition of a collective measure (Human Resources 3), so the contract's outcome changes; it has not been brought into line.
- Who gives a notice that goes outside the company (Employment & separation or Compliance) is not decided (collective separation measures entry, open question 8). Needs agreement from `mgmt-risk-compliance`.
- No employee representation is recorded for Durion, so to whom the notice in point 4 would go beyond each affected employee is open.
- Beyond the US and Canada the note researched nothing: collective-redundancy consultation is national law there.
