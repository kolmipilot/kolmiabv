#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Tells the driver and the commander when the lowered plow got damaged since the last call, whatever the cause.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_plow_fnc_reportDamage
 *
 * Public: No
 */

params ["_vehicle"];

private _damage = [_vehicle] call FUNC(getDamage);
private _last = _vehicle getVariable [QGVAR(reportedDamage), 0];
if (abs (_damage - _last) < 0.01) exitWith {};

_vehicle setVariable [QGVAR(reportedDamage), _damage];
if (_damage < _last) exitWith {}; // Repaired

private _crew = [driver _vehicle, _vehicle turretUnit [0]] select {isPlayer _x};
[QGVAR(damaged), [_damage], _crew] call CBA_fnc_targetEvent;
