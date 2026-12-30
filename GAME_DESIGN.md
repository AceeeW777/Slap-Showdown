# Slap Showdown

Working design from prior development sessions. See [verification status](PROGRESS.md) before treating values as current.

## Match loop

Players spawn between two facing rows of five outdoor rings on a Christmas island. Two distinct players take opposite pads in the same ring and compete with their own avatars. Coach Bonk provides solo practice.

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

## Economy

Prior reward values are 150 cash for a PvP win and 60 for a loss, or 75 and 30 in practice. Participation is required. Forfeits pay nothing.

| Crate | Cost | Reported drop weights |
| --- | ---: | --- |
| Frost | 100 | Polar Ice 60%, Evergreen 27%, Glacier 10%, Aurora 3% |
| Voltage | 200 | Asphalt 40%, Nitro 35%, Plasma 20%, Solar Flare 5% |

A scrolling reel reveals the glove. Duplicates refund half the crate price.
