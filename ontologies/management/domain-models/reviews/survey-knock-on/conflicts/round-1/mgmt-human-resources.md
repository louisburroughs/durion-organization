---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Conflicts round 1: Human Resources (`mgmt-human-resources`)

Everything under "Proposal" is a proposal, not a decision. Sources are decisions in each team's `domain-models/decisions-steward-survey.md` (HR = Management, DMS and SO as named).

## Conflict 1

(a) Position, a reconciliation (Proposal): Human Resources publishes one joiner or leaver signal, to Workplace technology & support (WTS) only. Joiner-and-leaver-setup in WTS passes it to Identity & access management (IAM), which is what DMS 8 says ("joiner and leaver setup triggers access revocation"). So `offboarding` and `new-hire-intake` keep their trigger of joiner-and-leaver-setup; the direct `offboarding triggers bss:capability/access-revocation` edge and the two context-map rows to IAM are not drawn; HR 2's phrase "triggers ... access revocation" is read as "through joiner-and-leaver-setup".
(b) Reasons: one publisher and one receiver per signal. HR holds the facts and WTS holds the setup, so IAM gets a single feed.
(c) Sources: HR 2, 6; DMS 2, 8; HR other 19 ("Human Resources supplies only the move date and the leaver signal").
(d) Could live with: HR sending to both, if the two are one event with two receivers. Could not accept: IAM acting on a signal that WTS never saw, because accounts and devices would then be out of step. The access graph is for `bss-data-management-security`; I stand aside there.

## Conflict 2

(a) Position, a reconciliation (Proposal): SO 14 stands for access (revoked at once, at the effective time of the departure). DMS 8's "handover first" is the team's handover of work and responsibilities, which is due by the departure date and does not delay revocation. A handover still open at that moment leaves sole-held accounts in break-glass custody; they are not left open.
(b) Reasons: a termination cannot wait for a handover. Offboarding already asks exit feedback before access is recovered (HR 4), so the order is feedback, then revocation at the effective time.
(c) Sources: SO 14; DMS 8; HR 4.
(d) Could live with: "handover first" for a planned resignation only. Could not accept: any rule that holds revocation for a termination or a complaint case.

## Conflict 7

(a) Position, a reconciliation (Proposal): the Technical Team's admission by consensus (TD 7) is the team's membership act, not a second selection. Nobody is compared and no stage is run again. HR 8 stands for the selection point: the role holder decides the placement. If the team does not admit the person, the matter returns to Employment & separation for another proposal, not to a new selection. Management files then say "admission by consensus is not a selection"; the domain-map row on placement states the same.
(b) Reasons: both decisions hold, and teams decide their own membership by consensus.
(c) Sources: HR 8; TD 7; principle 10.
(d) Could live with: TD 7 in full if admission is explicitly not a selection. Could not accept: a rejected placement with no stated way back, since the employment would then be left undecided. The Technical Team's wording belongs to `tech-talent-development`.

## Conflict 23

(a) Position: HR 9 and TD 5 stand. The Management employee record holds employment facts and role-changing outcomes by name. Assessments, plans and findings stay in the Technical Team's record. PE 17 is amended (Proposal): "people's assessments in the record of the team that made them; the Management employee record holds only role-changing outcomes".
(b) Reasons: PE 17 itself says "held where its source sits". The source is the team, and personal data stays in its domain.
(c) Sources: PE 17; HR 9; TD 5.
(d) Could live with: PE 17 if "assessments" means only the outcomes of them. Could not accept: assessment content copied into the HR/payroll record. The Product Team's wording is for `pt-product-evolution`.

## Conflict 25

Outside my domain: the leaver journey's stage order against holds and preservation belongs to `bss-data-management-security` and `mgmt-shared-operations`. I only note that conflict 2's reading (revocation at once; closures, licence release and wiping wait for the hold check) lets DMS 14 (each disposal re-checks holds) stand. Revocation comes first, preservation next, and each disposal re-checks. I stand aside.
