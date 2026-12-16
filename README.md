# Perks & Attributes for Sale for mod.io

Buy Perk Point Shards for **€$20,000** and Attribute Point Shards for **€$30,000** at merchants across Night City and Dogtown. Specialists also sell Tier 2 Skill Shards, Cyberware Capacity Shards, RAM Shards, or Permanent Health Food. See the [prices, stock limits, and vendor table](PAFS-modio-economy.md).

## Playing

Use one edition of PAFS at a time. This edition uses the fixed Balanced economy and runs on the game's native mod support, with zero framework dependencies.

**First load on an existing save.** After enabling PAFS, open the shop normally. If its PAFS stock is missing, skip 24 hours in-game and check again.

Stock recovery after disabling and re-enabling PAFS was tested on Cyberpunk 2077 patch 2.51 on Windows. The 1.1.1 package passed local REDmod validation for Windows, Mac, PlayStation 5, Xbox Series X|S, and Nintendo Switch 2. In-game mod.io delivery and console play are pending verification. The custom Capacity, RAM, and Health Food descriptions are in English. See the [changelog](CHANGELOG.md).

## Build from source

Use PowerShell on Windows with CDPR's REDmod tools and the vanilla script cache for the game version you are testing.

```powershell
.\tools\build-local.ps1 -GameRoot 'C:\Games\Cyberpunk 2077'
```

The build stages the compiled module and JSON tweaks under `build/local-*/r6/c77`. Phantom Liberty vendor data is included when the build detects its archives. Use `-BaseGameOnly` to omit that data or `-BaseScripts` to point at a matching vanilla script blob.

For a local test, exit the game and back up your saves and the installed `r6/c77`. Set aside any previous PAFS files, then copy the staged module and tweaks into the game's `r6/c77`.

This is an unofficial fan mod. The source is available under the [MIT License](LICENSE).
