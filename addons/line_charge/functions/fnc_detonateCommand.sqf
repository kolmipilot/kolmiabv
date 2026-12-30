#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets off the laid charge of a vehicle from inside. It can misfire. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call kolmiabv_line_charge_fnc_detonateCommand
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

private _charge = _vehicle getVariable [QGVAR(charge), objNull];
if (
    isNull _charge
    || {_charge getVariable [QGVAR(misfired), false]}
    || {(_vehicle turretUnit [0]) isNotEqualTo _unit}
    || {CBA_missionTime < (_charge getVariable [QGVAR(landed), 0]) + DETONATION_DELAY}
) exitWith {};

if (random 1 < GVAR(misfireChance)) exitWith {
    _charge setVariable [QGVAR(misfired), true, true];
    // The launcher is free again. The charge stays and can be set off by hand
    _vehicle setVariable [QGVAR(charge), objNull, true];
    [QGVAR(misfired), [], _unit] call CBA_fnc_targetEvent;
};

// The game can take a while to delete the charge. Without this it could be set off again meanwhile
_vehicle setVariable [QGVAR(charge), objNull, true];
[_charge] call FUNC(detonate);
