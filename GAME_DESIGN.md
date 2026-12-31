# Slap Showdown

## Approved simulator direction

### 2026-12-31 · Blue gym and glove gallery

The front row displays Starter, Thunder Palm, Inferno Fist, Frostbite and Elastic Hand. The raised row displays Gravity Breaker, Solar Emperor, Meteor Palm, Timebreaker and Celestial Gauntlet. Inspect opens the matching preview. Purchases require confirmation. Starter switches to the free 1× default. The full catalog still includes Nightfall and Void Crusher.

### 2026-12-31 · Phase 4.5 academy HUD

Shop opens cash crates. Gloves opens the Wins catalog. Settings toggles compact mode. Progress moves above the phone jump area and training displays total gain with a jump hint.

The producer approved a seven-phase transition on 2026-12-30. The [roadmap](TASKS.md#simulator-roadmap) tracks delivery. The match and economy sections below describe the existing game during development.

### Phase 1 training academy

Training columns sit at X −44.8 and −17.2 around an 11-stud marked aisle. Basic starts on the left. Tiers advance across each pair toward the back. Enter an unlocked circle to face the bag and lock into range. Each server hit drives the avatar’s shoulder and bag recoil. Jump or tap Jump to Exit to land outside the circle. Combat and death end training.

Spawn facing a long, continuous challenge path. Reserve 15 numbered opponent positions with wider arenas at 5, 10 and 15. Place Basic within a few steps on the left, followed by the seven advanced bags. Put three PvP rings on the right, clear of through traffic. Keep Coach Bonk accessible. Reserve space near spawn for gloves, eggs and rebirths. Show Strength, the current gain and each bag’s unlock requirement on desktop and touch.

| Minimum rebirths | Bag | Active multiplier |
| ---: | --- | ---: |
| 0 | Basic | 2× |
| 1 | Iron | 4× |
| 2 | Steel | 8× |
| 3 | Magma | 16× |
| 4 | Thunder | 32× |
| 5 | Plasma | 64× |
| 6 | Void | 128× |
| 7 | Celestial | 256× |

Gain 1 Strength per second online. Each valid slap adds the bag multiplier in Strength. Both gains scale by (1 + rebirths) × glove multiplier × (1 + sum of equipped pet bonuses). Start at zero rebirths with neutral gear bonuses. Preserve fractional gains. Several players can share a bag. Each hit should move the bag away from contact, show the earned amount and spring back.

Stage 1 sits at the lobby edge. The bridge continues outward through Stage 15. Eight colored training circles form two columns near spawn. Stand inside an unlocked circle to train automatically on all devices. The server checks the grounded living character against the marked radius and allows one hit per second across all bags. Leaving, sitting, death and combat stop active gains. Passive Strength continues. Strength saves in batches every 30 seconds and on exit. A new player earns 30 Strength in ten seconds at Basic.

### Later progression

#### Phase 2 bridge challenges

Stage 1 starts at Z −182. Each subsequent stage is 40 studs farther out. A translucent red wall halfway to the next stage disappears individually on a saved clear. The server returns bypassing players six studs before the first locked wall. Finish a fight six studs before its opponent.

Use the Challenge prompt to enter an available ring. A first clear unlocks the next opponent. A victory opens its side pad without paying Wins. Walk past to continue or step onto any earned pad to bank only its listed amount. A cashout returns you to spawn and clears all gates and claims for the next run. Repeated victories on one stage do not stack. Legacy paid clears retain traversal access but require a fresh victory for pad eligibility. Rebirth discards uncollected claims. Stage fights grant no cash. Strength at entry divided by the recommendation gives ratio r. Multiply incoming base damage by clamp(1.6 − 0.6r, 0.55, 1.6) and outgoing by clamp(0.4 + 0.6r, 0.4, 2), round, then apply timed defense. PvP and Coach Bonk retain their own rules.

| Stage | Opponent | Recommended Strength | Wins |
| ---: | --- | ---: | ---: |
| 1 | Toast Toby | 25 | 1 |
| 2 | Mint Mira | 60 | 2 |
| 3 | Zip Zane | 110 | 3 |
| 4 | Berry Bea | 180 | 4 |
| 5 | Baron Brass (boss) | 300 | 8 |
| 6 | Ice Ivy | 450 | 10 |
| 7 | Lime Lou | 650 | 12 |
| 8 | Flare Finn | 900 | 15 |
| 9 | Violet Vee | 1200 | 18 |
| 10 | Duke Dynamo (boss) | 1600 | 30 |
| 11 | Jet Jade | 2100 | 35 |
| 12 | Ruby Rush | 2700 | 40 |
| 13 | Solar Sid | 3400 | 50 |
| 14 | Echo Ember | 4200 | 60 |
| 15 | Queen Quake (boss) | 5200 | 100 |

#### Phase 3 rebirths

Open Rebirth under Shop. Review the reset, then confirm or cancel. At n rebirths the cost is 2,000 × (n + 1) × 2^min(n, 7) Strength. The first two thresholds are 2,000 and 8,000. All Strength resets, including surplus. Stage clears reset and gates relock. Return to spawn outside training. Keep Wins, cash, inventory and bag access. Permanent passive and active gain multiplier is 1 + n. Each of the first seven rebirths opens the next bag through Celestial. Combat prevents rebirth.

#### Phase 4 power gloves

Open Wins Shop in the lobby to inspect a rotating 3D preview, confirm a purchase, equip owned power gloves or remove one. A purchase equips the glove. Ownership and selection persist. The multiplier applies once to passive and active training and stacks multiplicatively with rebirths. Combat damage stays unchanged. The equipped power determines the cosmetic finisher on a server-confirmed KO. Meteor launches a client-only double along a 460-stud arc.

| Glove | Wins | Training | Finisher |
| --- | ---: | ---: | --- |
| Thunder Palm | 5 | 1.5× | Lightning strike |
| Inferno Fist | 15 | 2× | Fire blast |
| Frostbite | 30 | 3× | Ice prison |
| Elastic Hand | 50 | 4× | Slingshot |
| Gravity Breaker | 80 | 5× | Crater drive |
| Nightfall | 120 | 7× | Shadow barrage |
| Solar Emperor | 180 | 10× | Miniature sun |
| Void Crusher | 250 | 15× | Vortex |
| Meteor Palm | 350 | 20× | Orbital launch |
| Timebreaker | 500 | 30× | Stopped clock |
| Celestial Gauntlet | 750 | 50× | Reality fracture |

#### Later roadmap

Defeat 15 increasingly powerful NPCs for Wins, with bosses every fifth stage. Show recommended Strength and allow early challenges. Keep timed attack and defense. Rebirth resets Strength and stage progress while preserving Wins, unlocked gear and pets. Rebirth bonuses increase linearly forever.

Spend Wins on original superpowered gloves with matching finishers, starting with a physical power glove that launches the defeated opponent across the map. Keep the launch cosmetic and contained to the match. Equip up to three pets from eggs purchased with Wins. Preserve existing inventories and cash separately. Prices, stage curves, rebirth costs and premium offers need balance testing.

Studio inspection confirmed timing, rewards, crate weights and music settings. Player experience still needs a [multiplayer check](TASKS.md).

## Match loop

Players spawn facing the academy lane with Basic on the left and three PvP rings on the right. Two distinct players take opposite pads in the same ring and compete with their own avatars. Coach Bonk provides solo practice.

Each contestant starts at 100 HP. Randomly select the first attacker. Both players have 10 seconds to time their respective attack and defense by tapping or pressing Space. Resolve damage on the server, then swap roles until knockout. Announce the winner and return players to the lobby.

| Randomized meter zone | Attack share | Attack damage | Defense reduction |
| --- | ---: | ---: | ---: |
| Red | 30% | 10 weak | 0% |
| Yellow | 60% | 20 good | 20% |
| Green | 10% | 30 perfect | 50% |
| Timeout | — | 0 miss | 0% |

The opening defender gets a wider green zone (25%) to offset first move advantage. A perfect attack against perfect defense deals 15 damage. Measure first-attacker win rates before further tuning.

## Presentation and equipment

Show both health bars, turn, countdown, timing and damage. Use exaggerated slap reactions and cartoon knockouts. Lobby music is set to 0.010 and muted in matches. Equipped hit audio lowers the normal hit volume.

Inventory sections are Glove, Finisher and Sound Effect. Special items include Cosmic Gauntlet, Cosmic Snap, Board Breaker and FAAHH. Keep administrative grants separate from crate drops.

## Peppermint prototype

The Executive Producer approved this single-glove prototype on 2026-12-30. Codex can begin implementation and testing in Studio.

Start with Peppermint, the free mitten, so testers can try the full flow without buying a crate. Keep the oversized silhouette readable across the ring. Give the mitten a curved finger pocket, separate thumb, padded palm and stitched cuff. Use broad candy stripes and subtle fabric texture. Check the shape from both fighters’ cameras.

Selecting a glove shows a rotatable 3D preview. Use the same model and colors for the preview, shop thumbnail and equipped hand. Show the name, ownership and equipped state beside the preview. Dragging the model rotates it. Scrolling the list and equipping remain separate actions.

During the swing, a short trail follows the hand. At confirmed contact, a brief burst marks the impact. Scale the burst with attack quality and reserve the strongest effect for perfect timing. A miss has no contact burst. Keep the glove, damage number and defense feedback visible through the effect.

## Glove design standard

Use the imported Peppermint mitten as the quality reference for every new or redesigned glove. Give each glove its own silhouette, materials and detailing. Match Peppermint’s padded volume, distinct thumb, fitted cuff and readable shape at match distance. Use the same 3D asset for combat and the rotatable inventory preview. Check both wrists through the full swing.

### 3D slap effects

The swing trail follows the glove. At confirmed contact, capture the strike position and swing direction in the ring. Let the impact travel independently as the glove pulls back. Use geometry with depth for the main shapes and particles for small details. The defender should briefly hide parts that pass behind them. Keep damage numbers on the HUD.

The shared hit sends a compact spray of tapered streaks along the strike, then a few slower flecks fall away. Legendary and higher gloves and the special Cosmic Gauntlet replace it with a signature recognizable by motion alone.

| Glove | Proposed signature on confirmed contact |
| --- | --- |
| Aurora | Mint and violet ribbons spiral around opposite sides of the struck shoulder. One sweeps forward while the other slips behind, then both rise and unravel into drifting lights. |
| Solar Flare | A hot core flashes at contact. A tilted gold shock ring expands perpendicular to the swing as orange fragments tumble outward, arc down and cool to red. |
| Cosmic Gauntlet | Faceted shards pull inward along two crossing orbits, pause for a beat, then scatter past the strike in a fan of starlight. |

On a defended hit, compress the effect against the guard and deflect debris sideways. A perfect attack adds a delayed second motion to the same burst. Clear the view before the next timing prompt.

Replace the shared spark burst for that hit. Keep attack grade and defense readable through burst intensity. Misses produce no impact. Preserve equipped sounds, timing, damage and rewards. Keep the effect local to the strike and clear of the HUD.

## Existing glove redesign

The producer approved the full roster. Use Peppermint as the finished reference and verify its fit alongside the redesigns. The following art directions are starting points for original 3D models.

| Glove | Shape and material |
| --- | --- |
| Aurora | Sweep raised mint ribbons diagonally over violet satin padding. Carry the curve into a scalloped cuff and echo it in the ribbon impact. |
| Solar Flare | Fan gold panels around a recessed sun on orange leather. Repeat the radial shape in the cuff stitching and impact ring. |
| Glacier | Layer angular blue ice plates over a flexible cyan palm. |
| Plasma | Set curved pink light channels between rounded magenta pads. |
| Evergreen | Overlap pine-green quilted panels above a ribbed knit cuff. |
| Nitro | Sculpt swept red racing pads with a yellow pull tab and contrasting seams. |
| Polar Ice | Pair pale blue insulated padding with a soft white rolled cuff. |
| Asphalt | Use charcoal rubber panels, a treaded palm and reflective edging. |
| Cosmic Gauntlet | Fit articulated metallic plates around the existing cosmic details and preserve finger movement during Cosmic Snap. |

## Economy

Rewards are 150 cash for a PvP win and 60 for a loss, or 75 and 30 in practice. Participation is required. Forfeits pay nothing.

| Crate | Cost | Drop weights |
| --- | ---: | --- |
| Frost | 100 | Polar Ice 60%, Evergreen 27%, Glacier 10%, Aurora 3% |
| Voltage | 200 | Asphalt 40%, Nitro 35%, Plasma 20%, Solar Flare 5% |

A scrolling reel reveals the glove. Duplicates refund half the crate price.

## Persistence

Cash and item ownership, including the free Peppermint claim, persist across sessions. Studio uses SlapCollection_Studio_v1 and requires API access. Live servers retain SlapCollection_v1. Equipment selection is session-specific. Participating players earn rewards at knockout before the finisher plays.

## 2026-12-30 · Legendary walking trails

Aurora, Solar Flare and Cosmic Gauntlet leave five-color trails for up to 0.68 seconds or 11 studs. Cosmic Gauntlet is an explicit special item exception. Trails stop at idle and clear on anchoring. Their swings inherit the palette. Confirmed hits produce rising ribbons, a sunburst or crossing orbits with six colored stars respectively. Shared sparks fade over 0.62 seconds. Misses produce no contact effect.
