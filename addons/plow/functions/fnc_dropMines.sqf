#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Lets go of all mines held by a plow that is raised or broken. Mines further ahead work again. The ones close to the
 * blade, beside and under the vehicle are removed like at the blade, so that they do not go off there with their full force.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Mines held so far <ARRAY of OBJECTs>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, []] call kolmiabv_plow_fnc_dropMines
 *
 * Public: No
 */

params ["_vehicle", "_held"];

_held = _held select {!isNull _x};
if (_held isEqualTo []) exitWith {};

private _bladeY = (_vehicle selectionPosition [getText (configOf _vehicle >> QGVAR(point)), "Memory"]) select 1;
private _near = _held select {(_vehicle worldToModel ASLToAGL getPosASL _x) select 1 < _bladeY + DROP_DISTANCE};

[_held - _near] call FUNC(releaseMines);
{
    [_x] call FUNC(removeMine);
} forEach _near;
