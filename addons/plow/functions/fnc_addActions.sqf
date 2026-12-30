#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the plow actions to a vehicle whose config has a plow.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_plow_fnc_addActions
 *
 * Public: No
 */

params ["_vehicle"];

if (!isText (configOf _vehicle >> QGVAR(animation))) exitWith {};
if (!EGVAR(common,hasACE)) exitWith {[_vehicle] call FUNC(addMenuActions)};

private _toggle = [
    QGVAR(toggle),
    LLSTRING(Toggle),
    "",
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(toggle);
    },
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(canToggle)
    }
] call ace_interact_menu_fnc_createAction;
[_vehicle, 1, ["ACE_SelfActions"], _toggle] call ace_interact_menu_fnc_addActionToObject;

private _repair = [
    QGVAR(repair),
    LLSTRING(Repair),
    "",
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(repair);
    },
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(canRepair)
    }
] call ace_interact_menu_fnc_createAction;
[_vehicle, 0, ["ACE_MainActions"], _repair] call ace_interact_menu_fnc_addActionToObject;
