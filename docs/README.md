<!-- markdownlint-disable MD033 -->

<p align="center">
    <img src="./logo_kolmiabv_ca.png" width="320" alt="Logo">
</p>

<h1 align="center">kolmipilot's Assault Breacher Vehicle</h1>
<p align="center">
    <a href="https://github.com/kolmipilot/kolmiabv/releases/latest">
        <img src="https://img.shields.io/badge/Version-TMP_VERSION-blue?style=flat-square" alt="kolmipilot's Assault Breacher Vehicle Version">
    </a>
    <a href="https://github.com/kolmipilot/kolmiabv/issues">
        <img src="https://img.shields.io/github/issues-raw/kolmipilot/kolmiabv.svg?style=flat-square&label=Issues" alt="kolmipilot's Assault Breacher Vehicle Issues">
    </a>
    <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3865303015">
        <img src="https://img.shields.io/steam/downloads/3865303015.svg?style=flat-square&label=Downloads" alt="kolmipilot's Assault Breacher Vehicle Downloads">
    </a>
    <a href="https://github.com/kolmipilot/kolmiabv/blob/main/LICENSE.md">
        <img src="https://files.bistudio.com/public/05cc43a8-c3a7-4355-b138-1a6b5a557da8-1" alt="kolmipilot's Assault Breacher Vehicle License">
    </a>
    <br>
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmiabv/hemtt.yml?style=flat-square&label=HEMTT" alt="HEMTT check">
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmiabv/style-check.yml?style=flat-square&label=Validate" alt="Validate tools">
</p>

<p align="center">
    <b>Requires <a href="https://github.com/CBATeam/CBA_A3/releases/latest">CBA A3</a></b>. Works with and without <a href="https://github.com/acemod/ACE3/releases/latest">ACE3</a>
</p>

**kolmipilot's Assault Breacher Vehicle** adds the M1150 Assault Breacher Vehicle to Arma 3, an armoured engineering vehicle on an Abrams chassis. A crew of two opens a lane through a minefield under fire and marks it for the vehicles behind.

The vehicle is also part of [kolmipilot's Combat Engineering Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3865304707), a pack of three vehicles. You need either the pack or this mod, not both.

## Features

* **Mine plow:** Clears buried mines in a 4.6 m wide strip in front of the vehicle. It shows its damage and takes four anti-tank mines before the fifth breaks it.
* **Line charges:** Two rocket-launched charges. Each clears a lane 100 m long and 8 m wide and also destroys fences, walls and wire.
* **Lane marking:** Flags with a light on both sides of the lane, every 10 to 200 m, without a limit.
* **Tracks:** A destroyed track shows as torn until it is repaired. With ACE, four spare tracks are in the cargo.
* **Turret:** Turns 90 degrees to each side with the launchers. The commander's cupola with its .50 cal M2 turns further. Smoke launchers follow the turret.
* **Reactive armour:** 13 groups of tiles. Each stops one shaped charge with a single warhead and is then gone until it is repaired. Tandem warheads go through.
* **Interior:** Modelled places for both crew members, with periscopes that show the real terrain, camera pictures and live status screens.
* **Paint:** Woodland and sand.

## Quick start

1. Place **M1150 ABV** in Eden or Zeus under BLUFOR, NATO, Tanks.
2. Stop short of the minefield. As commander, open the ACE self interaction, or the action menu (mouse wheel) if you play without ACE: **Prepare launcher**, **Fire line charge**, then **Detonate line charge**.
3. As driver or commander, lower the plow and switch the lane marking on in the same menu, then drive the lane.

The [guide](./docs/GUIDE.md) explains every system.

## Known limits

* Tested in single player and with one client on a dedicated server, also when it joins a running mission. Not yet tested with several players at once.
* AI drives the vehicle but does not use the plow or the line charges.
* At full speed the vehicle overshoots a 90 degree turn a little more than a Slammer.

## Building

Install [HEMTT](https://hemtt.dev/installation/index.html) and Arma 3 Tools, then run these commands in the project folder:

```powershell
hemtt check
hemtt build
```

`hemtt check` validates the project. `hemtt build` creates a local test build in `.hemttout/build`.

The vehicle model is not in this repository because of its size. It is only in the release packages on GitHub and Steam.

## Requirements

* **Arma 3:** 2.20 or later, or newer if you use an ACE3 version that asks for it
* **CBA A3:** 3.19.0 or later
* **ACE3:** optional. With it, the functions are in its interaction menu, and its damage, repair and cargo systems work with the vehicle

Everyone on a server needs the mod, and so does the server. The release contains the server key in `keys`.


* [Guide](./docs/GUIDE.md) - How to use the vehicle, settings, and notes for mission makers
* [Changelog](./CHANGELOG.md)
* [Specification](./SPECIFICATION.md) and [open work](./TODO.md)
* For developers: [HEMTT](./docs/skills/hemtt/skill.md), [Arma 3](./docs/skills/arma3/skill.md), [CBA](./docs/skills/cba/skill.md), [ACE3](./docs/skills/ace/skill.md), [template and tools](./docs/TEMPLATE-GUIDE.md)

## Contributing

See the [Contributing Setup & Guidelines](./.github/CONTRIBUTING.md).

## Credits

The vehicle model is derived from ["M1150 ABV Breacher – US Army (WARNO mod)"](https://sketchfab.com/3d-models/m1150-abv-breacher-us-army-warno-mod-5e24a82f057c428882719ef7379de3e8) by [rran81](https://sketchfab.com/rran81). The wheels, tracks, M2, interior and lane flag are kolmipilot's own work.

Based on A3_Mod_Template by WOJTEK885. Includes header files from [CBA_A3](https://github.com/CBATeam/CBA_A3) and development tools derived from [ACE3](https://github.com/acemod/ACE3).

## License

kolmipilot's Assault Breacher Vehicle is licensed under [APL-ND](./LICENSE.md). The model by rran81 is not covered by this license. Some files come from other projects and keep their own licenses, see [Third-party notices](./THIRD-PARTY-NOTICES.md).
