#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may switch the lane marking. The driver and the commander can.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can switch the marking <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmiabv_lane_marking_fnc_canToggle
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {alive _unit}
&& {_unit in [driver _vehicle, _vehicle turretUnit [0]]}
&& {
    _vehicle getVariable [QGVAR(enabled), false]
    || {GVAR(supply) <= 0} // No limit
    || {(_vehicle getVariable [QGVAR(dropped), 0]) < GVAR(supply)}
}
