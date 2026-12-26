#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Opens or closes a line charge launcher. Vehicles without moving launchers are left alone. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Index of the launcher <NUMBER>
 * 2: Open <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, 0, true] call kolmiabv_line_charge_fnc_moveHatch
 *
 * Public: No
 */

params ["_vehicle", "_index", "_open"];

private _config = configOf _vehicle;
private _hatches = getArray (_config >> QGVAR(hatches));
if (_index >= count _hatches) exitWith {};

// A launcher that has been reloaded shows its rocket again. Nobody can see it while the lid is closed
if (_open) then {
    private _rockets = getArray (_config >> QGVAR(rockets));
    if (_index < count _rockets) then {
        _vehicle animateSource [_rockets select _index, 0, true];
    };
};

_vehicle animateSource [_hatches select _index, parseNumber _open];
