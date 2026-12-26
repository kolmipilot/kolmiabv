#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Arms or disarms the line charges of a vehicle. The next loaded launcher opens or closes. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 * 2: Arm <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, true] call kolmiabv_line_charge_fnc_setArmed
 *
 * Public: No
 */

params ["_vehicle", "_unit", "_arm"];

if (!([_vehicle, _unit] call FUNC(canFire))) exitWith {};

_vehicle setVariable [QGVAR(armed), _arm, true];
[_vehicle, ([_vehicle] call FUNC(getLoaded)) select 0, _arm] call FUNC(moveHatch);
