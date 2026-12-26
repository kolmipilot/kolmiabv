#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds the mines and placed explosives inside a rotated rectangle on the ground. Height is ignored.
 *
 * Arguments:
 * 0: Center, AGL <ARRAY>
 * 1: Half width in metres <NUMBER>
 * 2: Half length in metres <NUMBER>
 * 3: Direction of the length axis in degrees <NUMBER>
 *
 * Return Value:
 * Mines <ARRAY of OBJECTs>
 *
 * Example:
 * [ASLToAGL getPosASL player, 4, 50, getDir player] call kolmiabv_common_fnc_getMinesInBox
 *
 * Public: Yes
 */

params [["_center", [0, 0, 0], [[]], 3], ["_halfWidth", 0, [0]], ["_halfLength", 0, [0]], ["_dir", 0, [0]]];

private _radius = sqrt (_halfWidth ^ 2 + _halfLength ^ 2);

nearestMines [_center, [], _radius, false, true] inAreaArray [_center, _halfWidth, _halfLength, _dir, true]
