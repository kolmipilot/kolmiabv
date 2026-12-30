#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Unfolds or stows the marker dispensers of a vehicle that has them. The game sends the animation to all machines, also to
 * players who join later.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unfold <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, true] call kolmiabv_lane_marking_fnc_unfold
 *
 * Public: No
 */

params ["_vehicle", "_unfold"];

private _animation = getText (configOf _vehicle >> QGVAR(animation));
if (_animation isEqualTo "" || {!alive _vehicle}) exitWith {};

_vehicle animateSource [_animation, parseNumber _unfold];
