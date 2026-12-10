---
id: mgmt:review/open-register-2-confirm-round-3-bss-team-management
status: draft
owner: bss-team-management
---

# Round 3: `bss-team-management`

## Q-104: own hire approval, decline or withdrawal coming back (R3-4)

**Can live with** `mgmt-human-resources`' Proposal: a new command `mgmt:operation/new-hire-intake/record-withdrawal` emitting `mgmt:event/new-hire-intake/selected-person-withdrew` to the handing-over team's Membership & hiring, carrying only that the person withdrew.

Reading on which my consent rests (nothing new; it repeats the round-2 wording for the other two outcomes):

- When the Business Support Team is the handing-over team, the output's `to` includes `bss:subdomain/membership-hiring`, as the round-2 result already sets for `approve-hire` and `decline-hire`, beside `pt:subdomain/membership-hiring`. The withdrawal part of the row "Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Into Business Support" then has an emitter in both maps.
- The event carries only that the selected person withdrew: no reason and no other personal data. What the team does next (reopen selection or close the vacancy) sits in Membership & hiring and is not part of this message.

The Proposal is still `mgmt-human-resources`'; it becomes a decision only when The Board confirms it and it is recorded. No objection. No policy content.
