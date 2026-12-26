#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes a marker. A breacher vehicle nearby takes it back into its supply. Runs on the server.
 *
 * Arguments:
 * 0: Marker <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_lane_marking_fnc_pickUp
 *
 * Public: No
 */

params ["_marker"];

if (isNull _marker) exitWith {};

private _vehicles = (_marker nearEntities ["Tank", RETURN_DISTANCE]) select {
    alive _x && {(_x getVariable [QGVAR(dropped), 0]) > 0}
};
if (_vehicles isNotEqualTo []) then {
    private _vehicle = _vehicles select 0;
    _vehicle setVariable [QGVAR(dropped), (_vehicle getVariable [QGVAR(dropped), 0]) - 1, true];
};

private _mapMarker = _marker getVariable [QGVAR(mapMarker), ""];
if (_mapMarker isNotEqualTo "") then {
    deleteMarker _mapMarker;
};
deleteVehicle _marker;
