---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Round 1: Data Management & Security (Business Support Team)

## Conflict 1

(a) Position: reconciliation, both decisions hold. Employment & separation and Talent acquisition publish the fact (hire signed, leaver, move, hire not going ahead) to Joiner and leaver setup in Workplace technology & support; Joiner and leaver setup sends the one signal to Identity & access management. Identity & access management receives from one sender, so the existing Workplace technology & support row stays and the Human Resources rows end at Joiner and leaver setup. Whether Human Resources also reaches Identity & access management directly is Management's to draw; I stand aside on that.

(b) Reasons: HR 2 already says the leaver signal is the one Offboarding sends through Joiner and leaver setup; HR 6 says access follows by rule once the hire is signed. One sender keeps one place to tell when a signal is wrong or missing.

(c) Sources: Business Support decisions DMS 2, 8; Management decisions Human Resources 2, 6; knock-on README conflict 1; my notes file, pass 2 (HR 2, 6 rows).

(d) Could live with: Human Resources rows going straight to Identity & access management, if Joiner and leaver setup is dropped from the signal path and the identity-before-accounts order of DMS 2 is kept. Could not live with: two senders for the same event, or no sender named.

## Conflict 2

(a) Position: reconciliation. "At once" governs the effect: access is revoked when the departure takes effect, and the hold check never delays it (SO 14). "Handover first" governs the plan: the handover is scheduled to finish before that moment, and revocation does not wait for it when the departure is immediate or security-driven. Then `access-revocation` precondition 1 and 4 (handover done) read "unless the departure is already effective"; the handover continues from preserved records and break-glass custody; identity retirement still requires revocation (DMS 8).

(b) Reasons: a revoked leaver with an unfinished handover is a business problem; a live account after departure is a security one.

(c) Sources: DMS 8; Shared Operations 14; contract guarantee 12 of `access-revocation`; Proposal for the wording.

(d) Could live with: SO 14 alone standing, with handover reduced to a reminder. Could not live with: revocation waiting for a handover or a hold check.

## Conflict 24

(a) Position: reconciliation. The material sits in one place: the team's own restricted store, the product research repository kept by Product design & UX, with restricted access and its own retention under Records management & retention's schedule (GTM 19 and PD 15 describe the same store). The two Product Team agents should say whether those are one store; `research-privacy-safeguards` then names it once. I stand aside on naming it.

(b) Reasons: my policy only needs the owning team to hold it, restrict it and apply a retention length; the Technical Team and Business Support do not hold it.

(c) Sources: Go-to-Market 19; Product Development 15; Technical Experimentation & Innovation other 18; DMS 18.

(d) Could live with: either store name. Could not live with: a shared or central store holding usability personal data.

## Conflict 25

(a) Position: reconciliation; the order stays. Revocation comes first (SO 14). Then preserve records on equipment, then the hold check, then each closure, licence release or wipe, and each of these re-checks holds when it takes effect (DMS 14). Add the re-check to every disposal stage; do not move revocation. The conflict is only apparent: revocation is not disposal.

(b) Reasons: DMS 14 constrains disposal, not access.

(c) Sources: DMS 14; Shared Operations 14; my notes file open points.

(d) Could live with: a single hold check at the start of the disposal stages, if each disposal capability still re-checks at effect. Could not live with: wiping before records are preserved.
