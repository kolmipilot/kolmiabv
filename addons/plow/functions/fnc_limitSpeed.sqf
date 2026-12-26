#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Turns the speed limit for a lowered plow on or off. Must run where the vehicle is local.
 * The engine's limiter only affects player drivers.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Limit the speed <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, true] call kolmiabv_plow_fnc_limitSpeed
 *
 * Public: No
 */

params ["_vehicle", "_limit"];

if (!local _vehicle) exitWith {};

_vehicle setCruiseControl [[0, GVAR(maxSpeed)] select _limit, false];
