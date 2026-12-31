# Development handoff

### 2026-12-31 · Blue gym and glove gallery

Verified place 76374067063987 and universe 10796872547. Restore Team Create 79 for the complete pre-change layout. Unpublished 81 includes the new gym and gallery. Install the three matching scripts and run assets/BuildBlueGym.luau once against the pre-change layout. Existing training hierarchy retained. Four overlapping beacon and pylon parts moved to the gym edge. No HUD redesign or wider environment work.

[Eight bays](BlueGym.jpg) · [Basic in play](GymTraining.jpg) · [Ten glove stands](GloveGallery.jpg) · [Eye-level approach](GalleryView.jpg)

Solo checked all eight zones at zero rebirths, Basic auto-lock, shoulder rotation, bag displacement and Space release. Rule checks for each tier at its minimum and below where applicable passed. Walked the center aisle and both stairs. Starter and Thunder prompts opened the existing preview. Closing Thunder left Wins unchanged. An isolated in-memory fixture used the purchase handler and server transaction logic to check cancel, purchase, remove, equip, duplicates, unowned equip and insufficient funds. No persistent purchases. Studio Strength accrued normally. Higher tiers were not physically trained with unlocked profiles. Physical phone, shared sessions and persistence of new purchases remain unverified. Await producer review.

### 2026-12-31 · Phase 4.5 academy HUD

Verified place 76374067063987 and universe 10796872547. Version 75 rollback, 77 unpublished. [Desktop](HUDDesktop.jpg), [phone](HUDPhone.jpg), [combat](HUDCombat.jpg), [inventory](HUDInventory.jpg), [cash shop](HUDShop.jpg), [power preview](HUDGloves.jpg), [rebirth](HUDRebirth.jpg). Desktop solo checked Basic, music mute and Coach. Landscape iPhone 13 simulation checked controls, menus, compact mode and cancel. Reverted device to default. Normal Studio Strength accrued during play. No spend or reset. Physical touch and portrait unverified.

## 2026-12-31 · Phase 4 power gloves

Verified place 76374067063987 and universe 10796872547. Team Create rollback 70 contains BeforePowerGloves. Use unpublished 73. Normal Studio store and 100 HP verified. Checked nine script lengths against the local source allowing for trailing newlines.

Isolated solo profile with 400 Wins bought [Meteor Palm](MeteorShop.jpg) through the confirmation UI for 350. Unowned equip, insufficient funds, simulated failed writes and duplicate purchase did not debit Wins. Rejoin restored Meteor and 50 Wins. [Full-health Coach knockout](MeteorTest.jpg) measured 331 studs of visual travel over 1.5 seconds. [Launch replay](MeteorFlight.jpg) used a dummy. The ten other designs ran through 20 isolated client hit and KO events with zero remaining effect folders. Later timing and HUD refinements still need in-match review. A temporary Edit fixture verified creation and removal of the replacement distance HUD, not its rendered appearance.

Thunder passive gained 4.5 in three seconds and Basic gained 45 in ten after cadence correction. Meteor Basic gained 180 in three seconds. Equipping existing gear removed the power bonus. Two purchased gloves and the selected glove survived rejoining. The final QA helper failed to isolate a brief solo start after automatic review rejected rewriting Economy. Stopped immediately after tool return. Possible passive Strength on the normal Studio profile. Do not use that helper again. No production publication, independent multiplayer or Phase 5 work.

Next verify remaining glove purchases and full matches, touch layout, both wrists, spectators and distance HUD visibility in an isolated environment.

## 2026-12-31 · Optional Wins collection

Verified place 76374067063987 and universe 10796872547. Team Create rollback 67 and unpublished version 69. Run assets/AddWinsPads.luau once after ExpandBridge on a fresh build. All 15 pads verified at X 15 and five studs beyond the opponent. [Stage 3 approach](WinsPad.jpg).

Isolated solo legacy profile started with one paid clear and 40 Wins. Stage 1 pad refused payment. Timed fights with scripted meter input cleared 2 and 3. Walked past 2 without payment. Forced write failure at 3 preserved both claims across rejoin. Walking onto 3 then gave 43 total, zero clears and zero claims, all 14 gates closed and lobby return. Strength continued growing. Two rebirths, cash and inventory flag survived. Repeated entry, bypass and another rejoin confirmed no extra payout. A fixture repeated the update callback and collection with a single award. Normal datastore restored. Mobile readability, concurrent servers and ambiguous network timeouts remain unchecked. Pause for producer review.

## 2026-12-30 · Phase 3 rebirths

Verified place 76374067063987 and universe 10796872547. Team Create rollback 62 includes ServerStorage.BeforeRebirth. Unpublished version 64 matches all four edited scripts. Test profile seeding and failure injection removed. Normal Studio store restored.

Solo isolated checks used synthetic balances. [Confirmation](RebirthPanel.jpg) from Basic reset Strength and four clears to zero, released the stance, returned to spawn and closed gates. Wins, cash and an inventory flag survived. [Iron](IronRebirth.jpg) gained 30 in 3 seconds. Cancel closed the panel. Insufficient, stale, in-match and simulated failed writes did not reset the profile. Three concurrent requests at the second threshold produced one reset. [Rejoin](RebirthRejoin.jpg) kept two rebirths, 3×, zero clears, retained balances and a 24,000 next cost. Steel gained 81 in 3 seconds. Rule checks covered all bag tiers at counts 0–9 and the exponent cap. Later tiers were not played end to end.

Review before any further phase. Physical touch, simultaneous servers, ambiguous network timeouts and multiplayer were not tested. No publishing.

## 2026-12-30 · Bridge gates and bag controls

Unpublished Studio version 61. Rollback version 59 includes ServerStorage.BeforeBridgeGates. Run assets/ExpandBridge.luau once on the old academy before starting the revised scripts. Verified all 15 centers at Z −182 through −742 and 14 gates. Isolated solo E challenge with automated timed inputs cleared Stage 1 and returned to −176. Gate 1 became invisible and noncolliding while [Gate 2 remained closed](GateLocked.jpg). Rejoin preserved both states. Bypass attempts at Z −710 before the win and −742 after rejoin returned to −196 and −236.

[Basic lock](BagLock.jpg) gave +30 in ten seconds. Measured shoulder movement up to 1.79 radians and bag movement of 1.05 studs. Space exited outside the circle. Iron stayed unlocked for movement at zero rebirths and gave no lock. Death released the avatar. Coach handoff retest kept the fighter anchored and restored rotation and movement after forfeit. Normal datastore restored. Check touch jumping, simultaneous users and different avatar sizes later. Await producer review.

## 2026-12-30 · Phase 2 bridge

Verified place 76374067063987 and universe 10796872547. Team Create 55 contains ServerStorage.BeforeStageChallenges for rollback. Use 58 for the unpublished build. Avoid intermediate QA versions. All four changed scripts matched Edit source. Temporary test controls were removed and the regular Studio datastore restored.

Solo isolated tests included a [full-health Stage 1](StageFight.jpg) with scripted timing inputs, followed by accelerated 1 HP opponents for stages 2–15. First clears yielded 388 Wins. Stage 15 replay reached 488. Forfeit and an actual timed-out loss after rejoining left 488 Wins, 15 clears and zero cash. Returned to Z −470 with InMatch false. E launched the final boss below recommended Strength. Distance and skip attempts did not start combat. A transaction fixture exercised duplicate application, legacy cash and inventory, invalid progression and failed writes. [Initial sign obstruction](StageLane.jpg) led to the [nearby HUD](StageBoss.jpg).

Next check normal-health pacing throughout, mobile prompts, effects and ring contention. Multiplayer excluded. No publication.

## 2026-12-30 · Academy corrections

Unpublished version 54. [Spawn](ZoneSpawn.jpg) and [bridge](ZoneBridge.jpg) checked in solo Studio. Stage 1 sits at Z −182. All 15 positions checked at 21-stud spacing, bosses at 5, 10 and 15. Pads are 11 studs across with 14-stud center spacing. Isolated Basic gave +30 in 10 seconds without input. Exit and locked Iron each gave only +3 in 3 seconds. At one rebirth Iron gave +20 in 2 seconds, Basic +12 in 2 seconds and combat +4 in 2 seconds. Death gave only +2 in 2 seconds at zero rebirths. No training button. Normal datastore restored. Independent multiplayer was excluded.

## 2026-12-30 · Phase 1 academy

Verified place 76374067063987 and universe 10796872547. Pre-edit Team Create version 50 is the full rollback point. ServerStorage.ArenaBeforeAcademy holds the original ten rings and island. Version 52 contains the unpublished [academy](Academy.jpg). The builder in assets/BuildAcademy.luau expects the pre-academy arena and creates ReplicatedStorage.Showdown.Train. Restore version 50 as a whole for the old layout and scripts.

Isolated solo Studio checks measured 10 idle Strength in ten seconds, then 10 virtual touch hits and 30 total in ten seconds. A mouse hold registered two hits. The initial client repeat loop missed a hit. Moving the cadence to the server fixed the retest. Forged and distant requests produced no active gain. Respawning preserved one tick per second. A restart loaded 212 stored Strength, 321 cash and Aurora, followed by seven passive ticks. A separate legacy fixture without Strength or rebirth fields loaded zero rebirths, 426 cash and Solar, and began ticking from zero. Verified the normal store was restored.

Coach Bonk started on each ring in sequence. Fixtures using cloned ring geometry, simulated participants and stubbed combat passed capacity, departure and reuse checks. Training fixtures covered shared use, cross-bag cadence, combat exclusion, all unlock boundaries, fractional rate, Iron +8 and Celestial +2048. Independent multiplayer sessions were excluded at producer request. Physical phone layout, network latency and storage outages remain unverified. Stages and future shop locations are reservations only.

## 2026-12-30 · Simulator kickoff

The producer approved the [seven phases](TASKS.md#simulator-roadmap). Phase 1 design and acceptance criteria are ready. Matches currently assumes ten rings in allocation, rotation and pad polling. Codex should first verify the place and back up the current arena before building the academy. The new layout and Strength progression await Studio implementation and testing.

## 2026-12-30 · 3D impact implementation

Matches captures the head position and attack axis at contact. Controller keeps damage on the HUD and runs Impact3D locally. The solo renderer matrix passed 80 cases covering shared, Peppermint, Solar, Aurora and Nova in both directions with each grade and block state. Checked noncolliding geometry, no geometry on misses and final cleanup. [Moving-camera samples](ImpactDepth.jpg) show a staged spherical occluder, not a live opponent. Multiplayer checks stopped at producer request without usable client reports. Temporary test scripts removed and normal reward code verified. Continuous video, phone timings and low graphics comparisons remain outstanding.

## 2026-12-30 · 3D impact direction

Controller currently projects the target onto the HUD and draws the three signature impacts with UI frames. The producer requested more depth and motion. Codex’s [next pass](TASKS.md#3d-impact-pass) starts with Aurora and Solar Flare. Contact alignment and mobile cost await Studio verification.

## 2026-12-30 · Roster implementation

[Staged Studio comparison](GloveComparison.jpg) shows Aurora, Peppermint and Solar at match distance and in preview frames. GloveModels builds the nine redesigns from primitives with no additional uploaded assets. Solo Studio checked both hand welds and preview part counts for Aurora (22), Solar (30), Glacier (9), Plasma (11), Pine (14), Nitro (12), Polar (10), Asphalt (16) and Nova (79). Mitten retained mesh 121819712803639. Test attributes were temporary. Only Aurora and Solar returned signatures. Injected Weak, defended Good, Perfect and Miss events produced three signature frames per glove, zero shared sparks and no surviving frames. Final solo console clean. Still needed are real inventory permissions, Snap and swing checks, two clients, simultaneous rings, mobile, low graphics and grayscale footage and frame timings. Unpublished.

## 2026-12-30 · Full glove redesign approved

Codex can start [the full roster](TASKS.md#full-glove-redesign) with Aurora and Solar Flare. Crates and OwnerCommands identify eight crate gloves plus Cosmic Gauntlet and Peppermint. Peppermint serves as the reference. The nine redesigns await implementation and fit checks.

## 2026-12-30 · Glove standard

The producer selected the imported Peppermint design as the reference for future gloves. Crates lists Aurora and Solar Flare as Legendary. Codex can start the [signature impact prototypes](TASKS.md#glove-design-standard). Phone performance and effect readability remain untested. Peppermint’s final orientation check is still open.

## 2026-12-30 · Glove design handoff

The Executive Producer approved the [Peppermint prototype](TASKS.md#peppermint-prototype). Codex can begin by checking the mesh fit on both fighters, then implement the inventory preview and slap effects. Visual fit and performance remain untested.

Studio Edit inspection found a basic glove part in Fighters, layered 2D art in InventoryView and existing trails and particles in Controller.

## 2026-12-30 · Documentation baseline

The local workspace targets AceeeW777/Slap-Showdown. Read-only Studio MCP inspection confirmed the place, ten rings under Workspace.ShowdownArena.Rings, Christmas scenery and the modules below. No playtest or publication check was performed. The src directory mirrors the Studio hierarchy. Files ending in .server.luau are Scripts, .client.luau are LocalScripts, and plain .luau are ModuleScripts. This is a manual snapshot.

Verified Studio title is Slap'em Up, place ID 76374067063987, universe 10796872547. Recheck both IDs before edits.

## Last recorded implementation

| Explorer location | Responsibilities |
| --- | --- |
| ServerScriptService.Showdown | Matches, Fighters, AdminGear, Economy, OwnerChat and OwnerCommands |
| ReplicatedStorage.Showdown | Timing and Crates modules |
| StarterGui.ShowdownHUD | Controller, InventoryView, ArenaBeat and CommandFeedback |

OwnerChat and OwnerCommands both check the sender’s user ID. Commands are /givecash, /setcash, /giveglove, /givefinisher, /givesound, /giveall and /commands. Targets are me or an exact username in the same server.

Prior session notes describe an isolated Studio rejoin test retaining 368 cash and 13 unlocks. The normal store was recorded as SlapCollection_v1. Temporary sessions cannot establish permanent saves. Cross-account persistence remains unverified.

Studio uses a separate persistent store. Next, use an isolated environment for rejoin checks and complete the [test plan](TASKS.md). See [design](GAME_DESIGN.md), [issue history](BUGS.md) and [milestones](CHANGELOG.md).

## 2026-12-30 · Phase 1 backup

All 13 source files matched Studio editor text at place version 33. The fresh 12:38 export and Slap-Showdown-2026-12-30-1238.rbxl have identical SHA-256 hashes (f2a02395f8673283277fbb1a9c10281ab3e8e09af83210c1ec2bac1a805e9209). The file decoded through its end marker and contains the arena name, ten ring names and all 13 matching scripts. Studio reopening remains untested. Restore by opening a copy in Studio and comparing scripts by Explorer path before making changes. External assets and live player data remain separate.

## 2026-12-30 · Phase 2

An isolated Studio profile restored 373 cash and five unlocks across a server restart. Two simulated rings exercised pad matching, input rejection, knockout, disconnect and reuse of capacity. Confirmed saved payouts of 150 and 60, with no forfeit payout. Mock players could not receive real reward notifications. Final solo startup loaded a separate empty Studio profile without console errors. Test module removed. The phase 1 place backup predates these edits.

## 2026-12-30 · Peppermint Studio prototype

Local fabric union built with assets/Peppermint/BuildPrototype.luau. The local version remains in ServerStorage as PeppermintLocalBackup. Verified both hand welds, four-part fallback, desktop viewport camera, mouse rotation and Equip in solo Studio. Pocket stripes have low contrast. Hit feedback now scales the existing spark burst by grade and defense. No two-client or phone footage, performance comparison or isolated purchase trace yet. No publication.

Prepared assets/Peppermint/Peppermint.glb, a single mesh with 8,952 triangles. Checked GLB header and index bounds. Direct file access worked. Roblox approved model 138816272443379 and mesh 121819712803639. ReplicatedStorage.Showdown.PeppermintPrototype is now the MeshPart. Solo Studio verified stripes, mouse rotation, Equip, and noncolliding left and right hand welds. Corrected imported Z reversal after the test. Restore with white tint and PivotOffset CFrame.new(0,.209803,-.128697)*CFrame.Angles(0,math.pi,0). Retest final orientation in motion. Game unpublished.

## 2026-12-30 · Legendary walking trails

Solo Studio ran ten shortened Coach Bonk matches through Equip and Practice. Temporary ownership attributes, first attack, one HP bot and disabled payouts. Each registered one moving attack hand, active strike trail, recoil event and impact. Aurora and Solar each produced one signature. Nova with Cosmic Snap produced one snap, a temporary thumb weld and 28 dust emitters. No dust remained in the lobby. Sustained movement of 16.5 and 15.6 studs activated Aurora and Solar trails, both off at idle. Eight other gloves had no walking trail. Verified original Matches source restored. Independent clients, phone performance and visual pose quality still need review.

## 2026-12-30 · Extended glove effects

Sustained walking enabled both trail and particles for Aurora, Solar and Nova. All three stopped at idle. Nitro had neither. In solo Studio, injected Perfect events had visible elements at 0.55 seconds and cleared around 1.22 seconds. Three shortened practice matches with payouts off registered swings, recoil and hits. Cosmic Snap fired once with thumb motion and 28 dust emitters. The practice counter tracked only Aurora and Solar bursts. Nova signature selection and display were tested separately. Normal Matches source restored. Phone and independent client checks pending.
