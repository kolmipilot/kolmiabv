---
title: TODO
status: draft 2, awaiting review
updated: 2026-12-26
tags: [kolmiabv, todo]
---

# TODO

Work follows [[SPECIFICATION]]. Codes such as P4 or Q1 point to items there. Work is in sections 7 and 8. A task is ticked only after it has been checked, as `AGENTS.md` requires.

Milestones 2 to 6 assume the draft's recommendations. If the model may not be released, revise them first.

## 0. Decide

- [x] Answer Q1: what the model is built on. Own model from the start (2026-12-26).
- [x] Answer Q5: where the hull comes from. The GLB model kolmipilot supplied (2026-12-26).
- [x] Say where the supplied models came from. Sketchfab; the author agreed to use with credit, as reported by kolmipilot (2026-12-26).
- [x] Give the author's name and the link for the model in use. rran81; the link is in the specification (2026-12-26).
- [x] Answer Q2: which systems are in the first release. Plow, line charges and lane marking (2026-12-26).
- [x] Answer Q3: whether ACE3 is required. It is optional (2026-12-30).
- [ ] Answer Q4: whether the plow removes mines or pushes them aside. Blocks milestone 3.
- [ ] Answer Q6 to Q8. These can wait until the milestone they affect.
- [x] Move `SPECIFICATION.md` and `TODO.md` to the repository root.
- [ ] Approve both files (kolmipilot).

## 1. Tidy the project base

- [x] Confirm that `.hemtt/` exists in the working repository. `.hemtt/project.toml` is there, though not in the shared copy.
- [ ] Review and add `docs/skills/hemtt/skill.md`. `AGENTS.md` requires it, and it does not exist in the repository. A draft has been written separately.
- [ ] Add `extras/blank`, or correct the ACE skill, which tells agents to create addons from it. It is not in the shared copy; the working repository has not been checked for it.
- [ ] Fix `AGENTS.md`: a second section numbered 2 follows section 10.
- [x] Make the dependencies agree in the configs and the README: CBA required, ACE3 optional (2026-12-30).
- [ ] Check the minimum Arma 3 version against the chosen ACE3 release. The project says 2.20 and ACE3's current source says 2.22.
- [x] Write the description and feature list in `docs/README.md` (2026-12-26).
- [x] Run `hemtt check` on the unchanged project as a baseline. Result on 2026-12-26: no errors or warnings.

## 2. Rough model that drives

- [x] Compare the two supplied models. The GLB is used.
- [x] Prepare the model: axes, detail levels, collision, driving and hit geometry, named points.
- [x] Create the `vehicle` addon with a driver and a commander seat.
- [x] Build it with Arma 3 Tools and check the model in game.
- [x] Automatic driving test on flat ground: an AI driver reached 65 km/h, turned, stopped and stayed upright (2026-12-26).
- [x] Retest the model after adding the driving geometry parts `Track_L`, `Track_R` and `Slide`. A low wall was crossed in 9 of 9 runs at 10, 20 and 30 km/h (2026-12-26).
- [x] Match the track texture to the ground speed: `tracksSpeed` 2.04, accurate to about 3 % (2026-12-26).
- [x] Move the centre of mass about 0.3 m forward in the P3D. The hull now rests level: pitch 0.1 degrees nose down, wheels within 4 mm of the ground (2026-12-26).
- [x] Rework the drive sprocket in the P3D. It stays inside the track in every detail level, with 20 to 36 mm to spare (2026-12-26).
- [ ] Drive it by hand from Eden: steering, reversing, slopes, sound, getting in on foot (kolmipilot).
- [ ] Test water, damage and multiplayer.
- [x] Credit the model's author in `THIRD-PARTY-NOTICES.md`.
- [x] Credit the model's author in the README.
- [x] Add a .50 cal (V2): an M2 on the commander's hatch. It fires turned in and turned out, 95 degrees to each side, elevation -8 to 45 degrees, reload about 8 s (2026-12-26).
- [x] Get in through the real hatches with ACE, and in and out with the vanilla actions (2026-12-26).
- [x] Add a muzzle flash to the M2. It points forward, shows only while firing and is hidden otherwise, by day and night (2026-12-26).
- [ ] Listen to the M2 and the engine (kolmipilot). With sound on, the game log shows no sound errors, but nobody has listened.
- [ ] Define the config entries a vehicle uses to opt in to each system (section 8).

## 3. Mine plow

Written with the draft's answer that cleared mines are removed (Q4). Tested in game on 2026-12-26, also on a local dedicated server with one client.

- [x] Create the `plow` addon with raise and lower, keybind and interaction (P1, P2). The keybind itself has not been pressed in a test.
- [x] Limit a player's speed with `setCruiseControl` (P3).
- [x] Shared function `kolmiabv_common_fnc_getMinesInBox`.
- [x] Clear mines ahead of the blade, decided by the server (P4, P5, A1). Tested with anti-tank mines.
- [ ] Test anti-personnel mines and placed charges (P7).
- [x] Plow damage and repair with a toolkit (P6). The plow stopped clearing after 3 detonations.
- [x] CBA settings: speed limit, detonation chance, detonations to break the plow (A6).
- [x] Test in game: mines in and beside the lane, blade detonations, repair.
- [x] Protect the vehicle while the plow moves down and in turns (P4, P8). Mines went off with their full force there in 1.2.0.
- [x] Driving test for every release: `hemtt launch plow_test`. All 16 cases have to pass.
- [x] Menu test for every release: `hemtt launch menu_test` and `hemtt launch menu_test_no_ace`. The player uses every function from both seats and on foot. All 29 cases with ACE and all 32 without have to pass.
- [x] Damage test for every release: `hemtt launch damage_test`. Soldiers fire real launchers, one rocket after another into one place, and mines go off. All 40 cases have to pass, also with `damage_test_no_ace` (new limits 2026-12-31).
- [ ] Test on a dedicated server: driver change, driver disconnect and late join (A3, A4).

## 4. Line charges

Tested in game on 2026-12-26, also on a local dedicated server with one client.

- [x] Build a rough test of a 100 m row of explosions, and measure frame rate and server load (L7). Worst frame during the blast 12 to 19 ms on the VR map. Server load was not measured.
- [x] Choose how the laid charge is drawn: 20 segments.
- [x] Create the `line_charge` addon with arm, fire and detonate steps (L1, L2, L5).
- [x] Add the rocket flight and the laid charge (L3, L4). The sound has not been listened to.
- [x] Set off mines in the lane, decided by the server (L6). 162 of 180 mines cleared at 90 %; mines outside the lane stay live.
- [x] Add misfires and detonation by hand (L8, L10).
- [x] Add reloading (L9).
- [x] Test on a 30 degree slope.
- [ ] Test over walls and wire, and with a late joiner (A3).
- [ ] Decide whether the blast should kill people on foot 25 m from the line, as it does now. At 40 m they are unharmed (L7).

## 5. Lane marking

Tested in game on 2026-12-26, also on a local dedicated server with one client.

- [x] Choose a vanilla marker object that is visible by day and night (M2): the road cone with a light. At night the lights are small and faint from 30 m.
- [x] Create the `lane_marking` addon with on and off, spacing and supply (M1, M3). At 20 to 30 km/h the pairs are 10 to 12 m apart.
- [x] Add pickup and the optional map display (M4, M6). A picked-up marker returns to the supply only within 15 m of the vehicle.
- [x] Test marker positions in sharp turns and when reversing. None drop in reverse; in a tight turn the inner markers bunch up.
- [ ] Test with a late joiner (A3).

## 6. Detailed model

Can run alongside milestones 3 to 5 once the rough model drives.

- [ ] Refine the supplied model and add launchers and marker dispensers that open or fire.
- [x] Add the lower-detail versions.
- [x] Add an interior for the driver and the commander, with working camera screens. Both screens are upright; mirroring was checked on the commander's.
- [x] Turn the crew positions round in the P3D. Both face forward, turned in and turned out (2026-12-26).
- [x] Lower the commander's outer position in the P3D. He stands in the hatch with his hands on the grips, clear of the lid, and his hands follow the gun (2026-12-26).
- [x] Add the crew positions to Fire Geometry and View Geometry. Rifle fire hits both when turned out; rifle and .50 cal fire did not reach them turned in (2026-12-26).
- [x] Add the crew positions to detail level 10. Both show when turned out, seen from about 39 m (2026-12-26).
- [x] Add the crew positions to detail level 20. Turned-out driver and commander show from 50, 100 and 200 m, and the M2 flash is hidden unless firing, by day and night (2026-12-26).
- [x] Make the commander's sight follow the gun's elevation. The error is at most 0.06 degrees at -8, 0, 20 and 45 degrees, turned in and turned out (2026-12-26).
- [x] Rebuild the driver's hatch with a clean edge, ring and periscopes. The lid clears the periscopes (2026-12-26).
- [x] Lower the front deck in the shadow LOD (10000). The deck is lit, the closed hatch has a clear outline, and the open lid matches the deck. Shadows on the ground are unchanged at 07:00, 12:00 and 17:00 (2026-12-26).
- [x] Raise the driver's lid 0.18 m instead of 0.13 m (`driver_hatch_lift` in `model.cfg`). It clears the lifting eye by about 34 mm and does not touch the periscopes (2026-12-26).
- [x] Keep the plow blade and the side skirts complete at a distance. Detail level 40 uses the plow of level 20. Checked from the front, both sides and rear at 45, 60, 150 and 300 m (2026-12-26).
- [ ] Refine armour and damage zones (V4, V5).
- [ ] Textures and PAA files (kolmipilot, V8).
- [ ] Replace the rough model and repeat the tests of milestones 3 to 5.

## 7. Second round (kolmipilot, 2026-12-26)

Requested after the first drive. Order of work: model changes first, because one new P3D carries most of them, then scripts, then tests.

### Driver

- [ ] Working screens: speed, engine speed, gear, fuel and plow state from the real vehicle. Speed, engine speed, heading, fuel, damage, plow and flags are right in game. The screen shows no gear.
- [x] Periscopes the driver can see through from the seat, as in a Merkava. The view must be the real terrain, not a camera picture. Checked with the plow up and down (2026-12-26).
- [ ] Check where the outside periscopes sit. The source model has its own set under the superstructure; keep one set, and make the inside and the outside match.
- [x] Turned out, only the driver's head shows above the hatch, not the torso. Checked in game (2026-12-26).

### Turret and gun

- [x] Turn the superstructure up to 90 degrees left and right. The launchers, the cupola, the M2, the sight and the commander move with it. Beyond 90 degrees only the cupola with the M2 goes on (2026-12-26).
- [x] Fire the line charges in the direction the turret points, and check that the turret clears the hull, the driver's hatch and the raised plow. Checked at 0, 45 and 90 degrees (2026-12-26).
- [x] Working smoke grenades from the launchers on the turret. Two magazines of two salvos. The second magazine loads for 60 s, as in vanilla tanks (2026-12-26).
- [ ] Better M2 model: more detail in the receiver, barrel, mount and belt, or a base game model if one can be used as a part. RHSUSAF may be looked at for reference only; none of its files are copied and it does not become a dependency.

### Reactive armour

- [x] Fix the broken textures on the sloped reactive armour tiles.
- [x] Make the tiles work as reactive armour: a tile weakens a shaped charge once, is then used up and can be repaired. All 13 groups were hit with PG-7 with the turret at 0 degrees, and 5 of them at 90 degrees: the first shot uses the group up, the second does damage, and `setDamage 0` restores it (2026-12-26).

### Line charges

- [x] The commander's status screen shows the real state: charges left, armed, laid, plow, markers and M2 rounds. Texts fit in English and Polish (2026-12-26).
- [x] Reload the charges with ACE rearm and with the vanilla rearm at an ammunition vehicle. This replaces the separate 120 second action (L9). Checked with the vanilla truck, `setVehicleAmmo` and the ACE rearm function (2026-12-26).

### Lane marking

- [x] Model a lane flag and drop flags instead of road cones (M2). Visible by day and night. Checked by day and night, with pickup and driving over them (2026-12-26).

### Mine plow

- [x] Find out why anti-personnel mines explode at the plow while anti-tank mines vanish. The script treats both the same: every buried mine is removed, with a 10 % chance to detonate on the blade (P5). So the difference is not intended and has to go. With a detonation chance of 0, all 108 mines of three types were removed at 5 and 12 km/h and none exploded. Mines held by the plow work again after it is raised (2026-12-26).

### Eden

- [ ] Preview picture and icon for the vehicle in Eden (V7). `preview_abv.jpg` is set as `editorPreview` and the game loads it in Eden. Still to do: see it by pointing at the vehicle in the asset list, and make an icon.

### After the work

- [ ] Test all of the above in game and on a local dedicated server, then hand it over for a commit.

## 8. Third round (kolmipilot, 2026-12-26)

- [x] Reactive armour tiles are destroyed when hit. Damage to other parts already works. Shaped charges use up the group they hit and its tiles disappear; high explosive, 30 mm and .50 cal fire leave it alone. Checked on front, cheek and side groups (2026-12-26).
- [x] Lane flag spacing of 10, 20, 50, 100 or 200 m in the ACE menu. Measured in game: 11, 22, 53, 102 and 202 m on average (2026-12-26).
- [x] Working periscopes for the commander. The front and side ones show the real terrain; the rear ones are plain glass. The roof is closed in all eight directions (2026-12-26).
- [x] Move the driver hatch back, close to the turret. The open hatch no longer floats: an arm holds it on its hinge post. Checked open and closed (2026-12-26).
- [x] While the driver is turned out, the turret is locked facing forward. Checked with and without a commander, after changing seats, and on a local dedicated server with one client (2026-12-26).
- [x] Better M2 model, above all the ammunition can and the belt. Checked at -8, 0 and 45 degrees and while firing (2026-12-26).
- [x] Line charge launch animation, and preparing the launcher by raising and lowering its hatches. The hatch opens in about 5 s and firing is blocked until then; the rocket lands after about 4.5 s. Checked on both launchers, and on a local dedicated server with one client (2026-12-26).
- [x] Sharper vehicle textures that still load fast. Hull and superstructure are 4096 px. They were loaded within 0.5 s of the vehicle first appearing (2026-12-26).
- [x] The line charge destroys obstacles around it, as in the Bangalore Torpedo mod. Fences, walls and wire within the range go; sandbags and HBarriers stay (2026-12-26).
- [x] Road wheels are no longer partly transparent. Checked on both sides from 3 to 80 m, and from low angles (2026-12-26).
- [x] The M2 still turns while the driver is turned out and the turret is locked. It reaches 85 degrees to each side and the shots land within about 0.5 degrees of the aim. Checked in single player and on a local dedicated server with one client (2026-12-27).
- [x] The commander sees the screens and the periscopes together, and the old lowered roof piece is gone. Checked at 16:9 in all directions (2026-12-27).
- [x] Outer textures repainted, now split over eight 4096 px sets for the hull and the superstructure. Checked in game from 1.5 to 80 m; the frame rate with 1 and 10 vehicles is about the same as before (2026-12-27).
- [x] Sand version, as a separate vehicle and as a paint choice in Eden. Both are in the asset list with a preview picture, and the paint can be switched there (2026-12-27).

## 9. Fourth round (kolmipilot, 2026-12-27)

- [x] New trigger and sights for the M2. The front post stands in the middle of the rear ring in the sight view, and the gun fires (2026-12-27).
- [x] Aiming mark on the commander's camera screen. It is centred and fully visible, and the picture behind it is live (2026-12-27).
- [x] Commander's periscopes: lower, further apart, with housings that show from the inside. The terrain and the screens are in view together, without gaps to the sky (2026-12-27).
- [x] Switches, knobs, gauges, lamps, radios, keyboards and screen frames on the driver's and commander's panels are real 3D parts instead of flat pictures; the layout and the screens are unchanged. Seen from every seat in the game (2026-12-28).
- [x] Better smoke launchers. The caps of the fired tubes disappear and come back once the tubes are loaded. Half of them go with each salvo. Checked in single player and on a local dedicated server with one client (2026-12-27).
- [x] The smoke grenades leave in the direction of the turret, not of the hull. Checked at 0, 45, 90 and -90 degrees, with the M2 turned further than the turret, with the turret locked, and at 90 and -90 degrees on a local dedicated server with one client (2026-12-27).
- [x] Driver's hatch in its real place under the front of the turret, without broken faces and stretched textures on it and behind it. Checked open and closed, from outside and from the seat, in both paints (2026-12-27).
- [x] The driver lies back in the seat, as in the Abrams. His hands are at the T-bar, and all three periscopes show the terrain with the plow up and down (2026-12-27).
- [x] Shadows on the roof of the turret and on the deck. No black areas or bright triangles between 07:00 and 17:00 in both paints, and the lifting eyes cast small shadows (2026-12-27).
- [x] Sand version without the green strip on the roof, and woodland without the orange mark on the left skirt (2026-12-27).
- [x] The turned-out driver no longer bobs up and down while driving. His seat, the commander's seat and parts of the M2 and the turret were tied to the road wheel suspension by mistake. Measured from 10 km/h to top speed on flat and rough ground: his head now moves at most 4 mm up and down against the hull, up to 311 mm before (2026-12-27).
- [x] Better M2 on the commander's cupola, the same as on the Hercules: a pierced barrel jacket with the barrel visible in the holes, a rear ring between two ears, a hooped front sight, and an ammunition can in a steel cradle with the belt coming out of it. It has a mount and textures of its own. The commander outside sits 4 cm further forward and 5 cm higher, so that his hands hold the grips. Checked in single player at -8, 0 and 45 degrees and with the cupola at 0, 90 and 130 degrees: the gun touches neither the cupola nor the superstructure, and the shots leave within 0.1 degrees of the barrel (2026-12-28).
- [x] Closed the M2 all round: the back plate, the back of the receiver and the ring on the barrel jacket were missing, so one could look through the gun. The barrel fills the jacket and is dark in the holes (2026-12-28)
- [x] Close the mine plow at the back: the long teeth had no top wall and the middle of the blade no back wall, so one could look through them. Also closed the side plates at the rear of the superstructure. Checked in both paints with the plow up, half way and down (2026-12-28).

### Details and the strength of the plow (2026-12-29)

- [x] Details of the model: track links that move, wheels, tow cables, shackles, spare links and wheel, front plate of the turret, tail lights, lights, masts, rubber flaps, round smoke launchers. Detail level 1 has 65,085 points, the limit is 65,535.
- [x] The caps of the smoke launchers fly off when a salvo is fired and come back after a reload. Checked with a server and one client.
- [x] The dispensers of the lane marking unfold in 4 s, and the first markers drop after that. Checked while driving, with the turret turned and for a player who joins later.
- [x] The damage of the plow is the hit point HitPlow instead of a counter of the script. ACE repair, setDamage 0 (Zeus) and the own repair action restore it, also on a server and for a player who joins later.
- [x] The plow takes 4 anti-tank mines, an anti-personnel mine counts as a quarter. The tracks take no damage from a mine at the lowered blade. A broken plow can still be moved, at half speed.
- [ ] The slider in the Zeus attributes ignores damage that is only on the plow, the tracks or the reactive armour, because the total damage is 0. Move it down first and then to 100 %.
- [ ] Decide Q4: mines at the blade are removed and 10 % of them go off. Pushing them aside would be closer to the real plow.

### After the test of 2026-12-29

- [x] No line about the mod in the game log any more, with `hemtt launch` and with a normal build. Every detail level of the unbinarized model needs a point for each bone, single points in a shadow volume count as degenerate faces, and the visual levels must not cast shadows.
- [x] The front of the turret clears the hull and the hatch of the driver, checked at every 5 degrees with the hatch shut and open. The turret ring is a closed round body.
- [x] The driver and the commander both move the plow, also with an AI driver or none. Checked on a server with the vehicle local to the server and to the client.
- [x] The lane marking has no limit. The setting Marker supply is 0 by default, which means no limit. Checked with 500 markers.
- [x] The plow takes 4 anti-tank mines and breaks at the 5th, an anti-personnel mine counts as a quarter.
- [x] The plow shows its damage: soot from 5 %, bent with missing teeth from 50 %, burnt wreck when broken. The driver and the commander get a message.
- [x] Rough ground: three tracks of 90 m on Stratis beside the Slammer.
- [x] Brought P1, P6 and M3 in SPECIFICATION.md, the README and docs/GUIDE.md up to date (2026-12-30).
- [x] Looks: handles, hinges, latches, steps, rear grille with louvres, filler caps, lifting eyes, weld seams and bolts as real geometry, round wheels with bolts, pins between the track links, textures without the dark baked patches. The small parts have their own texture set `abv_parts` and the selection `camo_parts`.
- [x] New UV layout and new textures: one 4096 px set for the hull, one for the turret and one for the plow, instead of nine sets. No visible face of the nearest detail level is stretched more than 1.35 to 1, apart from slivers too small to see (0.03 % of the area). Selections `camo_hull`, `camo_turret`, `camo_plow` and `camo_gear`. Some small parts were inside out and are turned round (2026-12-31).
- [x] Marking dispensers have a sharp texture set of their own (`abv_lms`, 2048 px, selection `camo_lms`), plow hoses end on the lift cylinders, the loose blocks beside the blade are braced to it, and the plow's shadow follows its plates. Looked at in game in both paints with the plow raised, half way and lowered (2026-12-31).
- [x] Looks: bevelled edges on the large boxes, more detail on the plow and the turret plates (2026-12-30).
- [x] Commander's compartment: the floor is back at the feet and no longer covers the panels. The driver's place was checked and is unchanged (2026-12-30).
- [x] Reactive armour weakens single warheads only, a tandem warhead does the same damage with and without tiles. `damage_test` checks both with RPG-7, RPG-32, NLAW, Titan and Vorona (2026-12-31).
- [x] Every track link is a closed body and the return roller stubs sit on the axes of their rollers, both sides, all detail levels (2026-12-31).
- [x] No gap to the ground around the ring of the driver's hatch (2026-12-31).
- [x] A destroyed track (damage 0.9 and up, where the vehicle stops moving) shows as torn, left and right on their own, and comes back only with a repair. Checked with an ACE track change, the ACE full repair and `setDamage 0`, on a server with a client joining late (2026-12-30).
- [x] ACE cargo: four spare tracks. Placed in Eden, created by script and as a replacement on a server. All four fitted one after another (2026-12-30).
- [x] The vehicle no longer hovers 0.53 m above the ground in Eden and drops at the start of the mission. The Land Contact detail level of the model had 214 points on turning bones besides the 14 under the tracks. Measured in Eden, at the start, after driving, created by script and on slopes up to 19 degrees (2026-12-30).
- [x] ACE3 is optional. Without it every function is in the action menu of the game, and the damage is that of the engine. Tested with CBA only, on a server too, and with missions saved with ACE and opened without it, and the other way round (2026-12-30).
- [ ] Try the action menu by hand with the mouse wheel (kolmipilot).
- [ ] Try by hand: placing the vehicle and repairing it in Zeus, changing a track through the ACE menu (kolmipilot).
- [ ] The first ABV in a mission freezes the game for about 40 s with a plain `hemtt launch`, because the model is not binarized. `hemtt launch -F -b` and the normal build take under 0.1 s.

## 10. Release

- [x] Remove the template's example function from `common`.
- [ ] Add the vehicle to Eden and Zeus (V7). The preview picture is in section 7.
- [ ] Complete the English and Polish texts (A7).
- [x] Preview pictures with the new M2 (2026-12-28).
- [ ] Run every check in section 9 of the specification on a dedicated server.
- [ ] Balance the guessed values with real players.
- [x] README, guide, changelog and Workshop description in `docs/` (2026-12-28).
- [x] Version 1.1.1 and its signed release zip, built locally (2026-12-28). Not published.
- [x] Upload to the Steam Workshop (kolmipilot), item 3865303015, with the link and badge in the README (2026-12-28).
- [ ] Publish the GitHub repository and its release.
- [x] Permission of rran81 also covers the Joint Assault Bridge and the pack (confirmed by kolmipilot, 2026-12-28).
- [ ] Keep a copy of rran81's written permission (kolmipilot).

## Known issues

- The vehicle overshoots a 90 degree turn at full speed by about 65 degrees. The vanilla Slammer overshoots by about 50.
- The vehicle sometimes drifts to the right: 1.1 m over 60 m at 12 km/h with the plow lowered, and 0 to 1.2 m with it raised. The Slammer does not drift.
- On `hemtt dev` builds the game log warns that the hit points of all 13 reactive armour groups share vertices with the bone `turret`.
- On `hemtt dev` builds the game log still says "Too detailed shadow lod ... shadows disabled", for detail level 40. `hemtt build` does not give the warning, and there the shadow is complete at 10 and 50 m.
- Houses 9 and 14 m from the lane are destroyed by the line charge explosion itself, not by the obstacle script. Kept on purpose (kolmipilot's decision).
- When the driver turns out, the turret turns smoothly to the front only on the machine that owns the vehicle. On other machines it still snaps.
- The commander's view follows the M2. While the turret is locked and the M2 points to the side, the screens are off to the side too.
- The third round has not been tested with two human players at once or with joining in progress.
- The game log can show the ACE warning "no valid selection for cookoff found" for `kolmiabv_abv`.
