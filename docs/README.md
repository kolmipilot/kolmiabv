<!-- markdownlint-disable MD033 -->

<h1 align="center">kolmipilot's Assault Breacher Vehicle</h1>
<p align="center">
    <a href="https://github.com/kolmipilot/kolmiabv/releases/latest">
        <img src="https://img.shields.io/badge/Version-TMP_VERSION-blue?style=flat-square" alt="kolmipilot's Assault Breacher Vehicle Version">
    </a>
    <a href="https://github.com/kolmipilot/kolmiabv/issues">
        <img src="https://img.shields.io/github/issues-raw/kolmipilot/kolmiabv.svg?style=flat-square&label=Issues" alt="kolmipilot's Assault Breacher Vehicle Issues">
    </a>
    <!-- Enable after the first Steam Workshop upload and replace TMP_MOD_ID:
    <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=TMP_MOD_ID">
        <img src="https://img.shields.io/steam/downloads/TMP_MOD_ID.svg?style=flat-square&label=Downloads" alt="kolmipilot's Assault Breacher Vehicle Downloads">
    </a>
    -->
    <a href="https://github.com/kolmipilot/kolmiabv/blob/master/LICENSE.md">
        <img src="https://files.bistudio.com/public/05cc43a8-c3a7-4355-b138-1a6b5a557da8-1" alt="kolmipilot's Assault Breacher Vehicle License">
    </a>
    <br>
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmiabv/hemtt.yml?style=flat-square&label=HEMTT" alt="HEMTT check">
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmiabv/style-check.yml?style=flat-square&label=Validate" alt="Validate tools">
</p>

<p align="center">
    <b>Requires the latest version of <a href="https://github.com/CBATeam/CBA_A3/releases/latest">CBA A3</a></b>
</p>

**kolmipilot's Assault Breacher Vehicle** (KOLMIABV) is an Arma 3 mod in early development. Its goal is to add an Assault Breacher Vehicle, an armoured engineering vehicle that clears lanes through minefields and obstacles.

> [!IMPORTANT]
> The mod contains a drivable M1150 ABV with a turning turret, a .50 cal M2, reactive armour, a mine plow, line charges and lane marking flags. These have been tested in game in single player and only partly in multiplayer, and there is no public release yet.

## Current State

* **Framework:** Main and common addons, with CBA versioning and function registration.
* **Vehicle:** Drivable and working in game. The model, textures and balance are still being refined.
* **Public release:** None.

## Features

These features are in the mod and planned for the first release:

* **Breacher vehicle:** A drivable tracked vehicle modelled on the US M1150, with its own 3D model, a turning turret, a .50 cal M2 and reactive armour.
* **Paint schemes:** Woodland and sand. The sand version is a separate vehicle, and the paint can also be changed in Eden.
* **Mine plow:** A front plow that clears mines from the vehicle's path.
* **Line charges:** Rocket-launched explosive line charges that clear a lane ahead of the vehicle. The launcher hatch opens before firing, and the charge also clears fences, walls and wire along the lane.
* **Lane marking:** Flags that show the cleared lane to following vehicles. The spacing can be set to 10, 20, 50, 100 or 200 m in the ACE menu.

**Still open:** Whether ACE3 will be required, optional or not used.

## Requirements

* **Arma 3:** 2.20 or later
* **CBA A3:** 3.19.0 or later

## Documentation

* [HEMTT Guidelines](./docs/skills/hemtt/skill.md) - Checking, building and releasing the mod
* [Arma 3 Guidelines](./docs/skills/arma3/skill.md) - SQF, configuration and engine integration
* [CBA Guidelines](./docs/skills/cba/skill.md) - Events, settings and keybindings
* [ACE3 Guidelines](./docs/skills/ace/skill.md) - Coding standards and ACE3 integration
* [Template Guide](./docs/TEMPLATE-GUIDE.md) - Project template, tools and versioning

## Building

Install [HEMTT](https://hemtt.dev/installation/index.html), then run these commands in the project folder:

```powershell
hemtt check
hemtt build
```

`hemtt check` validates the project. `hemtt build` creates a local test build in `.hemttout/build`.

## Contributing

For new contributors, see the [Contributing Setup & Guidelines](./.github/CONTRIBUTING.md).

## Credits

The vehicle model is derived from ["M1150 ABV Breacher – US Army (WARNO mod)"](https://sketchfab.com/3d-models/m1150-abv-breacher-us-army-warno-mod-5e24a82f057c428882719ef7379de3e8) by [rran81](https://sketchfab.com/rran81), used with the author's permission. It is not covered by this repository's license.

Based on A3_Mod_Template by WOJTEK885. Includes header files from [CBA_A3](https://github.com/CBATeam/CBA_A3) and development tools derived from [ACE3](https://github.com/acemod/ACE3).

## License

kolmipilot's Assault Breacher Vehicle is licensed under [APL-ND](./LICENSE.md). Some files come from other projects and keep their own licenses, see [Third-party notices](./THIRD-PARTY-NOTICES.md).
