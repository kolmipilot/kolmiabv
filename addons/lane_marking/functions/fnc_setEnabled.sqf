#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Switches the lane marking of a vehicle on or off. Runs on the server. If the vehicle has dispensers they unfold first,
 * and the first markers drop when they are out.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 * 2: Switch on <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, true] call kolmiabv_lane_marking_fnc_setEnabled
 *
 * Public: No
 */

params ["_vehicle", "_unit", "_enable"];

if (!([_vehicle, _unit] call FUNC(canToggle)) || {(_vehicle getVariable [QGVAR(enabled), false]) isEqualTo _enable}) exitWith {};

_vehicle setVariable [QGVAR(enabled), _enable, true];
if (!_enable) exitWith {};

// The next check drops the first markers once the dispensers are out
_vehicle setVariable [QGVAR(lastPosition), nil];
[_vehicle, true] call FUNC(unfold);

// The handler removes itself. Do not start a second one if the marking is switched quickly
if (_vehicle getVariable [QGVAR(isRunning), false]) exitWith {};
_vehicle setVariable [QGVAR(isRunning), true];

[{
    params ["_vehicle", "_handle"];

    if (!alive _vehicle || {!(_vehicle getVariable [QGVAR(enabled), false])}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        _vehicle setVariable [QGVAR(isRunning), false];
        [_vehicle, false] call FUNC(unfold);
    };

    [_vehicle] call FUNC(checkDistance);
}, CHECK_INTERVAL, _vehicle] call CBA_fnc_addPerFrameHandler;
