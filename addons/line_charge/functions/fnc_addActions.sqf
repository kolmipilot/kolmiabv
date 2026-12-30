#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the line charge actions to a vehicle whose config has launchers.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_line_charge_fnc_addActions
 *
 * Public: No
 */

params ["_vehicle"];

if (getArray (configOf _vehicle >> QGVAR(launchers)) isEqualTo []) exitWith {};
if (!EGVAR(common,hasACE)) exitWith {[_vehicle] call FUNC(addMenuActions)};

private _arm = [
    QGVAR(arm),
    LLSTRING(Arm),
    "",
    {
        params ["_target", "_player"];
        [QGVAR(arm), [_target, _player, true]] call CBA_fnc_serverEvent;
    },
    {
        params ["_target", "_player"];
        !(_target getVariable [QGVAR(armed), false]) && {[_target, _player] call FUNC(canFire)}
    }
] call ace_interact_menu_fnc_createAction;
private _disarm = [
    QGVAR(disarm),
    LLSTRING(Disarm),
    "",
    {
        params ["_target", "_player"];
        [QGVAR(arm), [_target, _player, false]] call CBA_fnc_serverEvent;
    },
    {
        params ["_target", "_player"];
        _target getVariable [QGVAR(armed), false] && {[_target, _player] call FUNC(canFire)}
    }
] call ace_interact_menu_fnc_createAction;
private _fire = [
    QGVAR(fire),
    LLSTRING(Fire),
    "",
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(launch);
    },
    {
        params ["_target", "_player"];
        [_target] call FUNC(isReady) && {[_target, _player] call FUNC(canFire)}
    }
] call ace_interact_menu_fnc_createAction;
private _detonate = [
    QGVAR(detonate),
    LLSTRING(Detonate),
    "",
    {
        params ["_target", "_player"];
        [QGVAR(detonateCommand), [_target, _player]] call CBA_fnc_serverEvent;
    },
    {
        params ["_target", "_player"];
        [_target, _player] call FUNC(canDetonate)
    }
] call ace_interact_menu_fnc_createAction;
{
    [_vehicle, 1, ["ACE_SelfActions"], _x] call ace_interact_menu_fnc_addActionToObject;
} forEach [_arm, _disarm, _fire, _detonate];
