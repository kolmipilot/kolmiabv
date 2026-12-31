---
title: Specification
status: draft 2, awaiting review
updated: 2026-12-26
tags: [kolmiabv, specification]
---

# kolmipilot's Assault Breacher Vehicle: Specification

This draft becomes the project's source of truth once kolmipilot approves it. Tasks are in [[TODO]].

## How to read this draft

| Mark | Meaning |
|---|---|
| **[Fact]** | Checked against a source listed in section 12, or against the files in this repository. |
| **[Decided]** | Chosen by kolmipilot, with the date. |
| **[Proposed]** | A recommendation. It is not decided until kolmipilot agrees. |
| **[Guess]** | A starting value or belief with no source behind it. Test or confirm it before relying on it. |

Requirements without a mark in sections 4 to 8 are **[Proposed]**.

## 1. Goal

Add a playable vehicle modelled on the US M1150 Assault Breacher Vehicle (ABV) to Arma 3. A two-person crew should be able to open a lane through a minefield under fire and mark it, so that other vehicles can follow.

The intended breach, from start to finish:

1. Stop short of the minefield and fire a line charge across it.
2. Detonate the charge, which clears most mines in the lane.
3. Lower the plow and drive the lane to remove what is left.
4. Drop lane markers along the way.
5. Raise the plow on the far side. Other vehicles follow the markers.

### Not in the first release [Proposed]

- The dozer blade that the real vehicle can carry in place of the plow.
- Remote or unmanned operation.
- AI crews that breach on their own. AI should still be able to drive the vehicle normally.
- Terrain deformation, such as a visible furrow. Whether it is practical is unchecked.

## 2. The real vehicle

| Item | Value | Mark |
|---|---|---|
| Hull | M1A1 Abrams chassis | [Fact] S1 |
| Crew | 2 | [Fact] S1, S2 |
| Weight and length | 72 tons, 12 m | [Fact] S1 |
| Plow | Full width, 4.6 m | [Fact] S1, S2 |
| Line charges | Two launchers, one M58 MICLIC charge each | [Fact] S2 |
| Charge length | 107 m (350 ft), 5 lb of C-4 per foot | [Fact] S3, S4 |
| Lane cleared by one charge | 8 m wide, 100 m long | [Fact] S2, S3, S4 |
| Charge limits | Effective against conventionally fuzed mines | [Fact] S3 |
| If a charge fails | Can be set off by hand with time-delay fuzes | [Fact] S4 |
| Lane marking | Fitted; no figures found | [Fact] S2 |
| Gun | One .50 cal M2 | [Fact] S1, S2 |

Top speed, plowing speed and marker spacing were not found in these sources, so the values below for them are guesses.

## 3. Main choices

### 3.1 Vehicle model: own model from the start

**[Decided] 2026-12-26.** The mod gets its own ABV model from the start. There is no prototype on a vanilla vehicle. Also considered: prototyping on the vanilla CRV-6e Bobcat, staying on a vanilla vehicle, and using another mod's Abrams.

**What follows from it.** Nothing can be tested in game until a model is rigged and exported. The first goal is therefore a rough, untextured model that drives, with a moving plow and named points for the launchers and marker dispensers. Detail and textures come later. [Proposed]

Scripts read animation names, launcher positions and plow width from the vehicle's config (section 8), so replacing the rough model with the detailed one does not change them. [Proposed]

**Where the model comes from.** **[Decided] 2026-12-26.** The model is built from the archives kolmipilot supplied in `models/`. Both contain a complete ABV, not only a hull. [Fact, from inspecting the files]

| | `m1150-abv-breacher-us-army-warno-mod.zip` (GLB) | `m1150-abv.zip` (FBX) |
|---|---|---|
| Triangles | 26,000 | 495,000, of which 376,000 are tracks |
| Parts | Hull, superstructure, plow, 2 tracks and 18 wheels are separate | 4 meshes: hull, superstructure, tracks and one for all running gear |
| Scale | Metres, close to the real size | Centimetres |
| Missing | Interior, crew, a usable driver hatch, separate gun mount, separate launchers | The same, and separate wheels |

The GLB is used because its wheels and plow can be animated and its size suits a game model.

**Licence.** **[Decided] 2026-12-26.** The mod keeps the GLB model, ["M1150 ABV Breacher – US Army (WARNO mod)"](https://sketchfab.com/3d-models/m1150-abv-breacher-us-army-warno-mod-5e24a82f057c428882719ef7379de3e8) by [rran81](https://sketchfab.com/rran81), listed on Sketchfab as Free Standard. kolmipilot reports that its author agreed to this use if credited. That agreement has not been seen by the agent that wrote this. Before release:

- Check that `THIRD-PARTY-NOTICES.md` and the mod's README credit rran81 with the model link.
- Keep a copy of the author's written permission. Sketchfab's standard terms restrict passing a model on in a form others can extract, so the permission should cover publishing the converted model on GitHub and the Workshop.
- State that the model is not covered by this repository's APL-ND licence.

The other archive is [M1150 ABV by Kalibrovshik](https://sketchfab.com/3d-models/m1150-abv-26eaeb6a7dbf498db16e02b1c232de33), CC BY 4.0. It is not used.

**If the model may not be released.** The fallbacks are the CC BY model by Kalibrovshik, modelling one from scratch, or Bohemia's Arma Licensed Data Pack. The pack has Arma 2 tracked vehicles under APL [Fact] S5, and an Abrams is probably among them [Guess]. Bohemia recommends releasing APL-based work under APL [Fact] S6.

### 3.2 Breaching systems: plow, line charges and lane marking

**[Decided] 2026-12-26.** The first release includes all three, built in the order below.

| System | First release | Reason |
|---|---|---|
| Mine plow | Yes, first | It defines the vehicle and is needed to prove a lane after the charge. |
| Line charges | Yes, second | The most distinctive feature, and the one with the most multiplayer risk. |
| Lane marking | Yes, third, kept simple | Little work in its simple form, and it is what makes the lane usable by others. |
| Dozer blade | No, later | Overlaps with the plow and needs its own model and rules. |

### 3.3 ACE3: optional

**[Decided] 2026-12-30:** ACE3 is optional, CBA is required.

- With ACE all functions are in its interaction menu, without it in the action menu of the game. Never in both. Conditions and rights of each seat are the same.
- In the action menu only what can be done now is shown. Firing and detonating stand at its end.
- The damage is the same with ACE vehicle damage, without it and without ACE. The mod works it out itself.
- What only ACE reads in the config stays in the classes themselves. The game ignores it without ACE. In an addon of its own it would make every mission saved with ACE refuse to open without it. [Fact: tested on 2026-12-30.]

## 4. Vehicle

- **V1.** Two crew: a driver and a commander. The commander controls the gun and the line charges.
- **V2.** One .50 cal machine gun, usable from under armour. [Guess: under-armour use is chosen for playability.]
- **V3.** No main gun.
- **V4.** Protection comparable to a vanilla main battle tank.
- **V5.** Damage to the plow and to each launcher is tracked separately where the model allows it.
- **V6.** The model uses the `tankx` simulation, with Fire Geometry, Hit Points and PhysX geometry set up as Bohemia's tank guidelines describe (S7).
- **V7.** Available in Eden and Zeus on the BLUFOR side.
- **V8.** One woodland and one desert texture. Textures are prepared by kolmipilot, as `AGENTS.md` requires.

### What is built [Fact]

Checked in game on 2026-12-26. Open faults are in [[TODO]].

- **Turret.** The superstructure turns 90 degrees to each side and carries the launchers, the commander's cupola, the M2, the sight and the smoke launchers. From there only the cupola with the M2 turns on, up to 175 degrees to each side.
- **Interior.** The driver and the commander each have a compartment with a screen that shows a live camera picture and a status screen with values from the vehicle. The driver's shows speed, engine speed, heading, fuel, damage to the engine and tracks, plow and lane marking. The commander's shows both launchers, the laid charge, plow, lane marking, M2 rounds, smoke, reactive armour and turret direction. The driver sees the real terrain through three periscopes.
- **Driver hatch.** It is a new hatch in the front deck, with a raised ring and three periscopes in front. The source model has one, but it lies under the superstructure, with no room for a head.
- **Gun.** An M2 stands on the commander's hatch. It fires turned in and turned out and elevates from -8 to 45 degrees. A muzzle flash shows only while it fires.
- **Sight.** Turned in, the commander looks through an observation device that turns with the gun, and its view follows the gun's elevation. Turned out, he aims over the gun's own sights. In both cases shots land within 0.06 degrees of the crosshair.
- **Getting in.** ACE shows the get-in actions at the two hatches, in reach from the ground on both sides.
- **Smoke.** Two magazines of two salvos on the turret. The second magazine loads for 60 s, as in vanilla tanks.
- **Reactive armour.** 13 groups of tiles on the turret: three in front, three on each cheek and two on each side. Each is a hit point with an armour simulation from `CfgArmorSimulations`, the engine's own mechanism. The first shaped charge uses a group up; the next one at the same place does full damage. A single warhead is weakened by the tiles, a tandem warhead is not: it does the same damage with and without them, and uses the group up all the same. (Decided by kolmipilot, 2026-12-31.) What counts as tandem is read from the ammunition (`warheadName` of the round or of its jet), not from a list of weapons. In the base game, tandem: RPG-42 with its anti-tank rocket (the RPG-32 of the table), MAAWS with HEAT 75, Vorona HEAT, Titan AT of vehicles and drones that carry the long version. Single: RPG-7, MAAWS with HEAT 55, NLAW, Titan AT from the shoulder and from the tripod, SPG-9 HEAT, DAGR. .50 cal fire does not use a group up. Repairing the vehicle restores the groups.
- **Protection.** (Decided by kolmipilot, 2026-12-30.) The mod works out the hits of its own vehicle, the same with ACE vehicle damage, without it and without ACE. The depth that a round goes through, taken from its config, is compared with the thickness of the plate that was hit. What is left over is the damage, so weapons of other mods work too. The turret takes hits in the turret, the hull hits in front. A hit in the side takes the hull and the track there, in the rear third also the engine. The rear plate and the engine deck take the engine first. A mine at the working plow takes the plow instead of the hull. Besides the parts, every hit adds to one sum for the whole vehicle, which is destroyed when it is full. Repairing the parts takes the sum down. The first anti-tank mine breaks the track on its side and costs the hull 20 to 30 %; crew and engine are unhurt, and the fourth destroys the vehicle. .50 cal fire and 30 mm high explosive do nothing. Bombs, artillery, satchels, fire and falls stay with the game. Each hit is counted once, where the vehicle is local.

  Measured by `damage_test`, after that many hits in one place:

  | Weapon | Part broken after | Vehicle destroyed after |
  |---|---|---|
  | RPG-7 | 3 hits | 5 to 7 |
  | RPG-32 | 1 to 2 | 1 to 3 |
  | NLAW | 2 | 2 to 3 |
  | Titan AT | 1 to 2 | 1 to 2 |
  | Vorona HEAT | 1 to 2 | 1 to 2 |

  Whole tiles in the way cost the RPG-7, the NLAW and the Titan one or two hits more; the first RPG-7 or NLAW then does nothing. RPG-32 and Vorona do the same with and without tiles.

  ACE vehicle damage does not see this vehicle. What gets lost with it: chance fires, ammunition that cooks off after a single hit, and a gun that jams. The crew can still be wounded by a hit that goes through.

## 5. Mine plow

- **P1.** The driver and the commander raise and lower the plow, each at any time, from the interaction menu or a CBA keybind.
- **P2.** Moving the plow takes 4 seconds. [Guess]
- **P3.** With the plow down, speed is limited to 12 km/h. [Guess] The method of limiting a player-driven tank must be verified.
- **P4.** The plow clears mines in a strip 4.6 m wide, just ahead of the blade. It works from the moment it starts to move down, while it is undamaged and the vehicle moves forward. In a turn it also clears 1.2 m on each side, because the hull sweeps over more ground than the blade. It does not protect the rear of a vehicle that reverses.
- **P5.** A cleared mine is removed. By default there is a 10 % chance that it detonates on the blade instead. [Guess] Each mine has one chance and counts once, even when the game leaves it in place after it was removed.
- **P6.** A detonation on the blade damages the plow, and barely the hull. The plow takes 4 anti-tank mines and stops clearing at the 5th until repaired. An anti-personnel mine counts as a quarter. The plow shows its damage.
- **P7.** The plow handles anti-tank and anti-personnel mines that sit in the ground. Placed charges and IEDs are not reliably cleared and may detonate. [Guess]

- **P8.** Buried mines near the plow cannot go off by themselves from the moment it starts to move down: from 6 m ahead of the blade point, further ahead at speed, to just behind the vehicle, and 2 m beside the plow. A mine is removed when it is 0.5 m ahead of that point or under the vehicle. Mines that the plow does not touch work again when the vehicle is 6 m away. When the plow is raised or breaks, mines up to 3 m ahead of the blade, beside and under the vehicle are removed like at the blade, and the others work again. [Fact: tested in game, 2026-12-30.]

Real plows push mines aside rather than destroy them. Moving live mines to the lane edge would be more realistic but harder to keep in step in multiplayer, so the draft removes them. This is open question Q4.

## 6. Line charges

- **L1.** Two charges, one per launcher, fired one at a time.
- **L2.** Firing requires the vehicle to be almost stationary, the launcher undamaged, and an arming step before the fire command.
- **L3.** A rocket pulls the charge forward, in the direction the turret points. The charge ends up lying in a straight line 100 m long. [Fact for the lane length; the game rounds the 107 m charge down.]
- **L4.** The laid charge starts 40 m in front of the vehicle. [Guess: chosen to keep the crew clear of the blast.]
- **L5.** The commander detonates the laid charge with a separate command, no sooner than 3 seconds after it lands. [Guess]
- **L6.** Detonation sets off mines within the 8 m by 100 m lane. By default 90 % are cleared, so the plow still matters. [Guess]
- **L7.** The blast harms people, light vehicles and suitable obstacles near the line. It is drawn as a series of explosions, at most 20, to protect frame rate. [Guess]
- **L8.** Misfire chance is 0 % by default and can be changed in settings. After a misfire, a soldier on foot can set the charge off by hand.
- **L9.** The two charges are magazines of the commander's turret, so vanilla and ACE rearming at an ammunition vehicle reload them. There is no separate reload action. **[Decided] 2026-12-26**, in place of a 120 second action.
- **L10.** If the vehicle is destroyed while a charge is laid, the charge stays and can be set off by hand.

## 7. Lane marking

- **M1.** The crew switches marking on and off. While it is on, a marker drops on each side of the lane every 10 m of travel. [Guess]
- **M2.** Markers are visible by day and night.
- **M3.** The number of markers has no limit. A server can set one.
- **M4.** Soldiers can pick markers up.
- **M5.** The markers are simple objects with no per-frame script.
- **M6.** Showing the lane on the map is off by default and is a setting.

The marker is a flag of the mod's own with a green light at the tip. Vehicles drive through it. At night the lights show as small points from 40 m and are faint from 80 m. A marker that is picked up returns to the supply only within 15 m of the vehicle. [Fact: tested in game and on a local dedicated server with one client, 2026-12-26.]

## 8. Architecture

### Existing base [Fact]

- HEMTT and CBA project, prefix `z\kolmiabv`, with the six addons below.
- Minimum versions in `script_mod.hpp`: Arma 3 2.20, CBA 3.19.0, ACE 3.21.2.
- ACE3's current source asks for Arma 3 2.22 (S8). Players who use ACE need the game version that their ACE release asks for.

### Addons

| Addon | Responsibility |
|---|---|
| `main` | Macros, versions, dependency checks. Exists. |
| `common` | Helpers shared by the systems, such as finding mines in a box. Exists. |
| `vehicle` | Vehicle config, model, textures, crew, screens, reactive armour. |
| `plow` | Plow state, movement, mine clearing, damage. |
| `line_charge` | Launcher state, charge magazines, rocket, laid charge, detonation. |
| `lane_marking` | Marker objects, dropping, pickup. |

`plow`, `line_charge` and `lane_marking` depend on `common`, not on each other or on `vehicle`. The screens in `vehicle` read the state of all three. A vehicle opts in to each system through its own config entries. This is what lets the rough model be replaced by the detailed one without touching the scripts.

### Rules

- **A1. Server decides.** The server decides which mines are cleared, whether a charge detonates and how many charges are left. Clients send requests and show effects.
- **A2. Validate requests.** The server checks that the sender is in the right seat, the vehicle is alive and the system is ready.
- **A3. Late joiners.** Plow position, charges left, a laid charge and placed markers must be correct for players who join mid-mission.
- **A4. Locality.** A vehicle is simulated on its driver's machine, so plow checks need a defined path to the server when the driver changes or disconnects.
- **A5. No constant loops.** A per-frame handler may run only while a plow is down or marking is on, and is removed afterwards.
- **A6. Settings.** The guessed values in sections 5 to 7 are CBA settings where that is practical, so balance can change without a new build.
- **A7. Text.** All player-facing text is in `stringtable.xml`, in English and Polish. [Proposed: the ACE guide's example has both.]

### Engine points to verify before coding

| Point | What is known |
|---|---|
| Finding mines | `nearestMines` takes a position, types and radius [Fact] S9. The result still has to be cut down to a box. |
| Setting off mines | `triggerAmmo` lists mines among what it can trigger [Fact] S10. The page does not state where it must run. |
| Attached charges | An attached explosive does not go off from `setDamage 1` until it is detached [Fact] S11. |
| ACE detonation | `ace_explosives_fnc_scriptedExplosive` is public and sets off explosive objects after a delay [Fact] S12. Whether it suits ordinary mines is untested. |
| Speed limit | Method for a player-driven tank not yet checked. |

## 9. Done means

The first release is ready when all of these hold on a dedicated server with at least two players:

1. One line charge followed by one plow pass clears a 100 m deep field of vanilla anti-tank mines, and a second vehicle drives the marked lane without hitting a mine.
2. Mines outside the lane are still live.
3. A player who joins halfway sees the right plow position, laid charge and markers.
4. The driver can disconnect with the plow down without errors or a stuck state.
5. Neither the server nor the clients log errors from this mod.
6. `hemtt check` passes without disabled lints.

## 10. Open questions

| # | Question | Draft assumes |
|---|---|---|
| Q1 | What is the model built on? (3.1) | **Decided 2026-12-26:** own model from the start |
| Q2 | Which systems are in the first release? (3.2) | **Decided 2026-12-26:** plow, line charges and lane marking |
| Q3 | Is ACE3 required, optional or unused? (3.3) | **Decided 2026-12-30:** optional |
| Q4 | Does the plow remove mines or push them aside still live? | Removes them |
| Q5 | Where does the hull come from? (3.1) | **Decided 2026-12-26:** the GLB model kolmipilot supplied. By rran81. |
| Q6 | How close to reality: does the plow slow the crew, can charges misfire, does reloading need an ammunition truck? | Realistic limits, misfires off |
| Q7 | Must it work with a particular unit's modpack or faction? | No; vanilla BLUFOR |
| Q8 | Is AI breaching wanted at some point? | Not in the first release |

## 11. Risks

| Risk | Response |
|---|---|
| The model holds up all in-game testing. | Get a rough, untextured model driving first, and add detail alongside the scripts. |
| Clearing mines behaves differently on a dedicated server. | Test there from the first plow version, not only in the editor. |
| Many explosions at once cause stutter. | Cap the count and measure it (L7). |
| The hull's licence does not allow this use, or the file is unsuitable for a game model. | Check both before modelling starts; fallbacks are in section 3.1. |

## 12. Sources

Web pages were read on 2026-12-26, some of them from stored copies.

- S1: [Wikipedia, M1150 assault breacher vehicle](https://en.wikipedia.org/wiki/M1150_assault_breacher_vehicle)
- S2: [Army Technology, M1150 ABV](https://www.army-technology.com/projects/m1150-abv-us/)
- S3: [FAS, M58 MICLIC](https://man.fas.org/dod-101/sys/land/m58-miclic.htm)
- S4: [Wikipedia, M58 MICLIC](https://en.wikipedia.org/wiki/M58_MICLIC)
- S5: [Bohemia wiki, Arma Licensed Data Pack](https://community.bistudio.com/wiki/Arma_Licensed_Data_Pack)
- S6: [Bohemia, licence FAQ](https://www.bistudio.com/community/licenses/faq)
- S7: [Bohemia wiki, Tanks Config Guidelines](https://community.bistudio.com/wiki/Arma_3_Tanks_Config_Guidelines)
- S8: [ACE3 source, script_mod.hpp](https://github.com/acemod/ACE3/blob/master/addons/main/script_mod.hpp)
- S9: [Bohemia wiki, nearestMines](https://community.bistudio.com/wiki/nearestMines)
- S10: [Bohemia wiki, triggerAmmo](https://community.bistudio.com/wiki/triggerAmmo)
- S11: [Bohemia wiki, attachTo](https://community.bistudio.com/wiki/attachTo)
- S12: [ACE3 wiki, explosives functions](https://ace3.acemod.org/wiki/functions/explosives)
