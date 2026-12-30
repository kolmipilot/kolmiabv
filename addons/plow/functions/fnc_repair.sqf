#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Repairs a damaged plow, with a progress bar.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, player] call kolmiabv_plow_fnc_repair
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

[
    LLSTRING(Repairing),
    REPAIR_TIME,
    [_vehicle, _unit],
    {
        params ["_args"];
        [QGVAR(repaired), _args] call CBA_fnc_serverEvent;
    },
    {
        params ["_args"];
        _args params ["_vehicle", "_unit"];
        alive _vehicle && {alive _unit} && {_unit distance _vehicle < 15}
    }
] call EFUNC(common,progressBar);
