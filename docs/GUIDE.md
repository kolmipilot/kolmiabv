# Guide: M1150 Assault Breacher Vehicle

## Crew

| Seat | Does |
|---|---|
| Driver | Drives, moves the plow, switches lane marking and lights |
| Commander | Fires the M2 and smoke, fires and detonates the line charges, moves the plow, switches lane marking |

All special functions are in one menu while you sit in the vehicle:

- With ACE: the **ACE self interaction menu**.
- Without ACE: the **action menu** of the game (mouse wheel). It shows only what can be done now. **Fire line charge** and **Detonate line charge** are at the very end, so that nobody sets them off by accident.

The names below are those of the ACE menu. The action menu has two entries, such as **Raise plow** and **Lower plow**, where ACE has one to switch.

While the driver is turned out, the turret is locked facing forward. The cupola with the M2 still turns.

## Breaching a minefield

1. Stop in front of the field. The charge lands 40 to 140 m ahead, in the direction the **turret** points.
2. Commander: **Prepare launcher**. The hatch takes about 5 seconds to open.
3. Commander: **Fire line charge**. The vehicle must stand still. The charge lands after about 4.5 seconds.
4. Commander: **Detonate line charge**, at the earliest 3 seconds after it has landed. Keep people away: the blast kills people on foot 25 m from the line. At 40 m they were unharmed in tests.
5. Driver or commander: **Raise/lower plow**, then drive through the lane. By default about one mine in ten survives the charge, so do not skip this.
6. **Switch lane marking on/off** while driving to mark the lane for others.

### Line charges

- Two charges, one in each launcher. Reload them like other ammunition, at an ammunition vehicle or with ACE rearm.
- **Misfire:** Off by default. If misfires are switched on and one happens, a soldier on foot walks up to the charge and chooses **Light time fuze**. It goes off 30 seconds later.
- A charge that is laid when the vehicle is destroyed can be set off the same way.

### Mine plow

- Works from the moment it starts to move down, and only while the vehicle moves forward. It does not protect the rear when you reverse. A player's speed is limited to 12 km/h meanwhile.
- Mines up to 6 m in front of the plow and beside the vehicle cannot go off by themselves while it is down, also in turns.
- The driver and the commander can both move it, also with an AI driver or none.
- One mine in ten goes off on the blade, and each mine counts once. The plow takes four anti-tank mines and breaks at the fifth. An anti-personnel mine counts as a quarter. Mines at the lowered blade do not damage the tracks.
- The damage shows: first soot, from half on a bent blade with missing teeth, at the end a burnt wreck. The driver and the commander also get a message.
- A broken plow clears no mines, but can still be moved at half speed.
- Repair it from outside with a toolkit: interact with the vehicle, or look at it if you play without ACE, and choose **Repair plow** (30 seconds). An ACE repair of the part *Mine plow*, a full repair and a repair in Zeus work too. If only the plow is damaged, move the Zeus slider down first and then to 100 %.
- Do not rely on it against placed charges and IEDs.

### Lane marking

- The dispensers at the rear unfold in 4 seconds, then the first flags drop.
- Two flags drop every 10 m. The same menu offers 10, 20, 50, 100 and 200 m. In the action menu, each click goes on to the next.
- There is no limit by default. If the server sets one, pick up a flag on foot within 15 m of the vehicle to give it back.

## Reactive armour

A shaped charge uses up the group of tiles it hits, and the tiles disappear. They stop a single warhead, such as an RPG-7 or an NLAW, and the next hit in the same place does damage. A tandem warhead, such as a Vorona, goes through them as if they were not there. Machine gun and autocannon fire do not use up the tiles. Repairing the vehicle brings them back.

## Tracks

An anti-tank mine that the plow does not clear breaks the track on its side.

A destroyed track shows as torn, left and right on their own, and the vehicle stops. It comes back when the track is repaired. With ACE, four spare tracks are in the cargo, with room for as much other cargo as before. Without ACE, a repair vehicle or an engineer with a toolkit repairs the track.

## Damage

The part that is hit takes the damage step by step, the same with ACE vehicle damage, without it and without ACE. How much depends on how deep the weapon goes through armour and on the plate that was hit. A hit in the rear part of the side also hurts the engine.

## Keys

**Raise/lower plow** can be bound under Options, Controls, Configure Addons, *kolmipilot's Assault Breacher Vehicle*. No key is set by default.

## Settings

Under Options, Addon Options. All of them are global and are set by the server or the mission.

| Setting | Variable | Default |
|---|---|---|
| Plow: speed limit (km/h) | `kolmiabv_plow_maxSpeed` | 12 |
| Plow: detonation chance | `kolmiabv_plow_detonationChance` | 10 % |
| Plow: anti-tank mines to break the plow | `kolmiabv_plow_maxHits` | 5 |
| Line charges: clearing chance | `kolmiabv_line_charge_clearChance` | 90 % |
| Line charges: misfire chance | `kolmiabv_line_charge_misfireChance` | 0 % |
| Line charges: destroy obstacles | `kolmiabv_line_charge_clearObstacles` | on |
| Line charges: obstacle range (m) | `kolmiabv_line_charge_obstacleRange` | 6 |
| Line charges: additional obstacles | `kolmiabv_line_charge_obstacleList` | `Wire, ACE_ConcertinaWire, Land_Razorwire_F` |
| Lane marking: spacing (m) | `kolmiabv_lane_marking_spacing` | 10 |
| Lane marking: marker supply, 0 is no limit | `kolmiabv_lane_marking_supply` | 0 |
| Lane marking: show on map | `kolmiabv_lane_marking_showOnMap` | off |

## For mission makers

| Class | Vehicle |
|---|---|
| `kolmiabv_abv` | M1150 ABV, woodland |
| `kolmiabv_abv_sand` | M1150 ABV, sand |

The paint can also be chosen in the vehicle's appearance in Eden, or by script:

```sqf
[_vehicle, ["Sand", 1]] call BIS_fnc_initVehicle; // or "Woodland"
```

State that scripts can read. These variables are public and must not be written:

| Variable of the vehicle | Meaning |
|---|---|
| `kolmiabv_plow_lowered` | `true` while the plow is down |
| `kolmiabv_line_charge_armed` | `true` while a launcher is prepared |
| `kolmiabv_line_charge_charge` | The laid charge, or `objNull` |
| `kolmiabv_lane_marking_enabled` | `true` while flags are dropped |

The three systems work on every tank whose config has the matching entries. Look at the end of the class `kolmiabv_abv` in `addons/vehicle/CfgVehicles.hpp`.

## If something does not work

| Problem | Reason |
|---|---|
| **Prepare launcher** is missing | You are not the commander, the vehicle is moving, a charge is still laid, or both launchers are empty |
| **Fire line charge** is missing | The hatch is still opening |
| The plow clears no mines | It is raised, the vehicle is not moving forward, or the plow is broken. Repair it from outside |
| The turret does not turn | The driver is turned out |

## Known limits

- Tested in single player and with one client on a dedicated server, also when it joins a running mission. Not yet tested with several players at once.
- AI drives the vehicle but does not use the plow or the line charges.
- At full speed the vehicle overshoots a 90 degree turn a little more than a Slammer.
