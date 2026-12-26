#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Launches the next line charge of an armed vehicle where the launcher points. Runs on the commander's machine,
 * because the magazines of the turret are local there.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call kolmiabv_line_charge_fnc_launch
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

if (!(_vehicle getVariable [QGVAR(armed), false]) || {!([_vehicle, _unit] call FUNC(canFire))}) exitWith {};

// Not public: only keeps a second click from launching again before the server has answered
_vehicle setVariable [QGVAR(armed), false];

private _config = configOf _vehicle;
private _index = ([_vehicle] call FUNC(getLoaded)) select 0;
private _launcher = getArray (_config >> QGVAR(launchers)) select _index;
private _from = _vehicle modelToWorldWorld (_vehicle selectionPosition [_launcher, "Memory"]);
private _ahead = _vehicle modelToWorldWorld (_vehicle selectionPosition [_launcher + "_dir", "Memory"]);

// Emptied, not removed: an ammunition truck only refills magazines that are still there
_vehicle setMagazineTurretAmmo [getArray (_config >> QGVAR(magazines)) select _index, 0, [0]];

[QGVAR(fire), [_vehicle, _from, _from getDir _ahead]] call CBA_fnc_serverEvent;
