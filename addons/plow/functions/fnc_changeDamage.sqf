#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds to the damage of the plow, or repairs it. Must run where the vehicle is local.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Change, below 0 to repair <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, 0.25] call kolmiabv_plow_fnc_changeDamage
 *
 * Public: No
 */

params ["_vehicle", "_change"];

if (!local _vehicle) exitWith {};

private _damage = 0 max (([_vehicle] call FUNC(getDamage)) + _change) min 1;
_vehicle setHitPointDamage [getText (configOf _vehicle >> QGVAR(hitPoint)), _damage];
