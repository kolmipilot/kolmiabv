#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Drops the first markers once the dispensers are out, and the next ones once the vehicle has moved far enough forward. Runs
 * on the server.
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

private _animation = getText (configOf _vehicle >> QGVAR(animation));
if (_animation isNotEqualTo "" && {_vehicle animationSourcePhase _animation < 0.99}) exitWith {};

private _last = _vehicle getVariable QGVAR(lastPosition);
if (isNil "_last") exitWith {
    [_vehicle] call FUNC(dropMarkers);
};

// Reversing over the marked lane drops nothing
if (velocityModelSpace _vehicle select 1 > 0 && {_vehicle distance2D _last >= (_vehicle getVariable [QGVAR(spacing), GVAR(spacing)])}) then {
    [_vehicle] call FUNC(dropMarkers);
};
