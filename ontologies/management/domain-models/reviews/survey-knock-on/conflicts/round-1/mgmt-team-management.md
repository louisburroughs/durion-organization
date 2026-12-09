## Conflict 8

**(a) Position: a reconciliation under which both hold (Proposal).** Recording a team's own consensus outcome is one act, not two (TM 1): `consensus-decision-making` states that the outcome is itself the entry in the Team decision record, with a stable id, and no separate recording step follows. `team-decision-recording` is not retired. Its entry, contract and tool design are narrowed to keeping the Team decision record: the store, stable ids, entries for binding decisions received from outside the team, correction on record, and reopening only by consensus (PT Management 7). Its "to be folded" and "to be retired" notes are removed. The graph keeps the node, with `consensus-decision-making` `triggers` or `requires` it for the own-outcome entry (edge type to confirm). Product Team files change nothing. Needs agreement from `pt-management`.

**(b) Reasons.** TM 1 is about the act. PT Management 7 is about the record's content. They answer different questions. The reconciliation avoids retiring a capability that has an entry, specification, contract and tool design.

**(c) Sources.** Management `decisions-steward-survey.md` TM 1; Product Team `decisions-steward-survey.md` Management 7, Go-to-Market 12 and 20; Management notes `mgmt-team-management.md`.

**(d) Could live with.** Folding the own-outcome act into consensus and moving received decisions to another subdomain's record, if its owner agrees. Could not accept a fold that leaves received binding decisions with no home, because PT Management 7 would then fail.
