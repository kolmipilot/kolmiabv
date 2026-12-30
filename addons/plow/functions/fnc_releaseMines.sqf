#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Lets mines work again that the plow held but did not reach. Runs on the server.
 *
 * Arguments:
 * 0: Mines <ARRAY of OBJECTs>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_held] call kolmiabv_plow_fnc_releaseMines
 *
 * Public: No
 */

params ["_mines"];

{
    if (!isNull _x && {!(_x in GVAR(taken))}) then {
        _x enableSimulationGlobal true;
    };
} forEach _mines;
