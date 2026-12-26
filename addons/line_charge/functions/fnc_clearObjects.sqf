#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Destroys fences, walls and other obstacles around one explosion of a line charge, as the Bangalore Torpedo mod does.
 * Runs on the server.
 *
 * Arguments:
 * 0: Position, ASL <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPosASL player] call kolmiabv_line_charge_fnc_clearObjects
 *
 * Public: No
 */

params ["_position"];

if (!GVAR(clearObstacles)) exitWith {};

private _positionAGL = ASLToAGL _position;
{
    _x setDamage 1;
    deleteVehicle _x;
} forEach (nearestObjects [_positionAGL, ["Wall_F"] + GVAR(obstacleTypes), GVAR(obstacleRange)]);

private _terrainObjects = nearestTerrainObjects [_positionAGL, ["FENCE", "WALL"], GVAR(obstacleRange), false];
{
    _x setDamage 1;
} forEach _terrainObjects;

// Objects of the terrain cannot be deleted, and some of them cannot be destroyed either
[{
    {
        if (damage _x < 1) then {
            _x hideObjectGlobal true;
        };
    } forEach _this;
}, _terrainObjects, HIDE_DELAY] call CBA_fnc_waitAndExecute;
