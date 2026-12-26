#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Reloads one launcher, with a progress bar.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, player] call kolmiabv_line_charge_fnc_reload
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

[
    RELOAD_TIME,
    [_vehicle, _unit],
    {
        params ["_args"];
        [QGVAR(reloaded), _args] call CBA_fnc_serverEvent;
    },
    {},
    LLSTRING(Reloading),
    {
        params ["_args"];
        _args call FUNC(canReload)
    }
] call ace_common_fnc_progressBar;
