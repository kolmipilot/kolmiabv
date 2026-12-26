#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the lane marking action to a vehicle whose config has marker points.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_lane_marking_fnc_addActions
 *
 * Public: No
 */

params ["_vehicle"];

if (getArray (configOf _vehicle >> QGVAR(points)) isEqualTo []) exitWith {};

private _toggle = [
    QGVAR(toggle),
    LLSTRING(Toggle),
    "",
    {
        params ["_target", "_player"];
        [QGVAR(setEnabled), [_target, _player, !(_target getVariable [QGVAR(enabled), false])]] call CBA_fnc_serverEvent;
    },
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(canToggle)
    }
] call ace_interact_menu_fnc_createAction;
[_vehicle, 1, ["ACE_SelfActions"], _toggle] call ace_interact_menu_fnc_addActionToObject;
