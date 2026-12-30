# Slap Showdown backlog

## Glove design standard

- [ ] Codex · For each new or redesigned glove, compare it with Peppermint in the preview and on both hands during idle, swing and recovery. Check mobile readability, clipping and fallback behavior against the [design standard](GAME_DESIGN.md#glove-design-standard).
- [ ] Codex · Prototype Aurora and Solar Flare first. Use the server-confirmed equipped glove and hit result. Verify one signature per hit on both clients, shared effects for lower tiers or missing assets, and no burst on a miss.
- [ ] Compare both effects in grayscale and at low graphics quality. Check defended and perfect hits, two simultaneous rings, cleanup after rematches and phone frame times against the shared burst. Record footage and results in [PROGRESS.md](PROGRESS.md).

## Setup

- [x] Create six local team documents and configure origin.
- [x] Codex · Compare the connected place ID, ring count, scripts, economy values and permission checks with the baseline. Correct discrepancies.
- [x] Codex · Authenticate and integrate the six documents with the existing GitHub README.

## Before wider testing

- [ ] Codex · Use two accounts and isolated data. Verify owner grants persist for the recipient across a new server and ordinary users cannot grant items. Confirm equipped gifted effects work.
- [ ] Codex · Run two simultaneous matches with four players. Verify ring isolation, pad departure, timeout, disconnect cleanup and immediate ring reuse.
- [ ] Codex · Check both issues in BUGS.md on a non-owner account. Test small-screen touch input and inventory access after respawn.
- [ ] Codex · Verify crate cost, duplicate refund and rejoin balance. Confirm forfeits award nothing.
- [ ] ChatGPT · Review first-attacker win rates separately for PvP and practice. Recommend whether to adjust opening defense.
- [ ] Executive Producer · Review results and decide when to invite more testers. Publishing requires separate approval.

## Phase 1 backups

- [x] Export and compare all 13 scripts with Studio.
- [x] Copy the existing local place and verify embedded scripts.
- [x] Verify the fresh Studio export and its local copy.
- [ ] Reopen a duplicate for a restore test in a separate Studio session.

## Phase 2

- [x] Verify isolated Studio cash and ownership across restarts and simulate concurrent rings.
- [ ] Verify independent clients, reward notifications and rejoin with a second account. Investigate SS-004.

## Peppermint prototype

Approved by the Executive Producer on 2026-12-30. Codex can start the [3D mitten, inventory preview and slap effects](GAME_DESIGN.md#peppermint-prototype) in Studio. Publishing requires separate approval.

- [ ] Import one original Peppermint mesh. Check scale, pivot, palm direction and wrist fit on both fighters during idle, swing and recovery. Preserve the existing hand attachment and animation references. Test a missing mesh with the current glove as fallback.
- [ ] In InventoryView, use a ViewportFrame with its own camera. Verify mouse and touch rotation, scrolling, tab switching, equip and respawn. Check a small phone layout for clipping and accidental taps. Confirm the preview matches the equipped glove and the shop still shows prices and ownership. Test a single purchase with isolated data and trace requests for [SS-004](BUGS.md#phase-2-findings).
- [ ] In Controller, reuse the existing trail and particle effects. Compare weak, good, perfect, defended and missed attacks on both clients. Check one burst per confirmed hit, no spillover into a second ring and cleanup on knockout, departure and rematch. Preserve server timing, damage, permissions and rewards.
- [ ] Capture inventory and impact footage on desktop and phone. Record frame times before and after with two active rings. Report asset IDs, test results and gaps in [PROGRESS.md](PROGRESS.md). Get producer approval before expanding to other gloves.

### Peppermint verification notes

- [x] Local geometry, both weld targets, missing template fallback, desktop mouse rotation and Equip.
- [x] Replace local union with approved import and verify stripe contrast.
- [ ] Check final orientation in motion, mobile controls and remaining checks above.

- [x] Prepare original Peppermint GLB for import.
