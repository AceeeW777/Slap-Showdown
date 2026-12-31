# Issue register

### 2026-12-31 · Blue gym and glove gallery

The front signs obscured raised gloves from a low approach. Raised the deck from six to ten studs and extended both staircases. Verified both arrivals at root height 13.06 and confirmed all ten silhouettes in the gallery capture.

### 2026-12-31 · Phase 4.5 academy HUD

Replaced an unsupported Rebirth glyph. Desktop Coach and music worked after adjusting layers. Recheck both on a physical phone.

## SS-009 · Phase 4 verification

Meteor initially errored on vector construction. Corrected the constructor calls and observed a full Coach KO and visual travel. The floating distance label was missing in a replay capture. Replaced it with a HUD label. Creation and cleanup passed an Edit fixture, rendered visibility pending. Basic initially gave 42 instead of 45 over ten seconds at 1.5×. Preserving fractional frame overshoot gave 45 on retest.

## SS-008 · Legacy payout regression check

Load an old profile with a paid clear and walk onto its pad. No second award occurred. Stage travel remained available. Repeated callback and claim checks awarded only once. The floating label was difficult to read in the approach view, so pads also display the amount on their surface.

## Phase 3 verification gap

A simulated write failure while training left the profile unchanged. A timeout after a successful remote write remains untested. Rejoin to verify any unconfirmed result. Future QA should interrupt the datastore response and check the saved count, Strength and clears after reconnecting.

## SS-007 · Resolved in unpublished version 61

Walking along the left lane marker could start training. The nearest pad edge now ends at X −11.5, clear of the marker at −5. During testing, initiating Coach Bonk while training also let delayed cleanup unanchor the fighter and end the match. Combat now owns the stance until ring cleanup. Solo retest confirmed anchoring during practice and free movement afterward.

## SS-006 · Stage details obscured, mitigated

Approach Stage 15 from spawn with the camera close behind the avatar. The boss or screen edge could hide world signage. A nearby HUD panel now repeats the stage information. Verified [Queen Quake](StageBoss.jpg) in solo Studio. Touch layout remains unchecked.

## SS-005 · Resolved in Studio version 54

Walking onto the bridge previously reached Stage 7. Stage 1 now occupies the junction. Verified the sequence and wider boss reservations.

Prior reports below have recorded fixes. Current build verification is pending.

| ID | Reported behavior | Regression check | Status |
| --- | --- | --- | --- |
| SS-001 | Friend could not see inventory HUD | Join as a non-owner with no special items. Open all tabs before and after a match and respawn. | Prior non-owner check passed. Recheck with a second account. |
| SS-002 | Sand overlapped ring surfaces and flickered | Walk each ring perimeter and approach at low camera angles. Check that the deck stays visible and movement remains smooth. | Geometry adjustment previously recorded. Recheck all ten rings. |

First-attacker advantage is a balance question tracked in [TASKS.md](TASKS.md). Save reliability across accounts is an open test, with no confirmed failure recorded here.

For new reports include build, device, role, steps, expected and observed behavior, impact, fix and retest outcome. Omit private player information.

## Phase 2 findings

SS-003 · Studio previously reset cash on every join and the free mitten was session-only. Fixed by isolated persistent storage and a server grant. Verified across restarts.

SS-004 · Open. After one scripted Frost purchase the first restart showed another 100 cash spent and a second glove. Four saved operations were present. The trigger for the additional purchase is unknown. Repeat with controlled client input and record purchase requests. Later restarts preserved the expected balances.
