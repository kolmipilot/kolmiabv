#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Lays the line charge that an armed vehicle has just launched. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Launch position, ASL <ARRAY>
 * 2: Direction <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, getPosASL player, getDir player] call kolmiabv_line_charge_fnc_fire
 *
 * Public: No
 */

params ["_vehicle", "_from", "_dir"];

_vehicle setVariable [QGVAR(armed), false, true];
_vehicle setVariable [QGVAR(inFlight), true, true];

[QGVAR(launched), [_from, _dir]] call CBA_fnc_globalEvent;

[{
    params ["_vehicle", "_from", "_dir"];
    private _charge = [_from, _dir] call FUNC(createCharge);
    if (isNull _vehicle) exitWith {};
    _vehicle setVariable [QGVAR(charge), _charge, true];
    _vehicle setVariable [QGVAR(inFlight), false, true];
}, [_vehicle, _from, _dir], FLIGHT_TIME] call CBA_fnc_waitAndExecute;
