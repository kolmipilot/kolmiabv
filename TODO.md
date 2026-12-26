---
title: TODO
status: draft 2, awaiting review
updated: 2026-12-26
tags: [kolmiabv, todo]
---

# TODO

Work follows [[SPECIFICATION]]. Codes such as P4 or Q1 point to items there. Work is in milestone 2. A task is ticked only after it has been checked, as `AGENTS.md` requires.

Milestones 2 to 6 assume the draft's recommendations. If Q3 is answered differently or the model may not be released, revise them first.

## 0. Decide

- [x] Answer Q1: what the model is built on. Own model from the start (2026-12-26).
- [x] Answer Q5: where the hull comes from. The GLB model kolmipilot supplied (2026-12-26).
- [x] Say where the supplied models came from. Sketchfab; the author agreed to use with credit, as reported by kolmipilot (2026-12-26).
- [x] Give the author's name and the link for the model in use. rran81; the link is in the specification (2026-12-26).
- [x] Answer Q2: which systems are in the first release. Plow, line charges and lane marking (2026-12-26).
- [ ] Answer Q3: whether ACE3 is required. Blocks milestone 3.
- [ ] Answer Q4: whether the plow removes mines or pushes them aside. Blocks milestone 3.
- [ ] Answer Q6 to Q8. These can wait until the milestone they affect.
- [x] Move `SPECIFICATION.md` and `TODO.md` to the repository root.
- [ ] Approve both files (kolmipilot).

## 1. Tidy the project base

- [x] Confirm that `.hemtt/` exists in the working repository. `.hemtt/project.toml` is there, though not in the shared copy.
- [ ] Review and add `docs/skills/hemtt/skill.md`. `AGENTS.md` requires it, and it does not exist in the repository. A draft has been written separately.
- [ ] Add `extras/blank`, or correct the ACE skill, which tells agents to create addons from it. It is not in the shared copy; the working repository has not been checked for it.
- [ ] Fix `AGENTS.md`: a second section numbered 2 follows section 10.
- [ ] Make the dependencies agree in `script_mod.hpp`, `CfgSettings.hpp`, `config.cpp` and `docs/README.md` (needs Q3).
- [ ] Check the minimum Arma 3 version against the chosen ACE3 release. The project says 2.20 and ACE3's current source says 2.22.
- [ ] Write the description and feature list in `docs/README.md`, which still holds template text.
- [x] Run `hemtt check` on the unchanged project as a baseline. Result on 2026-12-26: no errors or warnings.

## 2. Rough model that drives

- [x] Compare the two supplied models. The GLB is used.
- [x] Prepare the model: axes, detail levels, collision, driving and hit geometry, named points.
- [x] Create the `vehicle` addon with a driver and a commander seat.
- [x] Build it with Arma 3 Tools and check the model in game.
- [x] Automatic driving test on flat ground: an AI driver reached 65 km/h, turned, stopped and stayed upright (2026-12-26).
- [x] Retest the model after adding the driving geometry parts `Track_L`, `Track_R` and `Slide`. A low wall was crossed in 9 of 9 runs at 10, 20 and 30 km/h (2026-12-26).
- [x] Match the track texture to the ground speed: `tracksSpeed` 2.04, accurate to about 3 % (2026-12-26).
- [ ] Move the centre of mass about 0.3 m forward in the P3D. The hull rests 0.9 degrees nose up, so the rear of the track sinks about 4 cm (estimate from trials at 0.2 and 0.4 m).
- [ ] Rework the drive sprocket in the P3D: it is a flat disc with jagged bits at its lower edge.
- [ ] Drive it by hand from Eden: steering, reversing, slopes, sound, getting in on foot (kolmipilot).
- [ ] Test water, damage and multiplayer.
- [x] Credit the model's author in `THIRD-PARTY-NOTICES.md`.
- [ ] Credit the model's author in the README.
- [ ] Add a .50 cal (V2). The source model has no separate gun mount, so one has to be made.
- [ ] Define the config entries a vehicle uses to opt in to each system (section 8).

## 3. Mine plow

Written with the draft's answers: ACE3 is required (Q3) and cleared mines are removed (Q4). `hemtt check` passes. Nothing here has been tested in game yet.

- [ ] Create the `plow` addon with raise and lower, keybind and interaction (P1, P2). Written.
- [ ] Limit a player's speed with `setCruiseControl` (P3). Written.
- [ ] Shared function `kolmiabv_common_fnc_getMinesInBox`. Written.
- [ ] Clear mines ahead of the blade, decided by the server (P4, P5, P7, A1, A2). Written.
- [ ] Plow damage and repair with a toolkit (P6). Written.
- [ ] CBA settings: speed limit, detonation chance, detonations to break the plow (A6). Written.
- [ ] Test in game: mines in and beside the lane, blade detonations, repair.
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

- [ ] Choose a vanilla marker object that is visible by day and night, or list what has to be modelled (M2).
- [ ] Create the `lane_marking` addon with on and off, spacing and supply (M1, M3).
- [ ] Add pickup and the optional map display (M4, M6).
- [ ] Test marker positions in sharp turns and when reversing.

## 6. Detailed model

Can run alongside milestones 3 to 5 once the rough model drives.

- [ ] Refine the supplied model and add launchers and marker dispensers that open or fire.
- [ ] Add the lower-detail versions and the crew positions.
- [ ] Refine armour and damage zones (V4, V5).
- [ ] Textures and PAA files (kolmipilot, V8).
- [ ] Replace the rough model and repeat the tests of milestones 3 to 5.

## 7. Release

- [ ] Remove the template's example function from `common`.
- [ ] Add the vehicle to Eden and Zeus, with a preview picture (V7).
- [ ] Complete the English and Polish texts (A7).
- [ ] Run every check in section 9 of the specification on a dedicated server.
- [ ] Balance the guessed values with real players.
- [ ] Release with `python tools/release.py`, then replace the Workshop ID placeholder in `docs/README.md`.

## Known issues

- `hemtt check` warns that `armour.rvmat` is missing. The file is in the game's `data_f.pbo`, so this is a false alarm.
- The vehicle overshoots a 90 degree turn at full speed by about 65 degrees. The vanilla Slammer overshoots by about 50.
- With the plow lowered, the vehicle drifts about 1.3 m to the right over 60 m at 12 km/h. With it raised the drift is about 0.4 m.
