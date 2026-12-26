#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes a mine at the blade. Some go off instead. Runs on the server.
 *
 * Arguments:
 * 0: Mine <OBJECT>
 *
 * Return Value:
 * Detonations, 0 or 1 <NUMBER>
 *
 * Example:
 * [_mine] call kolmiabv_plow_fnc_removeMine
 *
 * Public: No
 */

params ["_mine"];

private _position = getPosATL _mine;
deleteVehicle _mine;

if (random 1 >= GVAR(detonationChance)) exitWith {0};

triggerAmmo createVehicle [QGVAR(blast), _position, [], 0, "CAN_COLLIDE"];
1
