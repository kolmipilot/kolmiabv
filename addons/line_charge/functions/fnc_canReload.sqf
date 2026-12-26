#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit on foot can reload a launcher. An ammunition vehicle has to be near.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can reload <BOOL>
 *
 * Example:
 * [cursorObject, player] call kolmiabv_line_charge_fnc_canReload
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {alive _unit}
&& {isNull objectParent _unit}
&& {_unit distance _vehicle < RELOAD_DISTANCE}
&& {(_vehicle getVariable [QGVAR(fired), 0]) > 0}
&& {
    (_vehicle nearEntities ["AllVehicles", RELOAD_DISTANCE]) findIf {
        alive _x && _x isNotEqualTo _vehicle && {getNumber (configOf _x >> "transportAmmo") > 0}
    } != -1
}
