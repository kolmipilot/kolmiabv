# Changelog

Versions follow `major.minor.patch`.

## 1.4.0 - 2026-12-31

New

- ACE3 is optional, only CBA is required. Without ACE every function is in the action menu of the game
- New textures: sharp 4096 px sets for the hull, the turret and the plow, with more paint grain, bolts and dirt
- New preview pictures in Eden and in the garage

Changed

- New damage model, the same with ACE vehicle damage, without it and without ACE. The part that is hit takes the damage, by the penetration of the weapon and the plate at that place, and every hit also counts for the whole vehicle
- A hit in the rear part of the side also damages the engine
- The first anti-tank mine without a working plow breaks the track and damages the hull, but does not hurt the crew
- Reactive armour stops single warheads only, such as an RPG-7. Tandem warheads, such as a Vorona, go through and often destroy the vehicle with one hit
- Closed track links, plow hoses that end on the lift cylinders and sharper marking dispensers

Fixed

- The vehicle no longer hovers above the ground in Eden and drops at the start of the mission
- Broken textures on the sloped reactive armour tiles
- No gap to the ground around the ring of the driver's hatch

Notes

- Custom retextures have to be redone, because the texture selections (`hiddenSelections`) have changed. Missions that store texture paths may look wrong. The built-in paints are fine
- ACE vehicle damage no longer handles this vehicle. The mod works out the damage itself, so there are no chance fires, no ammunition that cooks off after one hit and no jammed gun

## 1.3.0 - 2026-12-30

New

- Engine deck behind the turret, with louvred grilles, access plates, hinges, handles and filler caps, in both paints

Changed

- Rockets damage the part they hit, step by step: the turret, the hull, the engine, a track or the plow. With ACE vehicle damage the turret and the gun no longer break by chance
- An anti-tank mine without a lowered plow breaks the track on its side and no longer knocks out the crew

Fixed

- Each mine at the plow counts once. One mine could go off several times and break the whole plow, most often with a detonation chance of 100 %
- Mines no longer go off with their full force while the plow moves down or beside the hull in a turn
- Mines close to the plow no longer go off with their full force when it is raised or breaks
- One mine at the front no longer breaks the engine and both tracks with ACE vehicle damage
- One RPG-7 on whole reactive armour no longer destroys the vehicle with ACE vehicle damage

Notes

- Reversing onto a mine still hurts the crew
- The vehicle model is no longer in the GitHub repository because of its size. It is only in the release packages on GitHub and Steam

## 1.2.0 - 2026-12-30

New

- Much more detailed model: single track links, bolted wheels, handles, hinges, steps, rear grille, welds, plow hoses and sharper textures
- The plow shows its damage in three stages, and the driver and the commander get a message
- The commander can move the plow too, also with an AI driver or none
- A destroyed track shows as torn until it is repaired
- Four spare tracks in the ACE cargo instead of one
- Working headlights, tail lights and brake lights
- The dispensers of the lane marking unfold before the first flags drop
- The caps of the smoke launchers fly off when a salvo is fired

Changed

- The plow is stronger: it takes four anti-tank mines and breaks at the fifth, and an anti-personnel mine counts as a quarter. Before, any third detonation broke it
- Mines at the lowered plow no longer damage the tracks
- A broken plow can still be moved, at half speed
- Lane marking has no limit by default
- Defaults: `kolmiabv_plow_maxHits` is 5 instead of 3 and now counts anti-tank mines, `kolmiabv_lane_marking_supply` is 0 (no limit) instead of 40. Servers that set their own values keep them

Fixed

- ACE repair and Zeus now repair the plow
- The turret ring is closed, and the front of the turret no longer cuts into the hull

## 1.1.1 - 2026-12-28

- New icon that shows the mod's own vehicle

## 1.1.0 - 2026-12-28

- Cabin panels are now 3D: switches, knobs, gauges, lamps, radios, keyboards and screen frames
- The mine plow no longer looks see-through from one of its inner sides

## 1.0.1 - 2026-12-28

- The commander's M2 is closed all round, so one can no longer look through it
- The barrel is dark inside its jacket

## 1.0.0 - 2026-12-28

First release.

- M1150 ABV in woodland and sand, with a modelled interior, periscopes and live screens
- Mine plow that clears a 4.6 m wide strip
- Two line charges, each clearing a lane of 100 x 8 m, with obstacles
- Lane marking flags with lights
- .50 cal M2, smoke launchers and reactive armour
- CBA settings and English and Polish texts
