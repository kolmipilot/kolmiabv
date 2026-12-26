#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may move the plow. A broken plow can still be raised.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can move the plow <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmiabv_plow_fnc_canToggle
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {alive _unit}
&& {driver _vehicle isEqualTo _unit}
&& {isText (configOf _vehicle >> QGVAR(animation))}
&& {
    _vehicle getVariable [QGVAR(lowered), false]
    || {_vehicle getVariable [QGVAR(hits), 0] < GVAR(maxHits)}
}
