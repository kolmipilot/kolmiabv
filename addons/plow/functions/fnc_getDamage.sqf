#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the damage of the plow. It is the damage of a hit point, so every kind of repair works on it.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Damage, 0 whole to 1 broken <NUMBER>
 *
 * Example:
 * [vehicle player] call kolmiabv_plow_fnc_getDamage
 *
 * Public: No
 */

params ["_vehicle"];

(_vehicle getHitPointDamage getText (configOf _vehicle >> QGVAR(hitPoint))) max 0
