#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Whether a unit can set off the laid charge of a vehicle.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can detonate the charge <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmiabv_line_charge_fnc_canDetonate
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

private _charge = _vehicle getVariable [QGVAR(charge), objNull];
!isNull _charge
&& {_vehicle turretUnit [0] isEqualTo _unit}
&& {CBA_missionTime >= (_charge getVariable [QGVAR(landed), 0]) + DETONATION_DELAY}
