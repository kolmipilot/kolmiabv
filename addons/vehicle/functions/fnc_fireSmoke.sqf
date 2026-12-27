#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Launches the grenades of one smoke salvo with the effect of the game. That effect can only read the direction of the
 * hull or of a weapon, and the M2 turns further than the turret, so it gets an invisible object that faces the right way
 * instead of the vehicle. The grenades are local, so this runs on every machine.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Direction of the turret in degrees <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, 90] call kolmiabv_vehicle_fnc_fireSmoke
 *
 * Public: No
 */

params ["_vehicle", "_direction"];

if (isNull _vehicle) exitWith {};

private _source = createVehicleLocal [getText (configOf _vehicle >> QGVAR(smokeSource)), [0, 0, 0], [], 0, "CAN_COLLIDE"];
_source setDir _direction;
_source setPosASL (visiblePositionASL _vehicle);
[_source] call BIS_fnc_effectFiredSmokeLauncher;
deleteVehicle _source;
