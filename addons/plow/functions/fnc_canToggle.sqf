#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may move the plow: the driver and the commander may, each at any time. A broken plow can still be moved, but slowly.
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
&& {_unit in [driver _vehicle, _vehicle turretUnit [0]]}
&& {isText (configOf _vehicle >> QGVAR(animation))}
