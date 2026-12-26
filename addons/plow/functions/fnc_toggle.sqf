#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Asks the server to raise a lowered plow or lower a raised one.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player] call kolmiabv_plow_fnc_toggle
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

private _lower = !(_vehicle getVariable [QGVAR(lowered), false]);

[QGVAR(setLowered), [_vehicle, _unit, _lower]] call CBA_fnc_serverEvent;
