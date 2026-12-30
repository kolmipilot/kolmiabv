#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the lane marking actions to a vehicle whose config has marker points.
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
if (!EGVAR(common,hasACE)) exitWith {[_vehicle] call FUNC(addMenuActions)};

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

private _spacing = [
    QGVAR(spacing),
    LLSTRING(Spacing),
    "",
    {},
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(canToggle)
    },
    {},
    [],
    {[0, 0, 0]},
    2,
    [false, false, false, false, false],
    {
        params ["_target", "", "", "_actionData"];
        _actionData set [1, format [LLSTRING(SpacingNow), _target getVariable [QGVAR(spacing), GVAR(spacing)]]];
    }
] call ace_interact_menu_fnc_createAction;
[_vehicle, 1, ["ACE_SelfActions"], _spacing] call ace_interact_menu_fnc_addActionToObject;

{
    private _choice = [
        format ["%1_%2", QGVAR(spacing), _x],
        format ["%1 m", _x],
        "",
        {
            params ["_target", "_player", "_distance"];
            [QGVAR(setSpacing), [_target, _player, _distance]] call CBA_fnc_serverEvent;
        },
        {
            params ["_target", "", "_distance"];
            (_target getVariable [QGVAR(spacing), GVAR(spacing)]) isNotEqualTo _distance
        },
        {},
        _x
    ] call ace_interact_menu_fnc_createAction;
    [_vehicle, 1, ["ACE_SelfActions", QGVAR(spacing)], _choice] call ace_interact_menu_fnc_addActionToObject;
} forEach SPACINGS;
