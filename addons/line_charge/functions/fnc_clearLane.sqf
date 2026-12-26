#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets off one explosion of a line charge and the given mines, and clears the obstacles around it. Runs on the server.
 *
 * Arguments:
 * 0: Position, ASL <ARRAY>
 * 1: Mines to set off <ARRAY of OBJECTs>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPosASL player, []] call kolmiabv_line_charge_fnc_clearLane
 *
 * Public: No
 */

params ["_position", "_mines"];

{
    _x setDamage 1;
} forEach _mines;

triggerAmmo createVehicle [QGVAR(blast), ASLToAGL _position, [], 0, "CAN_COLLIDE"];
[_position] call FUNC(clearObjects);
