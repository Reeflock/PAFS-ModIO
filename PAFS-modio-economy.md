# PAFS mod.io economy and vendor distribution

These are the fixed Balanced settings for PAFS 1.1.0. Prices are final checkout prices and stay the same at every eligible vendor, regardless of Street Cred. Vendors stock Tier 2 skill shards.

## Balanced economy

| Item | Price per unit | Effect per unit | Progression cap | Stock per eligible vendor |
| --- | ---: | --- | --- | ---: |
| Perk Point Shard | €$20,000 | +1 perk point | No PAFS cap | 60 at every merchant |
| Attribute Point Shard | €$30,000 | +1 attribute point | No PAFS cap | 60 at every merchant |
| Cyberware Capacity Shard | €$25,000 | +5 cyberware capacity | Game's Humanity cap, with a fallback of 450 | 10 |
| Cyberware RAM Shard | €$35,000 | +1 max RAM | 50 RAM | 5 |
| Permanent Health Food | €$15,000 | +7 max health | Uncapped | 10 per restock |
| **Tier 2 Skill Shard** | **€$12,000** | **+1,000 skill XP** | Level 60 per skill | **10 per stocked skill** |

Vendors stop selling capacity, RAM, or skill shards once the player reaches the corresponding cap. The shop and checkout limit purchases to the number of shards the player can still use.

## Specialized vendor distribution

| Merchant | Perk & Attribute | Capacity | RAM | Health Food | Tier 2 skill shards |
| --- | :---: | :---: | :---: | :---: | --- |
| Ripperdocs | ✓ | ✓ | — | — | Solo, Shinobi |
| Gunsmiths & firearms vendors, including Wilson | ✓ | — | — | — | Solo, Shinobi, Engineer, Headhunter |
| Melee trainers, including Coach Fred | ✓ | — | — | — | Solo, Shinobi |
| Netrunners & tech stores | ✓ | — | ✓ | — | Engineer, Netrunner |
| Junk shops, kiosks & markets | ✓ | — | — | — | Engineer |
| All pharmacies & medpoints | ✓ | — | — | ✓ | Solo |
| Selected food vendors in Night City, the Badlands, and Dogtown | ✓ | — | — | ✓ | — |
| Ordinary food stalls, diners & bars | ✓ | — | — | — | — |
| Clothing stores & other merchants | ✓ | — | — | — | — |
| Michał Kiciński, Dogtown Stadium | ✓ | ✓ | ✓ | — | All five skills |

Drop Points, vending machines, and Glamdocs are excluded.

The selected food vendors are recorded in the native JSON. The base-game list covers one outlet in each Night City district and one in the Badlands. Dogtown has three selected outlets, including Stadium food vendor 01.

When a shop first loads, PAFS checks its saved stock and can restore missing stacks after the mod is re-enabled. PAFS tracks sold-out items so they stay depleted until the vendor's normal restock.
