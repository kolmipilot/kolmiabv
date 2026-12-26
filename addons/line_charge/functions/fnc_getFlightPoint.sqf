#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds a point of a line charge in flight. It leaves along an arc and then sinks to the ground.
 *
 * Arguments:
 * 0: Launch position, ASL <ARRAY>
 * 1: Direction <NUMBER>
 * 2: Distance from the launcher <NUMBER>
 * 3: How far the line has sunk, 0 to 1 <NUMBER>
 *
 * Return Value:
 * Position, ASL <ARRAY>
 *
 * Example:
 * [getPosASL player, getDir player, 50, 0] call kolmiabv_line_charge_fnc_getFlightPoint
 *
 * Public: No
 */

params ["_from", "_dir", "_distance", "_sunk"];

private _point = _from getPos [_distance, _dir];
private _ground = getTerrainHeightASL _point;
private _progress = _distance / FLIGHT_RANGE;
private _air = linearConversion [0, 1, _progress, _from select 2, _ground] + FLIGHT_HEIGHT * sin (180 * _progress);
_point set [2, linearConversion [0, 1, _sunk, _air max _ground, _ground]];
_point
