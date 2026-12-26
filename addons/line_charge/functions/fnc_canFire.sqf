#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may arm and fire a line charge.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can fire <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmiabv_line_charge_fnc_canFire
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {alive _unit}
&& {_vehicle turretUnit [0] isEqualTo _unit}
&& {(_vehicle getVariable [QGVAR(fired), 0]) < count getArray (configOf _vehicle >> QGVAR(launchers))}
&& {isNull (_vehicle getVariable [QGVAR(charge), objNull])}
&& {!(_vehicle getVariable [QGVAR(inFlight), false])}
&& {abs speed _vehicle < MAX_FIRE_SPEED}
