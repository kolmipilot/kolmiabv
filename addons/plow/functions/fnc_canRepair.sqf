#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Whether a unit can repair the plow: it is damaged and the unit has a toolkit.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can repair the plow <BOOL>
 *
 * Example:
 * [cursorObject, player] call kolmiabv_plow_fnc_canRepair
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {[_vehicle] call FUNC(getDamage) > 0}
&& {"ToolKit" in items _unit}
