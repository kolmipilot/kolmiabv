#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets off a laid charge by hand with a time fuze.
 *
 * Arguments:
 * 0: Near end of the charge <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, player] call kolmiabv_line_charge_fnc_lightFuze
 *
 * Public: No
 */

params ["_charge", "_unit"];

[
    LLSTRING(LightingFuze),
    LIGHTING_TIME,
    [_charge, _unit],
    {
        params ["_args"];
        [QGVAR(fuzeLit), _args] call CBA_fnc_serverEvent;
        [format [LLSTRING(FuzeLit), FUZE_TIME]] call CBA_fnc_notify;
    },
    {
        params ["_args"];
        _args params ["_charge", "_unit"];
        !isNull _charge && {alive _unit} && {_unit distance _charge < 6}
    }
] call EFUNC(common,progressBar);
