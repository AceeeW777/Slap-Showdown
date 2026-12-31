# Slap Showdown backlog

## Simulator roadmap

### 2026-12-31 · Blue gym and glove gallery

- [x] Build two four-bay training columns, open center approach and two rows of five glove displays with side stairs.
- [x] Verify all zones and tier rules, inspect and cancel, isolate buy and equip tests and capture evidence.
- [ ] Later check upper-tier training on unlocked profiles and physical phone readability.

### 2026-12-31 · Phase 4.5 academy HUD

- [x] Refresh lobby navigation, counters, progress, menus, combat and automatic training feedback.\n- [ ] Verify physical touch and portrait layout.

### Phase 4 power gloves

- [x] Add eleven permanent Wins gloves, rotating previews, mutually exclusive equipment, fractional gains and cosmetic knockout sequences.
- [x] Test purchase rejection, duplication, confirmation, rejoin, training, a full Meteor knockout and isolated client effects.
- [ ] Verify final distance HUD in play, all other full fights, physical touch and concurrent clients. Use a separate test place or dedicated isolated runner that stops on setup failure.

### Wins collection before Phase 4

- [x] Replace KO payouts with individual stage claims. Walk onto one side pad to bank its amount and restart the run.
- [x] Verify legacy saves, continuation, failure, rejoin, gates, duplicate prevention and spawn return in isolated solo play.

### Phase 3 rebirths

- [x] Show cost, permanent rate, next unlock and reset summary with explicit confirm and cancel.
- [x] Validate count, cost, combat and save outcome. Clear Strength and stages, restore spawn and retain permanent data.
- [x] Exercise isolated progression, failed writes, duplicate requests, gate reset, training gains and rejoin.
- [ ] Later QA should cover physical touch and interruption during a datastore response.

### Phase 2 corrections

- [x] Space stages 40 studs apart, enforce personal gates and verify unlock, bypass and rejoin.
- [x] Clear the middle lane, lock training stance, animate hits and test desktop exit, death and combat cleanup.
- [ ] Verify touch exit and shared bags with multiple players when authorized.

### Phase 2 bridge

- [x] Add 15 voluntary challenges, crowned bosses, server combat scaling, sequential clears and replay Wins.
- [x] Check isolated rejoin, reward totals, forfeit, invalid requests and transaction retries.
- [ ] Check normal-health balance across all opponents, touch prompts, 3D effects on devices and concurrent ring contention when authorized.

### Phase 1 corrections

- [x] Align Stage 1 with the junction and verify all stage positions and boss widths.
- [x] Cluster eight bags and replace training input with server zones. Test automatic gains, exits, gates, switching, combat and death.

Producer approved all seven phases on 2026-12-30. Codex starts with [Phase 1](GAME_DESIGN.md#phase-1-training-academy). Publishing requires separate approval.

1. Build the academy, three rings, eight bags and Strength system.
2. Add the 15 NPC stages and server-awarded Wins.
3. Add rebirths, permanent linear bonuses and stage resets.
4. Add glove purchases and power-specific finishers.
5. Add eggs, pet ownership and three equipped slots.
6. Balance PvP and implement leaderboards.
7. Review monetization, polish and run release tests.

### Phase 1 acceptance

- [x] Verify the place and preserve a current backup. Build a reversible academy layout with the full stage lane, accessible training and three working rings.
- [x] Replace ten-ring assumptions in Matches including allocation, rotation and pad polling. Verify all three rings, full capacity, disconnect, reuse and Coach Bonk.
- [x] Implement server-owned Strength. Validate range, unlock, player state and cadence across bags. Reject forged gains and training during combat. Test shared use and touch controls.
- [x] In isolated profiles check 10 idle seconds = 10 Strength and 10 Basic hits over those seconds = 30 total. At one rebirth, an Iron hit adds 8. At seven, Celestial adds 2,048. Test one below and at each unlock using fixtures.
- [x] Verify rejoin and old profile defaults, preserve cash and unlocks, and check respawning cannot duplicate ticks. Record screenshots, test evidence and open risks in PROGRESS.md.

Verification used solo Studio, virtual touch and isolated fixtures. See [evidence and limitations](PROGRESS.md#2026-12-30--phase-1-academy).

## 3D impact pass

- [x] Codex · Replace the HUD impact frames in Controller with [world-space effects](GAME_DESIGN.md#3d-slap-effects). Start with Aurora and Solar, then Nova and the shared hit. Use the existing server result and render locally once per hit. Keep temporary geometry noncolliding and clear it on interruption.
- [ ] Film each effect from front and side. Move the camera during the burst to verify depth and occlusion. Check both swing directions, blocks, perfect hits and misses. Verify damage and next prompt stay readable.
- [ ] Compare phone frame times before and after with two active rings. Reduce secondary particles first on low graphics. Verify both clients see the correct glove and no effects survive rematches.

## Full glove redesign

- [x] Build shared 3D models for the eight crate IDs and Nova, wire Legendary impacts and capture a staged comparison.
- [x] Check both weld targets and preview part counts in solo Studio.
- [ ] Verify ownership through real Equip requests, Snap motion, mobile fit and simultaneous rings before sign-off.

Producer approved the full roster on 2026-12-30. Codex owns Studio implementation and testing in the order below. Apply the [art directions](GAME_DESIGN.md#existing-glove-redesign) and [verification checklist](#glove-design-standard) to each batch. Publishing requires separate approval.

- [ ] First build Aurora and Solar Flare as complete 3D gloves with matching inventory previews and signature impacts. Capture both beside Peppermint at match distance.
- [ ] Next build Glacier and Plasma, then Evergreen and Nitro, then Polar Ice and Asphalt.
- [ ] Redesign Cosmic Gauntlet and verify its existing grant requirements and Cosmic Snap interaction.
- [ ] Check Peppermint’s final orientation and the default practice glove fit. Verify existing owners can equip every redesigned item using its original ID. Record asset IDs, screenshots and test results per glove in [PROGRESS.md](PROGRESS.md).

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

## 2026-12-30 · Legendary walking trails

- [x] Exercise all ten gloves in shortened practice matches, including Cosmic Snap, and check Legendary-only walking trails.
- [ ] Review full-length PvP animation and trail visibility from another client.

## 2026-12-30 · Extended glove effects

- [x] Lengthen trails and impacts, add themed particles and extend effects to Cosmic Gauntlet. Test in solo Studio.
