#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Drops the next markers once the vehicle has moved far enough forward. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_lane_marking_fnc_checkDistance
 *
 * Public: No
 */

params ["_vehicle"];

private _last = _vehicle getVariable [QGVAR(lastPosition), getPosASL _vehicle];

// Reversing over the marked lane drops nothing
if (velocityModelSpace _vehicle select 1 > 0 && {_vehicle distance2D _last >= (_vehicle getVariable [QGVAR(spacing), GVAR(spacing)])}) then {
    [_vehicle] call FUNC(dropMarkers);
};
