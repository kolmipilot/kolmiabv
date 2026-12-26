#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds the loaded launchers of a vehicle. A launcher is loaded while its magazine has ammunition.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Indices of the loaded launchers, in firing order <ARRAY of NUMBERs>
 *
 * Example:
 * [vehicle player] call kolmiabv_line_charge_fnc_getLoaded
 *
 * Public: Yes
 */

params [["_vehicle", objNull, [objNull]]];

private _loaded = [];
{
    if ((_vehicle magazineTurretAmmo [_x, [0]]) > 0) then {
        _loaded pushBack _forEachIndex;
    };
} forEach getArray (configOf _vehicle >> QGVAR(magazines));
_loaded
