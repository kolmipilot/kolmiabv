#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Fires the next line charge of an armed vehicle. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call kolmiabv_line_charge_fnc_fire
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

if (!(_vehicle getVariable [QGVAR(armed), false]) || {!([_vehicle, _unit] call FUNC(canFire))}) exitWith {};

private _fired = _vehicle getVariable [QGVAR(fired), 0];
private _launcher = getArray (configOf _vehicle >> QGVAR(launchers)) select _fired;
private _from = _vehicle modelToWorldWorld (_vehicle selectionPosition [_launcher, "Memory"]);
private _dir = getDir _vehicle;

_vehicle setVariable [QGVAR(armed), false, true];
_vehicle setVariable [QGVAR(fired), _fired + 1, true];
_vehicle setVariable [QGVAR(inFlight), true, true];

[QGVAR(launched), [_from, _dir]] call CBA_fnc_globalEvent;

[{
    params ["_vehicle", "_from", "_dir"];
    private _charge = [_from, _dir] call FUNC(createCharge);
    if (isNull _vehicle) exitWith {};
    _vehicle setVariable [QGVAR(charge), _charge, true];
    _vehicle setVariable [QGVAR(inFlight), false, true];
}, [_vehicle, _from, _dir], FLIGHT_TIME] call CBA_fnc_waitAndExecute;
