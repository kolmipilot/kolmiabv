#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes a mine at the blade. Some go off instead. Runs on the server.
 *
 * Arguments:
 * 0: Mine <OBJECT>
 *
 * Return Value:
 * Wear of the plow, 1 for an anti-tank mine that went off <NUMBER>
 *
 * Example:
 * [_mine] call kolmiabv_plow_fnc_removeMine
 *
 * Public: No
 */

params ["_mine"];

private _position = getPosATL _mine;
private _isStrong = getNumber (configOf _mine >> "indirectHit") >= STRONG_MINE;
deleteVehicle _mine;

if (random 1 >= GVAR(detonationChance)) exitWith {0};

triggerAmmo createVehicle [[QGVAR(blastSmall), QGVAR(blast)] select _isStrong, _position, [], 0, "CAN_COLLIDE"];
[WEAK_MINE_SHARE, 1] select _isStrong
