# Development handoff

## 2026-12-30 · Documentation baseline

The local workspace targets AceeeW777/Slap-Showdown. This baseline records prior sessions. Studio MCP returned no connected places during setup, so current scripts, gameplay and publication status remain unverified. No source export is included.

Expected Studio title is Slap'em Up, place ID 76374067063987, universe 10796872547. Confirm these before work.

## Last recorded implementation

| Explorer location | Responsibilities |
| --- | --- |
| ServerScriptService.Showdown | Matches, Fighters, AdminGear, Economy, OwnerChat and OwnerCommands |
| ReplicatedStorage.Showdown | Timing and Crates modules |
| StarterGui.ShowdownHUD | Controller, InventoryView, ArenaBeat and CommandFeedback |

Owner commands recorded are /givecash, /setcash, /giveglove, /givefinisher, /givesound, /giveall and /commands. Targets are me or an exact username in the same server.

Prior session notes describe an isolated Studio rejoin test retaining 368 cash and 13 unlocks. The normal store was recorded as SlapCollection_v1. Temporary sessions cannot establish permanent saves. Cross-account persistence remains unverified.

Next, reconcile this baseline with the connected place and complete the [test plan](TASKS.md). See [design](GAME_DESIGN.md), [issue history](BUGS.md) and [milestones](CHANGELOG.md).
