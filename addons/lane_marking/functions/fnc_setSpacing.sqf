#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets the distance between two pairs of markers for one vehicle. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 * 2: Distance in metres <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, 50] call kolmiabv_lane_marking_fnc_setSpacing
 *
 * Public: No
 */

params ["_vehicle", "_unit", "_distance"];

if (!(_distance in SPACINGS) || {!([_vehicle, _unit] call FUNC(canToggle))}) exitWith {};

_vehicle setVariable [QGVAR(spacing), _distance, true];
