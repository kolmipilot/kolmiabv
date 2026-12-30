#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the choice of marker spacing that comes after the present one. The first follows the last.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Spacing in metres <NUMBER>
 *
 * Example:
 * [vehicle player] call kolmiabv_lane_marking_fnc_getNextSpacing
 *
 * Public: No
 */

params ["_vehicle"];

private _spacing = _vehicle getVariable [QGVAR(spacing), GVAR(spacing)];
private _index = SPACINGS findIf {_x > _spacing};
SPACINGS select (_index max 0)
