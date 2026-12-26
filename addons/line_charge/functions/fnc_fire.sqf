#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Lays the line charge that an armed vehicle has just launched. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Launch position, ASL <ARRAY>
 * 2: Direction <NUMBER>
 * 3: Index of the launcher <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, getPosASL player, getDir player, 0] call kolmiabv_line_charge_fnc_fire
 *
 * Public: No
 */

params ["_vehicle", "_from", "_dir", "_index"];

_vehicle setVariable [QGVAR(armed), false, true];
_vehicle setVariable [QGVAR(inFlight), true, true];

private _rockets = getArray (configOf _vehicle >> QGVAR(rockets));
if (_index < count _rockets) then {
    _vehicle animateSource [_rockets select _index, 1, true];
};

[QGVAR(launched), [_from, _dir]] call CBA_fnc_globalEvent;

[{
    params ["_vehicle", "_from", "_dir"];
    private _charge = [_from, _dir] call FUNC(createCharge);
    if (isNull _vehicle) exitWith {};
    _vehicle setVariable [QGVAR(charge), _charge, true];
    _vehicle setVariable [QGVAR(inFlight), false, true];
}, [_vehicle, _from, _dir], FLIGHT_TIME] call CBA_fnc_waitAndExecute;

[{
    params ["_vehicle", "_index"];
    if (alive _vehicle) then {
        [_vehicle, _index, false] call FUNC(moveHatch);
    };
}, [_vehicle, _index], FLIGHT_TIME + HATCH_CLOSE_DELAY] call CBA_fnc_waitAndExecute;
